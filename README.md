# VoxelCraft

Jogo de **sobrevivência em mundo de voxels procedural**, escrito em Python. Explore, colete recursos,
fabrique ferramentas, plante e cozinhe, e sobreviva às noites contra zumbis e estouradores.

O mundo é desenhado na GPU por um shader de raycasting (OpenGL 3.3) na resolução nativa do monitor,
com meta de 60 FPS e resolução dinâmica. Sem OpenGL, o jogo cai automaticamente para um renderizador
por CPU (numpy).

> Projeto independente, com texturas, modelos e design de mobs gerados proceduralmente a partir de código.
> Não tem relação com Mojang, Microsoft ou qualquer outro jogo ou marca.

<!-- Dica: adicione capturas de tela em docs/ e referencie aqui, ex.: ![Jogo](docs/screenshot.png) -->

## Recursos

- **Mundo procedural** de 160×64×160 blocos: colinas, montanhas, praias, lagos, cavernas, lava, árvores e minérios
  (carvão, ferro, ouro e diamante). Cada semente gera um mundo diferente.
- **Sobrevivência:** vida, fome e saturação, regeneração, dano de queda, afogamento, lava, morte e renascimento.
- **Ciclo de dia e noite** de 20 minutos, com sol, lua e estrelas. Cama para pular a noite e definir o ponto de renascimento.
- **Animais:** vaca, porco, galinha e ovelha.
- **Monstros:** zumbi (queima ao sol) e *estourador*, um monstro explosivo que abre buracos no terreno.
- **Crafting** 2×2 no inventário e 3×3 na bancada, **ferramentas** em 4 níveis (madeira, pedra, ferro, diamante) com durabilidade.
- **Fornalha** com combustível, para fundir minérios e cozinhar.
- **Comida e agricultura:** trigo, batata, pão, frutinhas, melancia, carnes, ovos e maçã dourada.
- Areia e cascalho que caem, tochas, salvamento e carregamento automáticos.

## Instalação

### Flatpak

Requer `flatpak` e `flatpak-builder` (no Debian/Ubuntu: `sudo apt install flatpak flatpak-builder`) e internet no build.

```bash
bash build.sh                                  # gera voxelcraft.flatpak
flatpak install --user voxelcraft.flatpak
flatpak run org.voxelcraft.VoxelCraft
```

Para desinstalar: `flatpak uninstall --user org.voxelcraft.VoxelCraft`
(acrescente `--delete-data` para apagar também o mundo salvo).

### Direto do código-fonte

Requer Python 3.10+ e uma placa de vídeo com OpenGL 3.3 (para o modo GPU).

```bash
pip install -r requirements.txt
bash run.sh                    # ou: python3 -m voxelcraft
```

Opções:

| Opção | Efeito |
|---|---|
| `--new` | começa um mundo novo, ignorando o save |
| `--seed N` | semente do mundo |
| `--windowed` | abre em janela (o padrão é tela cheia na resolução nativa) |
| `--scale 0.25–1.0` | fixa a resolução de renderização (o padrão é automática) |
| `--dist 24–120` | distância de visão em blocos (padrão 64) |
| `--cpu` | força o renderizador por CPU (lento) |
| `--res 0–3` | qualidade do modo CPU |

## Controles

| Tecla | Ação |
|---|---|
| `W A S D` / `Espaço` | mover / pular e nadar |
| `Ctrl` ou `Shift` | correr (gasta fome) |
| Botão esquerdo (segurar) | quebrar bloco / atacar |
| Botão direito | colocar bloco, plantar, abrir bancada e fornalha, usar cama |
| Botão direito (segurar) | comer (1,6 s) |
| `1`–`9` / roda do mouse | selecionar item da hotbar |
| `E` | inventário e crafting 2×2 |
| `Esc` | pausar e salvar (na pausa, `Q` sai do jogo) |
| `F3` | informações de depuração |
| `F4` | resolução: automática, 100%, 75%, 50% |
| `F5` | salvar |
| `F6` | distância de visão: 48, 64, 96 |
| `F11` | tela cheia / janela |
| `Enter` | renascer |

O inventário aceita clique esquerdo (pegar/soltar), direito (metade/um) e `Shift`+clique (mover rápido).

## Como progredir

1. Bata em árvores (troncos), faça tábuas, depois uma **bancada** (4 tábuas em quadrado) e uma picareta de madeira.
2. Minere pedra, faça ferramentas de pedra e uma **fornalha** (8 pedregulhos em anel).
3. Funda ferro na fornalha (use carvão ou madeira como combustível) e faça ferramentas de ferro.
4. Procure ouro e diamantes nas cavernas profundas, onde também há lava.
5. Faça **tochas** (carvão + graveto) e uma **cama** (3 lãs + 3 tábuas) antes da primeira noite.

