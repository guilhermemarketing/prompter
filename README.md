# Prompter: teleprompter grátis e automático para macOS

<p align="center">
  <img src="docs/teleprompter-automatico-macos.gif" alt="Teleprompter automático para macOS: o texto do Prompter acompanha a voz, palavra por palavra, e espera durante o improviso" width="820">
</p>

<p align="center"><em>Teleprompter automático: você fala e o texto acompanha. Se improvisar, ele espera; quando você volta ao roteiro, ele se localiza.</em></p>

<p align="center">
  <a href="https://github.com/guilhermemarketing/prompter/stargazers"><img src="https://img.shields.io/github/stars/guilhermemarketing/prompter?style=flat&logo=github&label=estrelas" alt="Estrelas no GitHub"></a>
  <img src="https://img.shields.io/badge/macOS-26%2B-000000?logo=apple" alt="macOS 26 ou posterior">
  <img src="https://img.shields.io/badge/Apple%20Silicon-M1%2B-555555" alt="Apple Silicon">
  <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/guilhermemarketing/prompter?label=licen%C3%A7a" alt="Licença MIT"></a>
  <img src="https://img.shields.io/badge/pre%C3%A7o-gr%C3%A1tis-2ea44f" alt="Grátis">
</p>

**Prompter é um teleprompter grátis para macOS que rola sozinho conforme você fala e grava câmera, tela e microfone no mesmo app.** Dá para gravar Reels, vídeos para o YouTube, videoaulas e tutoriais direto do Mac, lendo o roteiro sem desviar o olhar da câmera. Quando não precisar de roteiro, oculte o teleprompter e use o app só para gravar. É open-source (MIT), sem assinatura, sem compras dentro do app e sem marca d'água. Feito em Swift para Mac com Apple Silicon (M1, M2, M3, M4 e posteriores), com todo o processamento no próprio computador.

