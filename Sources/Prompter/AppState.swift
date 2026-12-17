import AppKit
import UniformTypeIdentifiers
import SwiftUI

@MainActor
final class AppState: ObservableObject {
    static let shared = AppState()

    struct Toast: Equatable {
        enum Style { case saved(URL), info, error }
        let id = UUID()
        let message: String
        let style: Style
        static func == (a: Toast, b: Toast) -> Bool { a.id == b.id }
    }

    enum VoiceStatus: Equatable { case off, preparing, listening }

    let prompter = PrompterModel()
    let capture = CaptureEngine()
    let destination = RecordingDestination()
    /// Pasta da gravação em andamento (para explicar uma falha se o disco sumir).
    private var recordingFolder: URL?
    let follower = SpeechFollower()
    let presets = PresetStore()

    @Published private(set) var toast: Toast?
    @Published private(set) var voiceStatus: VoiceStatus = .off
    @Published var showFormatPanel = false
    @Published var showAdjustmentsPanel = false
    @Published var showLUTPanel = false
    @Published var showScreenPanel = false
    private let areaSelector = AreaSelector()
    /// Onde o texto aparece (persistido).
    @Published var placement: PrompterPlacement =
        PrompterPlacement(rawValue: UserDefaults.standard.string(forKey: "prompterPlacement") ?? "") ?? .overlay {
        didSet {
            UserDefaults.standard.set(placement.rawValue, forKey: "prompterPlacement")
            panels.apply(showPrompter ? placement : nil, model: prompter)
            if placement != oldValue { show("Teleprompter: \(placement.label)", .info) }
        }
    }
    private let panels = PrompterPanels()
    /// Teleprompter visível. Desligado, o app vira só gravador (videoaulas, tela): sem texto nem escuta.
    @Published private(set) var showPrompter =
        UserDefaults.standard.object(forKey: "showPrompter") == nil || UserDefaults.standard.bool(forKey: "showPrompter")

    func toggleTeleprompter() { setTeleprompter(!showPrompter) }

    func setTeleprompter(_ visible: Bool) {
        guard visible != showPrompter else { return }
        if !visible { pause() }
        showPrompter = visible
        UserDefaults.standard.set(visible, forKey: "showPrompter")
        panels.apply(visible ? placement : nil, model: prompter)
        show(visible ? L("Teleprompter visível", "Teleprompter shown") : L("Teleprompter oculto: só gravação", "Teleprompter hidden: recording only"), .info)
    }

    private var toastTask: Task<Void, Never>?
    private var listenTask: Task<Void, Never>?
    private var monitor: Any?

    var isRecordingOrCounting: Bool { capture.isRecording }

    /// Chamado quando a janela aparece (NSApp já existe).
    func bootstrap() {
        guard monitor == nil, !DemoRenderer.isRequested else { return }
        capture.onFinishedRecording = { [weak self] result in
            MainActor.assumeIsolated { self?.recordingFinished(result) }
        }
        capture.onAudioSample = { [follower] sample in follower.append(sample) }
        follower.onPosition = { [weak self] position in
            MainActor.assumeIsolated { self?.prompter.setSpoken(position) }
        }
        prompter.onSeek = { [follower] index in follower.reset(to: index) }
        monitor = NSEvent.addLocalMonitorForEvents(matching: [.keyDown, .scrollWheel, .magnify]) { [weak self] event in
            let consumed = MainActor.assumeIsolated { self?.consume(event) ?? false }
            return consumed ? nil : event
        }
        capture.start()
        panels.apply(showPrompter ? placement : nil, model: prompter)
        // Diagnóstico: --diagnostic-record SEGUNDOS PASTA grava sozinho e para (uso de desenvolvimento).
        if let i = CommandLine.arguments.firstIndex(of: "--diagnostic-record"), CommandLine.arguments.count > i + 2,
           let seconds = Double(CommandLine.arguments[i + 1]) {
            CaptureEngine.diagnosticFolder = URL(fileURLWithPath: CommandLine.arguments[i + 2], isDirectory: true)
            DispatchQueue.main.asyncAfter(deadline: .now() + 8) { [self] in
                toggleRecording()
                DispatchQueue.main.asyncAfter(deadline: .now() + seconds) { [self] in toggleRecording() }
            }
        }
    }

