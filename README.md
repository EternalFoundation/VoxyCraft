# VoxelCraft

Jogo de sobrevivência em voxels, escrito em Python (numpy + pygame + OpenGL). Mundo 160×64×160 gerado
proceduralmente. Jogo original, sem relação com outros jogos ou marcas.

## Como jogar
Sem Flatpak: `pip install -r requirements.txt` e depois `./run.sh`.
Opções: `--new`, `--seed N`, `--windowed` (padrão é tela cheia na resolução nativa), `--scale 0.5-1.0` (fixa a resolução de render), `--dist 24-120`, `--cpu` (força o modo sem GPU).
Com Flatpak: `./build.sh` gera `voxelcraft.flatpak`; instale com `flatpak install --user voxelcraft.flatpak`.

## Controles
| Tecla | Ação |
|---|---|
| WASD / Espaço | mover / pular e nadar |
| Ctrl ou Shift | correr (gasta fome) |
| Botão esquerdo (segurar) | quebrar bloco / atacar |
| Botão direito | colocar bloco, plantar, abrir bancada/fornalha, usar cama · **segurar** para comer (1,6 s) |
| 1-9 / roda | hotbar |
| E | inventário (2×2) |
| Esc | pausa + salva · Q na pausa: sair |
| F3 / F4 / F5 / F6 / F11 | debug / resolução (auto, 100, 75, 50%) / salvar / distância de visão / tela cheia |
| Enter | renascer |

## As 25 mecânicas
1 terreno procedural · 2 cavernas · 3 minérios (carvão, ferro, ouro, diamante) · 4 árvores ·
5 quebrar blocos (dureza e ferramenta certa) · 6 colocar blocos · 7 inventário e hotbar ·
8 crafting 2×2 e 3×3 (bancada) · 9 ferramentas em 4 tiers com durabilidade · 10 vida e regeneração ·
11 fome e saturação · 12 ciclo dia/noite · 13 animais (vaca, porco, galinha, ovelha) ·
14 drops e comida · 15 zumbi (queima ao sol) · 16 Estourador (monstro explosivo, abre buracos) ·
17 fornalha com combustível · 18 dano de queda · 19 natação e afogamento · 20 lava ·
21 areia e cascalho caem · 22 tochas · 23 cama (dormir e spawn) · 24 morte e respawn · 25 salvar/carregar.

Progressão: madeira → tábuas → bancada → picareta de madeira → pedra → ferro (fundir na fornalha) → diamante.
Salvamento em `~/.local/share/voxelcraft/save.npz` (no Flatpak: `~/.var/app/org.voxelcraft.VoxelCraft/data/`).

## Comida e agricultura
- **Carnes:** vaca, porco, galinha e ovelha dão carne crua (e lã, penas, ovos); cozinhe na fornalha.
- **Plantio:** sementes (10% ao quebrar grama) e batatas (3% na grama, ou de zumbis) são plantadas com o botão direito em grama, terra ou terra arada. Crescem em 3 estágios (~45 s cada) até ficarem maduras; colher deixa terra arada para replantar.
- **Trigo → pão** (3 trigos em fileira). **Batata assada** na fornalha.
- **Achados no mundo:** arbustos de frutinhas nas florestas, melancias perto da água, maçãs nas folhas.
- **Maçã dourada** (8 barras de ouro + maçã): cura 8 de vida e pode ser comida mesmo sem fome.
- Outros: carneiro assado, ovo frito.

## Desempenho (60 FPS)
O mundo é desenhado na GPU por um shader de raycasting (OpenGL 3.3), na resolução nativa do monitor, com
vsync e salto de regiões vazias. Se a placa de vídeo não aguentar 60 FPS, a **resolução dinâmica** reduz a
resolução de render sozinha (a interface continua nítida) e volta a 100% quando possível. Sem OpenGL, o jogo
cai automaticamente para o modo CPU (bem mais lento). O custo de CPU medido fica em ~3 ms por quadro.
