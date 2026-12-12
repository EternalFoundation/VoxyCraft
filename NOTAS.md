# VoxelCraft — notas de progresso (para retomar o trabalho)

Pedido original: jogo de voxel estilo Minecraft Java, em Python, empacotado como .flatpak,
mundo procedural, 25 mecânicas de sobrevivência, animais (vaca, galinha, porco, ovelha),
monstros (zumbi + mob explosivo). O mob explosivo tem design ORIGINAL ("Estourador").

## Ambiente onde foi escrito
- Sem pygame/OpenGL/flatpak instalados e sem rede. Só numpy + PIL.
- Por isso: renderizador = raycaster DDA em numpy (testável aqui); pygame só para janela/entrada.
- O .flatpak NÃO pôde ser construído aqui (sem flatpak-builder). Fica manifest + build.sh.

## Arquitetura (pasta voxelcraft/voxelcraft/)
- data.py      blocos, itens, ferramentas, receitas, fundição, texturas procedurais, ícones  [PRONTO]
- worldgen.py  mundo 160x64x160 com relevo, praias, água, cavernas, lava, minérios, árvores [PRONTO, testado]
- world.py     World (get/set, hmap, gravidade areia, explosão, fornalhas, pick DDA)        [PRONTO]
- entities.py  Body (física), Mob + IA (cow pig chicken sheep zombie bomber)                 [PRONTO]
- player.py    Inventory, Player, fome/vida/afogamento/lava/queda                           [PRONTO]
- render.py    raycaster numpy (céu, texturas, névoa, tochas, mobs como caixas)             [PRONTO, testado: 192x108 ~60ms]
- game.py      lógica: quebrar/colocar, combate, spawn, dia/noite, sono, save/load          [PRONTO]
- crafting.py  slots/cursor/crafting 2x2 e 3x3/fornalha (sem pygame)                         [PRONTO]
- ui.py        HUD + inventário/crafting/fornalha (pygame)                                  [PRONTO]
- main.py      loop pygame (mouse look, teclas)                                             [PRONTO]
- flatpak/     manifest yml, .desktop, metainfo, ícone, build.sh                            [PRONTO]
- tests/test_game.py  41 verificações headless: `python3 tests/test_game.py`                  [PRONTO, todas passam]

## As 25 mecânicas
1 terreno procedural  2 cavernas  3 minérios (carvão/ferro/ouro/diamante)  4 árvores
5 quebrar blocos (dureza + ferramenta certa)  6 colocar blocos  7 inventário + hotbar
8 crafting 2x2/3x3  9 ferramentas por tier com durabilidade  10 vida + regeneração
11 fome/saturação  12 ciclo dia/noite  13 animais (4)  14 drops + comer
15 zumbi (queima no sol)  16 Estourador explosivo (abre buracos)  17 fornalha + combustível
18 dano de queda  19 natação + afogamento  20 lava  21 areia/cascalho caem
22 tochas (luz)  23 cama (dormir/spawn)  24 morte + respawn  25 salvar/carregar

## Controles planejados
WASD mover, Espaço pular/nadar, Ctrl correr, mouse olhar, botão esq. quebrar/atacar,
botão dir. colocar/comer/usar bancada, fornalha e cama, 1-9 ou roda = hotbar,
E inventário, Esc pausa+salva, F5 salvar.

## Pendências conhecidas
- (resolvido) world.settle reescrito iterativo e testado.
- entities.py tem um comentário solto no fim de MOB_DEFS; pode apagar.
- Blocos caídos vão direto ao inventário (sem entidades de item).
- Tocha é um cubo brilhante (o raycaster só desenha cubos inteiros).
- Mundo finito 160x160 (não infinito).

## Decisão de UI
HUD/inventário desenhados com PIL num overlay lógico 480x270 (testável sem pygame);
main.py só abre janela, lê entrada e dá blit. pygame é a única dependência não testada aqui.

## Estado final (2026-12-12)
Tudo implementado. Testes: 41 OK; smoke test do main.py com pygame falso OK; sim. longa OK.
NÃO verificado aqui: janela real do pygame e build do .flatpak (sem pygame/flatpak-builder/rede). Rodar ./build.sh na máquina do usuário.
Correção feita: invulnerabilidade 0.5s após dano e 3s ao renascer (evitava ciclo de mortes).

## Atualização 1.1 (2026-12-12): desempenho + comida
- Novo: shaders.py (GLSL 3.30), glrender.py (moderngl), main.py reescrito (tela cheia nativa, vsync,
  AutoScale, fallback CPU). render.py (numpy) continua como fallback.
- Validação sem GPU: tests/shader_reference.py (porte Python do shader vs numpy: OK), projeção dos mobs
  (erro 1e-14), moderngl/pygame falsos nos smoke tests. NÃO verificado: compilar o GLSL numa GPU real.
  Se o shader falhar ao compilar, o jogo cai sozinho para o modo CPU e imprime o erro no terminal.
- Comida: blocos 22-30 (terra arada, trigo/batata em 3 estágios, arbusto, melancia), itens 113-119 e 140-144,
  comer segurando o botão direito (EAT_TIME 1.6 s), crescimento em World.grow. 64 testes passam.
- Pendente/ideias: testar em GPU real; medir FPS em 4K; chunks/mundo maior; sons.