    // MARK: Reprodução

    func togglePlay() { prompter.isPlaying ? pause() : play() }

    func play() {
        guard showPrompter, !prompter.isPlaying, !prompter.script.isEmpty else { return }
        prompter.isEditing = false
        prompter.play()
        if prompter.followVoice { startListening() }
    }

    func pause() {
        prompter.pause()
        stopListening()
    }

    func toggleFollowVoice() {
        let wasPlaying = prompter.isPlaying
        pause()
        prompter.setFollowVoice(!prompter.followVoice)
        show(prompter.followVoice ? L("Modo voz: o texto acompanha a sua fala", "Voice mode: the text follows your speech") : L("Modo tempo: rolagem em velocidade constante", "Timed mode: scrolls at a constant speed"), .info)
        if wasPlaying { play() }
    }

    private func startListening() {
        guard capture.micAccess == .granted else {
            show(L("O modo voz precisa de acesso ao microfone.", "Voice mode needs microphone access."), .error)
            prompter.pause()
            return
        }
        voiceStatus = .preparing
        let script = prompter.script
        let from = prompter.spokenCount
        listenTask?.cancel()
        listenTask = Task { @MainActor in
            do {
                try await follower.start(script: script, from: from) {
                    DispatchQueue.main.async { AppState.shared.show(L("Baixando o modelo de voz (só na primeira vez)…", "Downloading the speech model (first time only)…"), .info) }
                }
                guard !Task.isCancelled else { return }
                voiceStatus = .listening
            } catch {
                guard !Task.isCancelled else { return }
                voiceStatus = .off
                prompter.pause()
                show(error.localizedDescription, .error)
            }
        }
    }

    private func stopListening() {
        listenTask?.cancel()
        listenTask = nil
        guard voiceStatus != .off else { return }
        voiceStatus = .off
        Task { await follower.stop() }
    }

    /// Importa um ou mais .cube; o último importado já fica ativo.
    func importLUTs() {
        let panel = NSOpenPanel()
        panel.title = L("Importar LUT", "Import LUT")
        panel.allowedContentTypes = [UTType(filenameExtension: "cube") ?? .data]
        panel.allowsMultipleSelection = true
        panel.canChooseDirectories = false
        showLUTPanel = false
        guard panel.runModal() == .OK else { return }
        var failures: [String] = []
        for url in panel.urls {
            do {
                let info = try LUTLibrary.shared.importCube(from: url)
                capture.settings.lutID = info.id
            } catch {
                failures.append("\(url.lastPathComponent): \(error.localizedDescription)")
            }
        }
        if let first = failures.first {
            show(L("Não foi possível importar \(first)", "Couldn't import \(first)"), .error)
        } else {
            show(panel.urls.count == 1 ? L("LUT importado", "LUT imported") : L("\(panel.urls.count) LUTs importados", "\(panel.urls.count) LUTs imported"), .info)
        }
        showLUTPanel = true
    }

    /// Desenha a área a gravar e já passa para o modo tela.
    func selectArea() {
        showScreenPanel = false
        areaSelector.begin { [weak self] source in
            guard let self else { return }
            if let source {
                capture.screen.source = source
                capture.screen.mode = .screen
            }
            NSApp.activate()
            showScreenPanel = true
        }
    }

    // MARK: Sincronia labial