Criado por **[Gui · gui.marketing](https://gui.marketing)**.

<p align="center">
  <a href="https://github.com/guilhermemarketing/prompter/stargazers"><img src="https://img.shields.io/github/stars/guilhermemarketing/prompter?style=social" alt="Dê uma estrela ao Prompter no GitHub"></a>
  <br>
  <sub>Se o Prompter te ajudou, deixe uma ⭐: isso ajuda outras pessoas a encontrar este teleprompter grátis.</sub>
</p>

*English below: [free teleprompter for Mac](#english).*

## Teleprompter automático: o texto segue a sua voz

O modo voz é o coração do Prompter. Em vez de rolar numa velocidade fixa que você precisa acompanhar, o teleprompter automático ouve a sua fala e avança o texto no seu ritmo:

- **Palavra por palavra:** o que você já falou fica apagado e a linha seguinte sobe sozinha até a altura da câmera.
- **Improviso sem perder o lugar:** se você sai do roteiro, o texto espera. Quando você volta, ele encontra o trecho e continua.
- **Trechos pulados:** se você pula uma frase ou um parágrafo, ele se reencontra mais adiante.
- **Sem controle remoto, pedal ou ajuste de velocidade:** você só fala. Se quiser reposicionar, role no trackpad.
- **No próprio Mac:** o reconhecimento de voz roda on-device, em português, inglês, espanhol, francês, italiano ou alemão, conforme o idioma do roteiro.

## Interface

<p align="center">
  <img src="docs/teleprompter-mac-fixo-junto-da-camera.jpg" alt="Teleprompter para Mac fixo no topo da tela, junto da câmera, com a gravação em 16:9" width="820">
  <br><sub>Teleprompter fixo no topo da tela, junto da câmera, gravando em 16:9.</sub>
</p>

<table>
  <tr>
    <td width="50%"><img src="docs/gravar-reels-no-mac-9x16.jpg" alt="Gravar Reels no Mac com teleprompter no formato vertical 9:16"><br><sub>Reels, TikTok e Shorts em 9:16.</sub></td>
    <td width="50%"><img src="docs/gravar-videoaula-no-mac-tela-e-camera.jpg" alt="Gravar videoaula no Mac: tela com a câmera em destaque e teleprompter"><br><sub>Videoaula: tela com a câmera em destaque.</sub></td>
  </tr>
</table>

## Por que usar o Prompter como teleprompter no Mac

- **100% gratuito de verdade:** nenhum recurso fica atrás de pagamento. Código aberto no GitHub.
- **Segue a sua fala:** o texto rola sozinho enquanto você fala, como um karaokê. Você não precisa ajustar a velocidade nem usar pedal ou controle remoto.
- **Teleprompter e gravador juntos:** grava a câmera, a tela ou as duas, com áudio sincronizado. Você não precisa de OBS nem de outro gravador.
- **Texto perto da câmera:** o roteiro pode ficar fixo no topo da tela, junto da câmera do MacBook ou do iMac, para o seu olhar continuar na lente.
- **Privado:** transcrição, recorte de fundo e sincronia rodam no Mac. Nenhum roteiro ou vídeo é enviado para a internet.
- **Português e inglês:** a interface segue o idioma do Mac: português quando o sistema está em português e inglês nos demais idiomas.

## Recursos do teleprompter

- **Modo voz (karaokê):** transcrição de fala on-device. As palavras já ditas ficam apagadas e a próxima linha sobe sozinha. Tolera improvisos e trechos pulados. O idioma (português, inglês e outros) é detectado pelo roteiro.
- **Modo tempo:** rolagem em velocidade constante, ajustável pelo teclado.
- **Três posições do texto:**
  - sobre a prévia da câmera;
  - em caixa solta sempre à frente das outras janelas;
  - fixo no topo da tela, junto da câmera.
- **Tamanho da fonte e atalhos de teclado** para controlar tudo sem tirar os olhos do texto.
- **Teleprompter opcional:** oculte o texto com H quando quiser só gravar, por exemplo uma videoaula, e mostre de novo quando precisar.

## Gravar Reels no Mac com teleprompter

Escolha o formato 9:16 e grave Reels, TikTok e Shorts direto do Mac, já recortados na vertical, em até 4K. O roteiro fica junto da câmera e rola sozinho enquanto você fala, então o vídeo sai com você olhando para a lente, sem decorar o texto e sem celular. Os formatos 4:5 (feed) e 16:9 (YouTube) funcionam do mesmo jeito.

## Gravar videoaula no Mac

Para videoaulas, cursos online e tutoriais, use o modo Tela: grave a tela inteira, uma janela ou uma área, com a sua câmera em destaque sobre o conteúdo. Leia o roteiro no teleprompter ou, se preferir falar livremente, oculte o teleprompter (tecla H) e use o Prompter só como gravador de tela e câmera. Para aulas longas, gravar só a composição deixa o Mac mais leve.

## Gravação de vídeo com teleprompter

- **Câmera:** formatos 16:9 (YouTube), 9:16 (Reels, TikTok, Shorts) e 4:5 (feed), com o recorte já na prévia. Resolução HD, 2K ou 4K, a 24, 30 ou 60 fps, conforme a câmera.
- **Gravação de tela com câmera:**
  - tela inteira, janela ou área desenhada;
  - câmera em destaque em círculo, quadrado ou retângulo, que você arrasta e redimensiona na prévia;
  - você escolhe os arquivos: composição, só a tela e/ou só a câmera, todos sincronizados.
- **Imagem:**
  - luz automática guiada pelo rosto;
  - ajustes de contraste, brilho, pretos, sombras, brancos, nitidez e matiz, com presets;
  - LUTs `.cube` (5 incluídas) com controle de intensidade;
  - fundo chroma key (verde, azul ou vermelho) e estilos cel-shading e adesivo.
- **Qualidade:** Econômica, Recomendada, Superior HEVC, Superior ProRes 422 HQ ou taxa personalizada até 250 Mbps.
- **Áudio:**
  - microfone mono gravado nos dois canais;
  - correção automática da sincronia labial depois de cada gravação, sem recodificar;
  - fila de áudio sem descartes.
- **Cor fiel:** os arquivos saem marcados como sRGB e ficam iguais à prévia.
- **Pasta das gravações:** salve onde quiser, inclusive num SSD externo, em **⋯ → Salvar em → Escolher pasta…**. O Prompter lembra da escolha:
  - se o disco estiver desconectado ao gravar, avisa, salva em Filmes › Prompter e volta ao disco quando ele reaparecer;
  - se o disco sumir ou encher no meio da gravação, para e avisa na hora;
  - se couberem menos de 10 minutos, avisa antes.

## Zoom, enquadramento automático, chroma key, luz, filtros e LUTs na webcam do Mac

Tudo roda na GPU, em tempo real, e o que você vê na prévia é exatamente o que vai para o arquivo.

### Chroma key no Mac sem tela verde

O Prompter recorta você do fundo com a segmentação de pessoas da Apple, sem tela verde, sem pano e sem luz especial:

- **Fundos sólidos:** verde, azul ou vermelho, para recortar depois no editor (Premiere, DaVinci, Final Cut, CapCut).
- **Cel-shading:** visual de desenho, com força ajustável de 0 a 100%.
- **Adesivo:** recorte com borda e contorno, como figurinha. A espessura e as cores são personalizáveis.

<p align="center">
  <img src="docs/chroma-key-mac-sem-tela-verde.jpg" alt="Chroma key no Mac sem tela verde: fundo verde, azul e vermelho e estilos cel-shading e adesivo no Prompter" width="900">
</p>

### Luz automática para webcam

Com a luz automática ligada (tecla L), o app:

- mede o brilho do rosto várias vezes por segundo;
- corrige a exposição de forma suave, sem saltos no vídeo;
- clareia as sombras e protege os realces.

É o ajuste que salva gravações em quarto escuro ou com luz de janela variando.

<p align="center">
  <img src="docs/luz-automatica-webcam-mac.jpg" alt="Luz automática para webcam no Mac: o mesmo quadro escuro sem e com a correção de exposição pelo rosto" width="900">
  <br><sub>Na imagem, o ambiente foi escurecido de propósito para mostrar a correção.</sub>
</p>

### Filtros e presets de cor

Seis presets prontos: Natural, Nítido, Contraste, Suave, Luminoso e Cinema. Você também pode ajustar contraste, brilho, pretos, sombras, brancos, nitidez e matiz, e salvar seus próprios presets.

<p align="center">
  <img src="docs/filtros-presets-de-cor-webcam.jpg" alt="Filtros para webcam no Mac: presets de cor Natural, Nítido, Contraste, Suave, Luminoso e Cinema" width="900">
</p>

### LUTs .cube com intensidade ajustável

Cinco LUTs incluídos: Vibrante, Cinema, Noir, Pop e Midsommar. Você também pode importar seus LUTs 3D `.cube` de até 64³. A intensidade vai de 0 a 100%, para um look sutil ou carregado.

<p align="center">
  <img src="docs/luts-cube-webcam-mac.jpg" alt="LUTs .cube na webcam do Mac: Original, Vibrante, Cinema, Noir, Pop e Midsommar" width="900">
</p>

<p align="center">
  <img src="docs/intensidade-do-lut.gif" alt="Intensidade do LUT ajustável de 0 a 100% na webcam do Mac" width="640">
</p>

### Zoom digital

Aproxime e afaste a imagem da câmera sem mexer na câmera:

- **Botões − e +:** afastam e aproximam a imagem, de 1× até 3×.
- **Selo de zoom:** clique para alternar entre 1×, 1,2×, 1,5×, 2× e 3×, como na Câmera do iPhone (tecla Z).
- **Pinça no trackpad:** ajuste contínuo do zoom.
- **Atalhos:** ⌥⌘= para aproximar, ⌥⌘− para afastar e ⌥⌘0 para voltar a 1×.

O zoom é aplicado na prévia e na gravação, com transição suave. Para não perder nitidez, o app passa a capturar no maior formato da câmera quando o zoom está ativo. Uma câmera 4K aguenta até 2× sem perda em vídeos 1080p.

<p align="center">
  <img src="docs/zoom-digital-webcam-mac.jpg" alt="Zoom digital na webcam do Mac: 1×, 1,5× e 2× no Prompter" width="900">
</p>

### Enquadramento automático (gimbal virtual)

Opcional: ligue e desligue no botão de pessoa da barra ou pela tecla G. Com ele ligado, o Prompter:

- detecta o seu rosto;
- move o recorte da imagem para manter você no centro, com os olhos no terço superior;
- deixa sempre uma folga acima da cabeça, para facilitar recortes na edição, e afasta o zoom quando você chega perto demais;
- ignora movimentos pequenos;
- acompanha os grandes com suavidade, como um gimbal.

É ideal para Reels em 9:16, em que a imagem da câmera deixa muita sobra nas laterais. Funciona com qualquer câmera, sem acessório. Com câmeras que já têm rastreamento próprio, como as OBSBOT, use um ou outro.

<p align="center">
  <img src="docs/enquadramento-automatico-webcam-mac.gif" alt="Enquadramento automático na webcam do Mac: sem e com o gimbal virtual do Prompter acompanhando o rosto em 9:16" width="420">
  <br><sub>Simulação de movimento: a mesma cena com o enquadramento desligado e ligado.</sub>
</p>

<sub>Todas as imagens desta seção foram geradas pelo próprio Prompter, com o mesmo processamento da gravação, a partir de uma foto de exemplo criada por IA.</sub>

## Baixar o teleprompter grátis para Mac

<p align="center"><a href="https://github.com/guilhermemarketing/prompter/releases/latest/download/Prompter.zip"><strong>⬇ Baixar o Prompter para macOS (grátis)</strong></a></p>

Requisitos: Mac com Apple Silicon (M1 ou posterior) e macOS 26 ou posterior.

## Como instalar

1. Baixe o [Prompter.zip](https://github.com/guilhermemarketing/prompter/releases/latest/download/Prompter.zip) e abra o arquivo para descompactar.
2. Arraste o **Prompter** para a pasta **Aplicativos**.
3. Abra o app. Como ele não é distribuído pela App Store, o macOS avisa que não pode verificar o desenvolvedor na primeira vez. Clique em **OK**.
4. Vá em **Ajustes do Sistema → Privacidade e Segurança**, role até o aviso sobre o Prompter e clique em **Abrir Mesmo Assim**. Isso só é preciso uma vez.
5. Permita câmera e microfone. Para gravar a tela, permita também Gravação de Tela.

Se preferir o Terminal, este comando libera o app no lugar dos passos 3 e 4:

```bash
xattr -dr com.apple.quarantine /Applications/Prompter.app
```

Todas as versões e notas de mudança ficam em [Releases](https://github.com/guilhermemarketing/prompter/releases).

## Atualizações

A partir da versão 2.3, o Prompter se atualiza sozinho pelo [Sparkle](https://sparkle-project.org), o sistema de atualização usado pela maioria dos apps de Mac fora da App Store:

- Na segunda abertura, o app pergunta se pode verificar atualizações automaticamente. Com o sim, ele consulta o GitHub uma vez por dia.
- Quando há versão nova, aparece o aviso com as novidades e o botão **Instalar atualização**. O app baixa, instala e reabre. O passo "Abrir Mesmo Assim" não se repete.
- Para verificar na hora, use **Prompter → Verificar atualizações…** ou o menu **⋯** da barra.
- Cada atualização é assinada com uma chave EdDSA (chave pública em `SUPublicEDKey`, no `Info.plist`). O app recusa pacotes sem essa assinatura.
- Roteiro, ajustes e permissões de câmera, microfone e tela continuam depois de atualizar.
- Para ligar ou desligar a verificação automática, use **⋯ → Verificar atualizações automaticamente**.

**Se você tem a versão 2.2 ou anterior:** baixe a versão mais recente uma última vez e substitua o app em Aplicativos. Daí em diante, as atualizações chegam sozinhas.

Para receber um e-mail a cada versão nova, use no GitHub **Watch → Custom → Releases**.

## Compilar a partir do código-fonte

Precisa das Command Line Tools do Xcode (`xcode-select --install`). O Xcode completo não é necessário.

```bash
git clone https://github.com/guilhermemarketing/prompter.git
cd prompter
./build.sh --install
```

O comando compila o app e copia o **Prompter** para `/Applications`. Sem `--install`, o app fica em `dist/Prompter.app`.

Variáveis opcionais:

- `PROMPTER_SCRATCH`: pasta de build (padrão: `$TMPDIR/prompter-build`).
- `PROMPTER_SIGNING_IDENTITY`: certificado de assinatura (padrão: `Prompter Local Signing`).

### Assinatura estável (recomendado)

Com assinatura ad-hoc, o macOS pede de novo câmera, microfone e Gravação de Tela a cada build. Para evitar isso, crie uma vez um certificado de assinatura local no seu Chaves:

```bash
cat > /tmp/prompter-cert.cnf <<'EOF'
[ req ]
distinguished_name = dn
prompt = no
x509_extensions = ext
[ dn ]
CN = Prompter Local Signing
[ ext ]
basicConstraints = critical, CA:false
keyUsage = critical, digitalSignature
extendedKeyUsage = critical, codeSigning
EOF
openssl req -x509 -newkey rsa:2048 -nodes -keyout /tmp/k.pem -out /tmp/c.pem -days 3650 -config /tmp/prompter-cert.cnf
openssl pkcs12 -export -inkey /tmp/k.pem -in /tmp/c.pem -name "Prompter Local Signing" -out /tmp/id.p12 -passout pass:temp
security import /tmp/id.p12 -k ~/Library/Keychains/login.keychain-db -P temp -T /usr/bin/codesign
rm -P /tmp/k.pem /tmp/id.p12 /tmp/c.pem /tmp/prompter-cert.cnf
```

## Permissões e privacidade

O app pede acesso à câmera e ao microfone. Para gravar a tela, pede também Gravação de Tela e Áudio do Sistema. Nada sai do Mac: transcrição, segmentação de pessoa e análise de sincronia rodam localmente. Na primeira vez em que o modo voz é usado num idioma, o macOS baixa o modelo de voz da Apple. A única outra conexão é a verificação de atualizações (abaixo), que só consulta qual é a versão mais recente e pode ser desligada.

Os vídeos ficam em `~/Movies/Prompter/` ou na pasta que você escolher em **⋯ → Salvar em**.

## Atalhos de teclado

| Ação | Atalho |
|---|---|
| Ouvir / rolar / pausar | Espaço |
| Modo voz ↔ tempo | V (⇧⌘V) |
| Velocidade (modo tempo) | ↑ ↓ |
| Voltar / avançar um trecho | ← → (ou trackpad) |
| Voltar ao início | ⌘↑ ou Home |
| Texto maior / menor | ⌘= / ⌘− |
| Alternar formato | F |
| Luz automática | L (⇧⌘L) |
| Zoom digital (1× → 1,2× → 1,5× → 2× → 3×) | Z, pinça no trackpad, ⌥⌘= / ⌥⌘− / ⌥⌘0 |
| Enquadramento automático | G (⇧⌘G) |
| Posição do teleprompter | T |
| Ocultar / mostrar teleprompter | H (⇧⌘H) |
| Gravar / parar | R (⌘R) |
| Editar roteiro | E (⌘E; Esc fecha) |
| Pasta de gravações | ⇧⌘O |

## Perguntas frequentes

### O que é um teleprompter?

Teleprompter é um aparelho ou programa que exibe o roteiro perto da câmera e o rola enquanto você lê. Use-o para gravar vídeos, aulas e apresentações olhando para a lente, sem decorar nada. No Mac, o Prompter mostra o roteiro logo abaixo da webcam.

### O que é um teleprompter automático?

Teleprompter automático rola o texto sozinho, acompanhando a sua voz, sem velocidade fixa nem operador. No Prompter, o reconhecimento de fala localiza a palavra que você diz e sobe a linha até a câmera. Improvise ou pause à vontade: ele espera e retoma.

### Qual o melhor teleprompter para Mac?

O melhor teleprompter para Mac rola pela sua voz, mantém o texto junto da câmera e grava o vídeo no mesmo app. O Prompter reúne tudo isso de graça, com gravação em até 4K, Reels em 9:16 e processamento no próprio Mac. Instale e compare.

### Existe teleprompter grátis para Mac?

Sim. O Prompter é um teleprompter grátis para Mac, open-source, sem assinatura, compras no app ou marca d'água. Muitos apps gratuitos cobram para liberar recursos; no Prompter, rolagem pela voz, gravação em 4K e gravação de tela já vêm inclusas. Instale e use sem limite.

### Como gravar Reels no Mac?

Para gravar Reels no Mac, abra o Prompter, escolha o formato 9:16 e cole o roteiro com a tecla E. Ative o modo voz com V e grave com R. O vídeo sai vertical, em até 4K, pronto para Instagram, TikTok e YouTube Shorts.

### Como usar teleprompter no Mac?

Instale o Prompter, permita câmera e microfone e cole o roteiro com a tecla E. Deixe o texto junto da câmera com T, ative o modo voz com V e grave com R. Fale naturalmente: o texto acompanha você e o vídeo vai para Filmes.

### Como gravar videoaula no Mac?

Para gravar videoaula no Mac, abra o Prompter, ative o modo Tela e escolha a tela, uma janela ou uma área. Sua câmera aparece em destaque sobre a aula. Use o roteiro no teleprompter ou oculte-o com H e grave com R.

### Dá para usar o Prompter sem teleprompter?

Sim. Pressione H ou clique no ícone de olho para ocultar o teleprompter, e o Prompter vira só um gravador de câmera e tela. É o jeito mais simples de gravar videoaulas, tutoriais e cursos online sem roteiro, com áudio sincronizado e até 4K.

### O teleprompter precisa de internet?

Não. O reconhecimento de voz roda no próprio Mac, e o roteiro, a voz e os vídeos nunca saem do computador. A internet só serve para baixar uma vez o modelo de voz da Apple e, se você permitir, verificar atualizações do app.

### O Prompter funciona em MacBook e iMac?

Sim. O Prompter funciona em MacBook, iMac, Mac mini e Mac Studio com Apple Silicon e macOS 26 ou posterior. Use a câmera embutida ou uma webcam USB e o microfone do Mac ou um externo. Deixe o texto fixo junto da câmera embutida.

### Dá para usar chroma key no Mac sem tela verde?

Sim. O Prompter recorta você do fundo com a segmentação de pessoas da Apple, sem tela verde nem iluminação especial. Escolha fundo verde, azul ou vermelho para recortar na edição, ou os estilos cel-shading e adesivo para um visual pronto.

### Como melhorar a iluminação da webcam no Mac?

Ligue a luz automática do Prompter (tecla L). Ela mede o brilho do seu rosto várias vezes por segundo, corrige a exposição e clareia as sombras sem estourar o fundo. Para o resto, use os presets de cor ou ajuste contraste, brilho e sombras.

### Como fazer a webcam do Mac seguir meu rosto?

Ligue o enquadramento automático do Prompter (tecla G). Ele detecta seu rosto e move o recorte com suavidade para manter você no centro, com folga acima da cabeça para facilitar recortes. Funciona com qualquer câmera e brilha nos Reels em 9:16.

### Posso usar LUT na webcam do Mac?

Sim. O Prompter aplica LUTs .cube na prévia e na gravação, em tempo real. Ele vem com cinco LUTs (Vibrante, Cinema, Noir, Pop e Midsommar), importa os seus e deixa ajustar a intensidade de 0 a 100% para um efeito sutil.

### Dá para gravar a tela e a câmera ao mesmo tempo?

Sim. Escolha o modo Tela e grave a tela inteira, uma janela ou uma área, com a sua câmera em destaque em círculo, quadrado ou retângulo. Arraste o destaque pela prévia e, para editar depois, salve também a tela e a câmera em arquivos separados.

## Arquitetura

- **`CaptureEngine`:** câmera, microfone e captura de tela.
- **`FrameProcessor`:** luz, cor, LUT, máscara de pessoa e chroma, recorte e escala na GPU, com renderização assíncrona.
- **`ScreenCompositor`:** tela mais câmera em destaque.
- **`MovieWriter`:** AVAssetWriter com fila de áudio e preenchimento de lacunas.
- **`RecordingDestination`:** pasta das gravações, com memória da escolha e reserva quando o disco não está conectado.
- **`SpeechFollower` + `ScriptAligner`:** voz → posição no roteiro.
- **`PrompterLayout` + `PrompterTextView`:** TextKit, karaokê e rolagem a 120 Hz.
- **`LipSync`:** medição e correção da sincronia labial, nos dois sentidos (−500 a +500 ms). Para medir ou corrigir um arquivo: `--measure-sync ARQUIVO` ou `--fix-sync ARQUIVO`.
- **`DemoRenderer`:** gera a animação deste README com o mesmo código do app (`--demo-render ROTEIRO VOZ PASTA`).
- **`LookRenderer`:** gera as imagens de chroma key, luz, presets, LUTs e zoom passando uma foto pelo `FrameProcessor` (`--render-looks FOTO PASTA`) e simula o enquadramento automático com movimento (`--render-framing-demo FOTO PASTA`).

`@ViewState` é um alias de `SwiftUI.State` para compilar sem o plugin de macros, que só acompanha o Xcode.

## Histórico de estrelas

<a href="https://star-history.com/#guilhermemarketing/prompter&Date">
  <img src="https://api.star-history.com/svg?repos=guilhermemarketing/prompter&type=Date" alt="Histórico de estrelas do Prompter no GitHub" width="600">
</a>

## Licença e autoria

MIT. Veja [LICENSE](LICENSE).

Prompter foi criado por [Gui, do gui.marketing](https://gui.marketing).

---

## English

**Prompter is a free, open-source automatic teleprompter for Mac: it follows your voice and records your camera, screen and microphone.** You can record Reels, YouTube videos, video lessons and tutorials straight from your Mac, or hide the teleprompter and use it as a plain camera and screen recorder. There is no subscription, no in-app purchase and no watermark. It is native Swift for Apple Silicon Macs running macOS 26 or later, and everything runs on-device.

<p align="center">
  <img src="docs/automatic-teleprompter-for-mac.gif" alt="Automatic teleprompter for Mac: Prompter follows your voice word by word and waits while you improvise" width="820">
  <br><em>Automatic teleprompter: you talk and the text follows. Improvise and it waits; get back to the script and it finds its place.</em>
</p>

- **Automatic, voice-follow teleprompter:** on-device speech recognition scrolls the script as you read, karaoke-style. If you improvise, it waits; when you return to the script, it finds its place. A constant-speed mode is also available.
- **Flexible placement:** the text can sit over the camera preview, float above other apps, or stay pinned at the top of the screen next to the camera.
- **Camera recording:** 16:9, 9:16 and 4:5 crops with live preview, up to 4K at 60 fps.
- **Screen recording with camera:** record a display, a window or a selected area, with a draggable camera bubble. Composite, screen-only and camera-only files stay in sync.
- **Look:**
  - face-aware auto exposure;
  - color adjustments with presets;
  - `.cube` LUTs (five included);
  - chroma-key backgrounds and cel-shading or sticker styles;
  - digital zoom (1× to 3×, pinch on the trackpad);
  - optional auto framing (virtual gimbal) that keeps your face centered, with room above your head.

<p align="center">
  <img src="docs/chroma-key-mac-no-green-screen.jpg" alt="Chroma key on a Mac without a green screen: green, blue and red backgrounds plus cel-shading and sticker styles in Prompter" width="820">
  <br><img src="docs/auto-light-webcam-mac.jpg" alt="Auto light for a Mac webcam: the same dark frame without and with face-based exposure correction" width="820">
  <br><img src="docs/auto-framing-webcam-mac.gif" alt="Auto framing on a Mac webcam: Prompter's virtual gimbal keeps the face centered in 9:16" width="420">
  <br><img src="docs/lut-intensity.gif" alt="Adjustable LUT intensity from 0 to 100% on a Mac webcam" width="640">
  <br><sub>Rendered by Prompter itself, with the same processing as a recording, from an AI-generated sample photo.</sub>
</p>
- **Quality and audio:**
  - HEVC or ProRes 422 HQ;
  - dual-mono microphone;
  - automatic lip-sync correction after each recording;
  - drop-free audio pipeline.
- **Recordings folder:** save anywhere, including an external SSD, from **⋯ → Save to → Choose Folder…**. Prompter remembers your choice, and falls back to Movies › Prompter with a notice if the disk is not connected.

### Frequently asked questions

#### What is an automatic teleprompter?

An automatic teleprompter scrolls the script by itself, following your voice instead of a fixed speed or an operator. Prompter uses on-device speech recognition to find the word you are saying and moves that line up to the camera. Improvise or pause freely: it waits.

#### What is the best teleprompter for Mac?

The best teleprompter for Mac follows your voice, keeps the script next to the camera and records the video in the same app. Prompter does all of this for free, with up to 4K recording, vertical 9:16 Reels and on-device processing. Install it and compare.

#### How do I record Reels on a Mac?

To record Reels on a Mac, open Prompter, choose the 9:16 format and paste your script with the E key. Turn on voice mode with V and record with R. The vertical video comes out in 4K, ready for Instagram, TikTok and YouTube Shorts.

#### How do I record a video lesson on a Mac?

To record a video lesson on a Mac, open Prompter, switch to Screen mode and pick a display, window or area. Your camera appears on top of the lesson. Read your script on the teleprompter or hide it with H, then record with R.

#### How do I make my Mac webcam follow my face?

Turn on Prompter's auto framing with the G key. It detects your face and smoothly moves the crop to keep you centered, with room above your head for easy cropping. It works with any camera and shines in vertical 9:16 Reels.

#### Can I use chroma key on a Mac without a green screen?

Yes. Prompter separates you from the background with Apple's person segmentation, so you need no green screen or special lighting. Pick a green, blue or red background to key out in editing, or the cel-shading and sticker styles for a finished look.

**Install:** [download Prompter.zip](https://github.com/guilhermemarketing/prompter/releases/latest/download/Prompter.zip), unzip it and move Prompter to Applications. On first launch, macOS cannot verify the developer: open **System Settings → Privacy & Security** and click **Open Anyway**. From version 2.3 on, Prompter updates itself through Sparkle: it checks GitHub once a day if you allow it, and installs updates with one click (use **Prompter → Check for Updates…** to check now). To build from source, you need the Xcode Command Line Tools: clone the repository and run `./build.sh --install`. The *Assinatura estável* section above shows how to create a local signing certificate, so macOS keeps camera, microphone and screen permissions across builds.

The interface follows your Mac's language: Portuguese on Portuguese systems, English everywhere else.

Created by [Gui · gui.marketing](https://gui.marketing). If Prompter helps you, please ⭐ the repository. License: MIT.
