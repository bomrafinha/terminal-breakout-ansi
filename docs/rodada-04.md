# Relatório de Testes — Rodada 04 (Física, Mecânicas e Todos os 5 Níveis)

## Como os testes foram executados

Para testar a física e a jogabilidade de ponta a ponta (do início da Fase 1 até o fim da Fase 5), criamos duas suítes temporárias que compilam diretamente contra as units reais de `src/`:

1. **`PhysicsPlaythroughTest`**: joga todas as 5 fases em sequência simulando 60 FPS, coletando power-ups, disparando lasers e medindo: conclusão da fase (`cleared`), tempo, maior estagnação sem quebrar bloco (`maxStag`), saídas da arena (`oob`), loops horizontais (`horizLoop`) e máximo de bolas simultâneas (`maxBalls`).
2. **`MechanicsUnitTest`**: 10 asserções unitárias diretas sobre `Expand`, `Shrink`, `Laser` + cooldown, `Slow-Mo`, `FireBall` (perfura bloco normal e rebate em ouro), explosão TNT 3×3, `MultiBall` (limite de 5), `ExtraLife` (limite `MAX_LIVES`), limites da raquete e laser contra bloco de ouro.

### Resultado inicial (antes das correções)

| Fase | Concluída | Blocos | Tempo | Maior Estagnação | OOB | Loop Horiz. |
| --- | --- | --- | --- | --- | --- | --- |
| 1 — RAINBOW WALL | `False` | `36 → 2` | `120.0s` | `44.3s` | `0` | `0` |
| 2 — PYRAMID FORT | `True` | `34 → 0` | `23.3s` | `7.6s` | `0` | `0` |
| 3 — SPACE INVADER | `True` | `40 → 0` | `38.7s` | `7.4s` | `0` | `0` |
| 4 — DIAMOND CORE | `False` | `39 → 4` | `120.0s` | `38.5s` | `0` | `0` |
| 5 — DOS FORTRESS | `False` | `57 → 1` | `120.0s` | `11.9s` | `0` | `0` |

As **10 asserções de mecânica** passaram (`PASS`).

---

## Bugs Reais Encontrados e Corrigidos na Rodada 04

### 1. Reação em cadeia TNT não se propagava (`PhysicsEngine.pas`)
- **Problema encontrado:** `DetonateNeighbors` aplicava `TakeDamage(2)` aos vizinhos, mas se um vizinho destruído também fosse `bkExplosive`, não detonava os vizinhos dele.
- **O que foi feito:** adicionada chamada recursiva a `DetonateNeighbors` quando `Other.Kind = bkExplosive` e `TakeDamage(2)` retorna `True`. Como `Other.Alive` já passa a ser `False`, não há risco de recursão infinita.
- **Por quê:** garante explosões em cadeia reais em clusters TNT (especialmente nas Fases 4 e 5).

### 2. Rebote no centro exato da raquete gerava trajetória vertical morta + falta de efeito (*spin*)
- **Problema encontrado:** ao acertar o centro exato da raquete (`HitNorm ≈ 0`), `AngleRad ≈ 0` deixava a bola subindo e descendo na mesma coluna, dificultando alcançar os últimos blocos.
- **O que foi feito:**
  - Adicionada propriedade `LastDir` em `TPaddle` (`src/Domain/Entities/Paddle.pas`).
  - Em `TPhysicsEngine.StepBall`, aplicada leve influência da direção de movimento da raquete (`APaddle.LastDir * 0.22`) e ângulo mínimo de `±0.18 rad` quando muito próximo de zero.
- **Por quê:** dá controle muito mais expressivo e divertido ao jogador (efeito clássico de *Breakout/Arkanoid*) e evita trajetórias verticais repetitivas.

### 3. Falta de separação espacial ao rebater em bloco (`PhysicsEngine.pas`)
- **Problema encontrado:** após inverter `Vel.X` ou `Vel.Y` na colisão com bloco (2HP, 3HP ou ouro), a bola ainda ficava sobreposta ao hitbox do bloco (`NextX`/`NextY`), podendo causar colisão dupla no frame seguinte.
- **O que foi feito:** ao rebater, a posição da bola agora é empurrada `0.02` para fora da face atingida (`BTop - 0.02`, `BBottom + 0.02`, `BLeft - 0.02`, `BRight + 0.02`).
- **Por quê:** garante rebotes limpos e previsíveis, especialmente em blocos blindados e de ouro.

### 4. Resposta de movimento da raquete com excesso de deslize por toque (`ConsoleAdapter.pas` + `GameTypes.pas`)
- **Problema encontrado:** `HoldDuration = 0.14s` com `PADDLE_SPEED = 46.0` fazia um único toque de tecla deslocar ~6.4 colunas em uma arena de 56 colunas (>11% da largura), prejudicando a mira fina.
- **O que foi feito:** ajustado `HoldDuration` para `0.085s` em `ConsoleAdapter.pas` e `PADDLE_SPEED` para `52.0` em `GameTypes.pas`.
- **Por quê:** melhora a responsividade inicial e reduz o *overshoot* em ajustes curtos.

### 5. "Chaminé" de bloco blindado preso entre blocos de ouro na Fase 5 (`LevelFactory.pas`)
- **Problema encontrado:** na linha 0 de `DOS FORTRESS` (`G333G3G333G`), havia um bloco `3-HP` preso entre dois blocos dourados indestrutíveis (`G3G`), dificultando absurdamente finalizar a fase (`maxStag=67.0s`).
- **O que foi feito:** remodelada a linha 0 para `333.GXG.333`, abrindo espaço lateral e mantendo um núcleo TNT protegido por ouro no topo.
- **Por quê:** elimina um gargalo frustrante de level design mantendo a dificuldade final interessante.

---

## Próximo passo

Executar a **Rodada 05** recompilando e validando **todas as 5 fases limpas (`ALL_STAGES_OK=True`)** e medindo a **fluidez real (FPS / bytes ANSI / resposta de movimento)** via PTY no `./BreakoutDOS`.