    /// Depois de cada gravação, mede a sincronia boca×voz em até 2 min de fala. Se a medição for
    /// confiável, corrige os arquivos (desloca o áudio, sem recodificar) e aproxima a compensação
    /// das próximas gravações. O desvio da câmera muda de sessão para sessão: daí corrigir sempre.
    private func correctLipSync(at url: URL) {
        let isFolder = (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true
        let files: [URL] = isFolder
            ? ((try? FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: nil)) ?? [])
                .filter { $0.pathExtension == "mov" }
            : [url]
        // A câmera sem composição é o sinal mais limpo; a composição serve de reserva.
        let candidates = [files.first { $0.lastPathComponent == ScreenOutput.camera.fileName },
                          files.first { $0.lastPathComponent == ScreenOutput.composite.fileName }].compactMap { $0 }
        let references = candidates.isEmpty ? Array(files.prefix(1)) : candidates
        guard !references.isEmpty else { return }
        let cameraID = capture.activeCameraID
        let syncKey = capture.syncKey
        Task.detached(priority: .utility) { [weak self] in
            var found: LipSync.Estimate?
            for reference in references {
                if let estimate = await LipSync.estimate(reference), estimate.isReliable { found = estimate; break }
            }
            guard let estimate = found else { return }
            screenLog.info("sincronia labial: corrigir \(Int(estimate.residual * 1000)) ms, correlação \(String(format: "%.2f", estimate.correlation), privacy: .public), nitidez \(String(format: "%.2f", estimate.sharpness), privacy: .public)")
            guard estimate.isReliable, abs(estimate.residual) >= 0.03, abs(estimate.residual) <= 0.4 else { return }
            var fixed = 0
            for file in files {
                do { try await LipSync.shiftAudio(in: file, by: estimate.residual); fixed += 1 }
                catch { screenLog.error("não corrigiu \(file.lastPathComponent, privacy: .public): \(error.localizedDescription, privacy: .public)") }
            }
            await MainActor.run { [weak self] in
                guard let self, fixed > 0 else { return }
                // Primeira medição desta combinação: aprende o valor inteiro. Depois, metade do
                // caminho: a próxima sessão tende a parecer com esta, mas varia.
                let current = capture.latency(forKey: syncKey, camera: cameraID) ?? 0
                let step = capture.hasLearned(syncKey) ? estimate.residual / 2 : estimate.residual
                capture.setLatency(current + step, forKey: syncKey)
                let ms = "\(estimate.residual > 0 ? "+" : "")\(Int((estimate.residual * 1000).rounded())) ms"
                show(L("Sincronia labial corrigida nesta gravação (\(ms))", "Lip sync corrected in this recording (\(ms))"), .saved(url))
            }
        }
    }

    // MARK: Zoom e enquadramento

    func setZoom(_ value: Double) {
        capture.settings.zoom = min(max((value * 100).rounded() / 100, VideoSettings.zoomRange.lowerBound), VideoSettings.zoomRange.upperBound)
    }

    /// Próxima parada do selo (1× → 1,2× → 1,5× → 2× → 3× → 1×).
    func cycleZoom() {
        let current = capture.settings.zoom
        setZoom(VideoSettings.zoomSteps.first { $0 > current + 0.01 } ?? 1)
    }

    /// Botões − e +: parada anterior ou seguinte, sem dar a volta.
    func stepZoom(_ direction: Int) {
        let current = capture.settings.zoom
        let next = direction > 0
            ? VideoSettings.zoomSteps.first { $0 > current + 0.01 }
            : VideoSettings.zoomSteps.last { $0 < current - 0.01 }
        if let next { setZoom(next) }
    }

    func toggleAutoFrame() {
        capture.settings.autoFrame.toggle()
        // Em 16:9 o recorte a 1× é a imagem inteira e não tem para onde andar: começa levemente aproximado.
        if capture.settings.autoFrame, capture.settings.aspect == .landscape, capture.settings.zoom < 1.01 {
            setZoom(VideoSettings.autoFrameStartZoom)
        }
        show(capture.settings.autoFrame
             ? L("Enquadramento automático ligado: o quadro acompanha o seu rosto", "Auto framing on: the frame follows your face")
             : L("Enquadramento automático desligado", "Auto framing off"), .info)
    }

    func toggleAutoLight() {
        capture.settings.autoLight.toggle()
        show(capture.settings.autoLight ? L("Luz automática ligada: exposição guiada pelo rosto", "Auto light on: exposure follows your face") : L("Luz automática desligada", "Auto light off"), .info)
    }

    // MARK: Gravação

    func toggleRecording() {
        if capture.isRecording {
            capture.stopRecording()
            pause()
        } else {
            startRecording()
        }
    }

