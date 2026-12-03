# TankMath — Matemática em ação: Ângulos, Estratégia e Diversão

Jogo digital de artilharia 2D em Python ([Arcade](https://api.arcade.academy/) e Pillow) para
trabalhar **ângulos, trigonometria e vetores** no lançamento de projéteis. Projeto apresentado
no III Simpósio (2026-2), Universidade Anhembi Morumbi, orientado pela profa. Maricélia Soares da Costa Paulo.

O jogador define o **ângulo** e a **velocidade inicial** do disparo, observa a trajetória do
projétil e ajusta os parâmetros com base no resultado.

## Como jogar

1. Dê dois cliques em **`jogar.bat`**. Na primeira vez ele cria o ambiente e instala as
   dependências, o que leva cerca de um minuto e precisa de internet. Nas próximas, abre direto.
2. Escolha o modo no canto superior direito: **1 Fácil, 2 Normal, 3 Difícil** (contra a CPU)
   ou **4 · 1x1** (dois jogadores no mesmo teclado).
3. Ajuste ângulo e velocidade e dispare. Zere a vida do adversário antes que ele zere a sua.

Mover ou disparar encerra o turno. Mover ativa a blindagem (−35% de dano até a próxima vez).

### Controles contra a CPU

| Tecla | Ação |
|---|---|
| ↑ / ↓ | Ângulo do canhão |
| ← / → | Velocidade inicial |
| A / D | Mover o tanque |
| Espaço | Disparar |

### Controles no modo 1x1

Os jogadores alternam turnos. O Espaço dispara para quem está na vez, uma jogada por turno.
As teclas de um jogador não fazem nada durante o turno do outro.

| | Jogador 1 (esquerda) | Jogador 2 (direita) |
|---|---|---|
| Mover | A / D | ← / → |
| Ângulo | W / S | ↑ / ↓ |
| Velocidade | Q / E | , (vírgula) / . (ponto) |
| Disparar | Espaço | Espaço |

### Outras teclas

| Tecla | Ação |
|---|---|
| 1 / 2 / 3 / 4 | Novo duelo: Fácil / Normal / Difícil / 1x1 |
| T | Liga/desliga o guia de mira |
| V | Velocidade da animação (1×, 2×, 3×) |
| P | Pausar |
| M | Som |
| R | Reiniciar o duelo |
| H | Ajuda |
| F11 | Tela cheia |
| Esc | Sair |

Também dá para jogar com o mouse: clique nos botões e arraste os controles deslizantes.
O placar de vitórias fica no cabeçalho e é zerado ao fechar o jogo ou ao trocar entre CPU e 1x1.

## A matemática na tela

Modelo simplificado: movimento 2D, gravidade constante (g = 9,81 m/s²) e sem resistência do ar.

- **Vetores:** durante a mira, a velocidade inicial v₀ é desenhada no canhão e decomposta em
  vx = v₀·cos(θ) e vy = v₀·sen(θ).
- **Trajetória:** x(t) = x₀ + vx·t e y(t) = y₀ + vy₀·t − g·t²/2, com os valores em tempo real.
- **Alcance horizontal:** R = v₀²·sen(2θ)/g, mostrado no painel "Mira e impacto".
- **Altura do vértice** da parábola e **altura de queda**, que define o dano:
  26 + mín(22, 0,27 × queda).

## Requisitos

- Windows com **Python 3.10 a 3.13**. O Python 3.14 ainda não funciona, porque o `pymunk`
  exigido pelo Arcade 3.3.3 não tem pacote para ele.
- Placa de vídeo com OpenGL 3.3 ou superior (qualquer notebook recente serve).

## Instalação manual

```powershell
py -3.13 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
.venv\Scripts\python.exe tanklab.py
```

## Problemas comuns

- **"No module named arcade"**: você abriu o `tanklab.py` com um Python que não tem o arcade.
  Use o `jogar.bat`.
- **Erro "Microsoft Visual C++ 14.0 or greater is required"**: você está no Python 3.14.
  Use o 3.13.
- **Janela preta ou erro de OpenGL**: atualize o driver da placa de vídeo.
