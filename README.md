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

## Exportar APK

1. No editor Godot, abra **Editor > Gerenciar modelos de exportação** e instale os modelos correspondentes à versão do editor.
2. Configure o Android SDK/JDK em **Editor > Configurações do editor > Exportar > Android**. Instale os componentes exigidos pela documentação da sua versão do Godot.
3. Abra **Projeto > Exportar**, adicione uma predefinição **Android** e configure o identificador de pacote e as opções de assinatura necessárias.
4. Exporte como APK para testes locais. Para distribuição, configure uma chave de assinatura de release e siga os requisitos atuais da Google Play.

Não há uma predefinição de exportação ou credenciais de assinatura embutidas: elas dependem do ambiente de publicação.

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