    /// Começa na hora: o texto passa a rolar (ou ouvir) junto com o primeiro quadro.
    private func startRecording() {
        if capture.screen.mode == .screen {
            guard ScreenRecorder.isAuthorized, capture.screenStatus == nil else {
                screenLog.error("gravação recusada: autorizado=\(ScreenRecorder.isAuthorized, privacy: .public) status=\(self.capture.screenStatus ?? "-", privacy: .public)")
                show(capture.screenStatus ?? L("O Prompter precisa da permissão de Gravação de Tela.", "Prompter needs Screen Recording permission."), .error)
                showScreenPanel = true
                return
            }
        } else if capture.cameraAccess != .granted {
            show(L("O Prompter precisa de acesso à câmera.", "Prompter needs camera access."), .error)
            return
        }
        screenLog.info("gravação iniciada (modo \(self.capture.screen.mode.rawValue, privacy: .public))")
        prompter.isEditing = false
        showFormatPanel = false
        showAdjustmentsPanel = false
        showLUTPanel = false
        showScreenPanel = false
        let target = destination.resolve()
        recordingFolder = target.folder
        capture.startRecording(in: target.folder)
        if let name = target.unavailable {
            show(L("\(name) não está disponível. Gravando em Filmes › Prompter.", "\(name) isn't available. Recording to Movies › Prompter."), .error)
        } else {
            warnIfShortOnSpace(in: target.folder)
        }
        if !prompter.isPlaying { play() }
    }

    private func recordingFinished(_ result: Result<URL, Error>) {
        pause()
        switch result {
        case .success(let url):
            let folder = RecordingDestination.name(of: url.deletingLastPathComponent())
            show(L("Gravação salva em \(folder)", "Recording saved to \(folder)"), .saved(url))
            correctLipSync(at: url)
        case .failure(let error):
            if let folder = recordingFolder, !RecordingDestination.isVolumeMounted(folder) {
                let name = RecordingDestination.name(of: folder)
                show(L("Gravação interrompida: o disco de \(name) foi desconectado.", "Recording stopped: the disk for \(name) was disconnected."), .error)
            } else {
                show(L("Não foi possível salvar: \(error.localizedDescription)", "Couldn't save: \(error.localizedDescription)"), .error)
            }
        }
    }

    /// Avisa, sem impedir, quando cabem menos de 10 minutos no disco.
    private func warnIfShortOnSpace(in folder: URL) {
        let files = capture.screen.mode == .screen ? max(capture.screen.outputs.count, 1) : 1
        let rate = capture.effective.megabytesPerMinute * Double(files)
        guard let minutes = RecordingDestination.minutesAvailable(in: folder, megabytesPerMinute: rate), minutes < 10 else { return }
        let time = minutes < 1 ? L("menos de 1 min", "less than 1 min") : "~\(Int(minutes)) min"
        show(L("Pouco espaço em disco: cabem \(time) de gravação.", "Low disk space: room for \(time) of recording."), .error)
    }

    // MARK: Pasta das gravações

    func chooseRecordingsFolder() {
        guard !capture.isRecording else { return }
        let panel = NSOpenPanel()
        panel.message = L("Escolha onde salvar as gravações. O Prompter vai lembrar desta pasta.", "Choose where to save recordings. Prompter will remember this folder.")
        panel.prompt = L("Escolher", "Choose")
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.canCreateDirectories = true
        panel.directoryURL = destination.isDisconnected ? nil : destination.custom ?? RecordingDestination.standard
        guard panel.runModal() == .OK, let url = panel.url else { return }
        do {
            try destination.choose(url)
            if RecordingDestination.limitsFileSize(url) {
                show(L("Este disco só aceita arquivos de até 4 GB: gravações longas vão falhar. Prefira APFS ou exFAT.", "This disk only accepts files up to 4 GB: long recordings will fail. Prefer APFS or exFAT."), .error)
            } else {
                show(L("As gravações vão para \(destination.name)", "Recordings will go to \(destination.name)"), .info)
            }
        } catch {
            show(error.localizedDescription, .error)
        }
    }

