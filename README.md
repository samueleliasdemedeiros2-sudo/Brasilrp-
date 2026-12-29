# Protótipo 3D de mundo aberto para Android

Projeto-base em Godot Engine 4.x com GDScript e renderizador **Mobile**. O conteúdo visual do protótipo é criado com primitivas e materiais nativos do Godot; não há arquivos de jogos comerciais nem assets externos.

## Executar

1. Instale o Godot Engine 4.x.
2. No Project Manager, importe a pasta deste projeto selecionando `project.godot`.
3. Abra o projeto e pressione **F6/F5** ou **Executar projeto**. Teclado: WASD/setas para movimentar, Espaço para pular e Shift para correr.
4. Para testar a interface mobile no editor, use **Executar projeto** e habilite a emulação de toque nas configurações de depuração do editor. Em um dispositivo, os controles touchscreen são exibidos automaticamente.

## Controles touchscreen

- Arraste o joystick no canto inferior esquerdo para se mover.
- Arraste na metade direita da tela para girar a câmera.
- Toque em **PULAR** para saltar e mantenha **CORRER** pressionado para correr.

## Exportar APK Android ARM64

O preset `Android ARM64` em `export_presets.cfg` gera um APK de depuração para `arm64-v8a` (API mínima 24, alvo 34). Para exportar localmente:

1. Use Godot **4.4.1** e instale seus modelos de exportação.
2. Configure JDK 17 e Android SDK com platform 34, build-tools 34.0.0 e NDK 27.2.12479018.
3. Execute `godot --headless --path . --editor --quit` para importar os recursos e então `godot --headless --path . --install-android-build-template --export-debug "Android ARM64" build/open-world-android.apk`.

O workflow `.github/workflows/android-apk.yml` instala essas versões, configura os caminhos do SDK/JDK no Godot e exporta em GitHub Actions ao enviar alterações para `main`, abrir pull requests para `main` ou disparar manualmente. O APK só é publicado como artifact se a exportação completar e o arquivo contiver a biblioteca `arm64-v8a`. Este preset é para testes de depuração; assinatura de release e publicação exigem configuração própria.

## Estrutura

- `scenes/Main.tscn`: cena de entrada, iluminação, ambiente, jogador, streamer e HUD.
- `player/`: personagem `CharacterBody3D`, câmera em terceira pessoa e movimentação.
- `ui/`: joystick, gesto de câmera, pulo e corrida por toque.
- `scripts/chunk_streamer.gd`: mantém uma grade 3x3 de chunks em torno do jogador e remove os que saem do raio.
- `world/terrain/`: chunk protótipo procedural com terreno, estrada, casas e árvores, usando meshes, colisões e materiais criados pelo próprio projeto.
- `world/cities/`, `vehicles/` e `assets/`: diretórios reservados para conteúdo futuro; ainda não contêm sistemas ou assets implementados.

## Limites atuais

O carregamento por chunks e o cenário genérico estão implementados como base técnica. Los Santos, San Fierro e Las Venturas não foram criadas: não há mapas, dados ou assets dessas cidades neste protótipo. Também não há veículos jogáveis, salvamento, missões ou sistema de streaming assíncrono. Os assets visuais atuais são formas geométricas simples, não modelos de produção.

## Desempenho mobile

O projeto usa o renderizador Mobile, geometria simples, iluminação única e um raio limitado de chunks ativos. O protótipo não define metas de FPS ou compatibilidade garantida para todos os aparelhos; valide resolução, sombras e distância de chunks nos dispositivos-alvo antes de expandir o mundo.
