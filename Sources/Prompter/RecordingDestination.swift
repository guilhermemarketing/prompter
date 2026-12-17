import AppKit
import SwiftUI

/// Pasta das gravações: Filmes › Prompter por padrão, ou a que a pessoa escolher (por exemplo, num
/// SSD externo). A escolha fica nas preferências. Se o disco não estiver conectado, a gravação vai
/// para a pasta padrão, com aviso, e a escolha volta a valer quando ele reaparece.
@MainActor
final class RecordingDestination: ObservableObject {
    enum Failure: LocalizedError {
        case notWritable(String)
        var errorDescription: String? {
            switch self {
            case .notWritable(let name): L("O Prompter não consegue gravar em \(name).", "Prompter can't write to \(name).")
            }
        }
    }

    /// Onde a próxima gravação vai ser salva. `unavailable` traz o nome da pasta escolhida que falhou.
    struct Resolved {
        let folder: URL
        let unavailable: String?
    }

    private static let key = "recordingsFolder"
    private let defaults: UserDefaults
    /// Pasta escolhida; nil = padrão.
    @Published private(set) var custom: URL?
    private var observers: [NSObjectProtocol] = []

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        custom = defaults.string(forKey: Self.key).map { URL(fileURLWithPath: $0, isDirectory: true) }
        // O menu mostra se o disco está conectado: redesenha quando um volume entra ou sai.
        observers = [NSWorkspace.didMountNotification, NSWorkspace.didUnmountNotification].map {
            NSWorkspace.shared.notificationCenter.addObserver(forName: $0, object: nil, queue: .main) { [weak self] _ in
                MainActor.assumeIsolated { self?.objectWillChange.send() }
            }
        }
    }

    static var standard: URL {
        FileManager.default.urls(for: .moviesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Prompter", isDirectory: true)
    }

    /// A pasta escolhida está num disco que não está conectado.
    var isDisconnected: Bool { custom.map { !Self.isVolumeMounted($0) } ?? false }

    /// Nome curto da pasta em uso: "Filmes › Prompter", "SSD › Gravações".
    var name: String { Self.name(of: custom ?? Self.standard) }

    /// Grava a escolha, depois de confirmar com um arquivo de teste que dá para escrever lá.
    func choose(_ url: URL) throws {
        guard url.standardizedFileURL.path != Self.standard.standardizedFileURL.path else { return useStandard() }
        guard Self.prepare(url) else { throw Failure.notWritable(Self.name(of: url)) }
        custom = url
        defaults.set(url.path, forKey: Self.key)
    }

    func useStandard() {
        custom = nil
        defaults.removeObject(forKey: Self.key)
    }

    /// Pasta pronta para gravar agora: a escolhida ou, se ela não responder, a padrão.
    func resolve() -> Resolved {
        if let custom {
            if Self.isVolumeMounted(custom), Self.prepare(custom) { return Resolved(folder: custom, unavailable: nil) }
            _ = Self.prepare(Self.standard)
            return Resolved(folder: Self.standard, unavailable: Self.name(of: custom))
        }
        _ = Self.prepare(Self.standard)
        return Resolved(folder: Self.standard, unavailable: nil)
    }

    // MARK: Disco

    /// Em /Volumes/X, confere se X é mesmo um disco montado (sem ele, a pasta não deve ser recriada).
    static func isVolumeMounted(_ url: URL) -> Bool {
        let parts = url.standardizedFileURL.pathComponents
        guard parts.count > 2, parts[1] == "Volumes" else { return true }
        let root = "/Volumes/" + parts[2]
        let mounted = FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: nil, options: []) ?? []
        return mounted.contains { $0.standardizedFileURL.path == root }
    }

    /// Cria a pasta se faltar e testa a escrita (permissão do macOS, disco só de leitura).
    private static func prepare(_ url: URL) -> Bool {
        let probe = url.appendingPathComponent(".prompter-\(UUID().uuidString)")
        do {
            try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
            try Data([0]).write(to: probe)
            try FileManager.default.removeItem(at: probe)
            return true
        } catch {
            screenLog.error("pasta de gravações indisponível: \(error.localizedDescription, privacy: .public)")
            return false
        }
    }

    /// Minutos de gravação que cabem no disco da pasta.
    static func minutesAvailable(in folder: URL, megabytesPerMinute: Double) -> Double? {
        guard megabytesPerMinute > 0,
              let free = try? folder.resourceValues(forKeys: [.volumeAvailableCapacityKey]).volumeAvailableCapacity else { return nil }
        return Double(free) / 1_000_000 / megabytesPerMinute
    }

    /// Discos FAT32 não aceitam arquivos acima de 4 GB, e a gravação falharia no meio.
    static func limitsFileSize(_ folder: URL) -> Bool {
        guard let limit = try? folder.resourceValues(forKeys: [.volumeMaximumFileSizeKey]).volumeMaximumFileSize else { return false }
        return limit > 0 && limit <= 4_294_967_296
    }

    static func name(of url: URL) -> String {
        let url = url.standardizedFileURL
        if url.path == standard.standardizedFileURL.path { return L("Filmes › Prompter", "Movies › Prompter") }
        let parts = url.pathComponents
        if parts.count > 2, parts[1] == "Volumes" {
            let inside = parts.dropFirst(3)
            return ([parts[2]] + (inside.count > 1 ? ["…"] : []) + inside.suffix(1)).joined(separator: " › ")
        }
        return parts.filter { $0 != "/" }.suffix(2).joined(separator: " › ")
    }
}

/// "Salvar gravações em…" (menu Controles e menu ⋯).
struct RecordingFolderMenu: View {
    let app: AppState
    @ObservedObject var destination: RecordingDestination
    let isRecording: Bool

    var body: some View {
        Menu(L("Salvar em: \(destination.name)", "Save to: \(destination.name)")) {
            if destination.isDisconnected {
                Text(L("Disco desconectado: por enquanto, grava em Filmes › Prompter",
                       "Disk disconnected: recording to Movies › Prompter for now"))
                Divider()
            }
            Button(L("Escolher pasta…", "Choose Folder…")) { app.chooseRecordingsFolder() }
            Button(L("Usar a pasta padrão (Filmes › Prompter)", "Use the default folder (Movies › Prompter)")) { app.useStandardRecordingsFolder() }
                .disabled(destination.custom == nil)
        }
        .disabled(isRecording)
    }
}