    func useStandardRecordingsFolder() {
        destination.useStandard()
        show(L("As gravações vão para \(destination.name)", "Recordings will go to \(destination.name)"), .info)
    }

    func openRecordingsFolder() {
        let target = destination.resolve()
        if let name = target.unavailable {
            show(L("\(name) não está disponível. Abrindo Filmes › Prompter.", "\(name) isn't available. Opening Movies › Prompter."), .error)
        }
        NSWorkspace.shared.open(target.folder)
    }

    // MARK: Roteiro

    func load(_ urls: [URL]) -> Bool {
        guard let url = urls.first,
              let text = try? String(contentsOf: url, encoding: .utf8) else { return false }
        pause()
        prompter.script = text.trimmingCharacters(in: .whitespacesAndNewlines)
        show(L("Roteiro carregado: \(url.lastPathComponent)", "Script loaded: \(url.lastPathComponent)"), .info)
        return true
    }

    func setEditing(_ editing: Bool) {
        if editing { pause(); showFormatPanel = false; showAdjustmentsPanel = false }
        prompter.isEditing = editing
    }

    // MARK: Toast

    func show(_ message: String, _ style: Toast.Style) {
        toast = Toast(message: message, style: style)
        toastTask?.cancel()
        toastTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(5))
            if !Task.isCancelled { toast = nil }
        }
    }

    // MARK: Teclado e trackpad

    /// Retorna true quando o evento foi tratado e não deve seguir adiante.
    private func consume(_ event: NSEvent) -> Bool {
        let inPrompterPanel = event.window?.identifier?.rawValue.hasPrefix(PrompterPanels.identifierPrefix) == true
        if event.type == .scrollWheel, inPrompterPanel, !prompter.isEditing {
            let factor: CGFloat = event.hasPreciseScrollingDeltas ? 1 : 12
            prompter.nudge(-event.scrollingDeltaY * factor)
            return true
        }
        // Popovers, menus e a janela de cores têm a própria janela: deixa os eventos passarem.
        if let window = event.window, window !== NSApp.mainWindow { return false }

        if event.type == .magnify {
            // Pinça no trackpad: zoom digital contínuo.
            guard !prompter.isEditing else { return false }
            setZoom(capture.settings.zoom * (1 + Double(event.magnification)))
            return true
        }

        if event.type == .scrollWheel {
            guard !prompter.isEditing else { return false }
            let factor: CGFloat = event.hasPreciseScrollingDeltas ? 1 : 12
            prompter.nudge(-event.scrollingDeltaY * factor)
            return true
        }

        guard event.modifierFlags.intersection([.command, .control, .option]).isEmpty else { return false }

        if prompter.isEditing {
            if event.keyCode == 53 { setEditing(false); return true }   // Esc
            return false
        }

        switch event.keyCode {
        case 49: togglePlay()                                // Espaço
        case 126: prompter.adjustSpeed(1)                    // ↑
        case 125: prompter.adjustSpeed(-1)                   // ↓
        case 123: prompter.nudge(-prompter.lineStep * 2)     // ←
        case 124: prompter.nudge(prompter.lineStep * 2)      // →
        case 115: prompter.rewind()                          // Home
        case 53:                                             // Esc
            if showFormatPanel || showAdjustmentsPanel || showLUTPanel || showScreenPanel {
                showFormatPanel = false; showAdjustmentsPanel = false; showLUTPanel = false; showScreenPanel = false
            }
            else if capture.isRecording { toggleRecording() }
            else { pause() }
        default:
            switch event.charactersIgnoringModifiers?.lowercased() {
            case "r": toggleRecording()
            case "e": setEditing(true)
            case "v": toggleFollowVoice()
            case "l": toggleAutoLight()
            case "z": cycleZoom()
            case "g": toggleAutoFrame()
            case "t": if showPrompter { placement = placement.next } else { setTeleprompter(true) }
            case "h": toggleTeleprompter()
            case "f": if !capture.isRecording { capture.settings.aspect = capture.settings.aspect.next }
            default: return false
            }
        }
        return true
    }
}