Minérios exigem a ferramenta certa: ferro pede picareta de pedra, e ouro e diamante pedem picareta de ferro.

## Comida

- **Carnes:** vaca, porco, galinha e ovelha dão carne crua; cozinhe na fornalha. A ovelha também dá lã, e a galinha penas e ovos.
- **Plantio:** sementes (10% ao quebrar grama) e batatas (3% na grama, ou de zumbis) são plantadas com o botão direito em
  grama, terra ou terra arada. Crescem em 3 estágios (cerca de 45 s cada); colher deixa terra arada para replantar.
- **Pão:** 3 trigos em fileira. **Batata assada**, **carneiro assado** e **ovo frito** saem da fornalha.
- **No mundo:** arbustos de frutinhas nas florestas, melancias perto da água, maçãs nas folhas das árvores.
- **Maçã dourada:** 8 barras de ouro em anel com uma maçã no centro. Cura 8 de vida e pode ser comida sem fome.

## Desempenho

O renderizador principal (`glrender.py` e `shaders.py`) funciona assim:

- O mundo fica numa textura 3D na GPU. Um fragment shader faz o raycasting DDA de cada pixel, com texturas procedurais,
  luz do céu, luz de tochas, névoa, água e a face do bloco selecionado.
- Regiões vazias são puladas em blocos de 8×8×8, o que acelera muito o céu aberto.
- Os mobs são malhas de caixas desenhadas depois, com teste de profundidade contra o mundo.
- Alterações no mundo são enviadas à GPU de forma incremental (só os blocos que mudaram).
- A **resolução dinâmica** reduz a escala de renderização quando o FPS cai abaixo de ~57 e tenta voltar a 100% aos poucos.
  A interface é desenhada separadamente, em escala inteira, e continua nítida.

O renderizador de CPU (`render.py`, numpy) é o fallback e a referência para os testes.

## Estrutura do projeto

```
voxelcraft/
├── voxelcraft/
│   ├── main.py        janela, entrada, loop principal, escolha GPU/CPU
│   ├── game.py        regras: quebrar/colocar, combate, spawn, dia/noite, plantio, save/load
│   ├── world.py       blocos, mapa de altura, fornalhas, plantações, explosões, areia
│   ├── worldgen.py    geração procedural do terreno
│   ├── entities.py    física dos corpos e mobs com IA
│   ├── player.py      jogador, inventário, fome, vida
│   ├── crafting.py    inventário, crafting e fornalha (sem pygame)
│   ├── data.py        blocos, itens, receitas, texturas e ícones procedurais
│   ├── ui.py          HUD e telas, desenhados com PIL
│   ├── glrender.py    renderizador GPU (moderngl)
│   ├── shaders.py     shaders GLSL 3.30
│   └── render.py      renderizador por CPU (numpy)
├── tests/
├── flatpak/           manifest, .desktop, metainfo e ícone
├── build.sh           gera voxelcraft.flatpak
└── run.sh             roda direto do código-fonte
```

O salvamento fica em `~/.local/share/voxelcraft/save.npz`
(no Flatpak: `~/.var/app/org.voxelcraft.VoxelCraft/data/voxelcraft/`).

## Testes

```bash
python3 tests/test_game.py          # 64 verificações da lógica do jogo (sem pygame nem GPU)
python3 tests/shader_reference.py   # porte Python do shader comparado ao renderizador de CPU
```

O segundo teste valida o algoritmo do shader (DDA, salto de bricks, luz, névoa e profundidade),
mas não a sintaxe GLSL, que só é verificada ao rodar numa GPU real.

## Limitações

- O mundo é finito (160×160 blocos), não infinito.
- Os blocos quebrados vão direto ao inventário (não há itens caídos no chão).
- O renderizador desenha só cubos inteiros: tochas e plantas aparecem como blocos.
- Sem som, multijogador, Nether, chuva ou encantamentos.
- O shader foi validado por simulação em Python; ainda precisa de mais testes em GPUs e drivers variados.

## Contribuindo

Issues e pull requests são bem-vindos. Antes de enviar, rode os dois scripts de teste acima.

## Licença

MIT (declarada em `flatpak/org.voxelcraft.VoxelCraft.metainfo.xml`). Adicione um arquivo `LICENSE` com o seu nome
antes de publicar.
