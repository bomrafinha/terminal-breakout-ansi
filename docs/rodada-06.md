# Relatório de Testes — Rodada 06 (Stress Test: 100 Campanhas / 500 Fases)

## Metodologia

Para estressar física, ângulos, colisões, power-ups, explosões TNT e balanceamento de todas as fases, executamos **100 campanhas completas (500 fases no total)** diretamente sobre as units reais de `src/` usando `Campaign100StressTest`.

Cada campanha iniciou de forma diferente:
- Semente aleatória exclusiva (`RandSeed := 10000 + Campaign * 7919`).
- Posição inicial distinta da raquete distribuída por toda a largura da arena (`0%` a `100%`).
- Ponto de lançamento distinto sobre a raquete (`15%` a `85%`, gerando ângulos variados).
- Comportamento de mira distinto (frequência e amplitude de variação de rebote).

---

## Primeira Execução (antes do refinamento da Fase 5)

- **Resultado:** `99 / 100` campanhas vencidas (`499 / 500` fases).
- **Saídas da arena (`OOB`):** `0` em 500 fases.
- **Loops horizontais (`HLoop`):** `0` em 500 fases.
- **Única falha encontrada:**
  ```text
  FAIL Campaign=14 Stage=5 Rem=2 Coords=(0,2) (10,2)
  ```

### Problema Real Encontrado e Corrigido

- **Escudos laterais de ouro na Fase 5 (`src/Domain/Levels/LevelFactory.pas`):** em `DOS FORTRESS`, os blocos blindados `3-HP` nos cantos `(0,2)` e `(10,2)` ficavam imediatamente acima de blocos de ouro indestrutíveis (`G`) em `(0,3)` e `(10,3)`. Isso tornava as extremidades extremamente difíceis de acertar por baixo e inflava o tempo médio da Fase 5 para **`158.0s`** (`maxStag=127.4s`).
- **O que foi feito:** ajustadas as linhas 1, 2 e 3 de `DOS FORTRESS`:
  - Linha 1: `'3.2.3X3.2.3'` → `'2.2.3X3.2.2'`
  - Linha 2: `'32X23332X23'` → `'22X23332X22'`
  - Linha 3: `'G.2.212.2.G'` → `'1.2.212.2.1'`
- **Por quê:** remove o bloqueio artificial nos cantos, mantendo a identidade de fortaleza dourada no interior (linhas 0, 5 e 7) e criando uma curva de progressão equilibrada até o final.

---

## Segunda Execução (após o refinamento)

- **Tempo total de simulação:** `1.80s`
- **Campanhas vencidas:** **`100 / 100`** (`500 / 500` fases)
- **Pontuação:** mín. `49.470` | média **`68.451`** | máx. `84.410`

| Fase | Nome | Pass | Fail | Mín.(s) | Média(s) | Máx.(s) | Máx. Estag.(s) | OOB | HLoop | Máx. Bolas |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `RAINBOW WALL` | `100` | `0` | `14.9` | **`73.7`** | `137.4` | `42.8` | `0` | `0` | `5` |
| 2 | `PYRAMID FORT` | `100` | `0` | `17.1` | **`79.5`** | `240.7` | `148.4` | `0` | `0` | `5` |
| 3 | `SPACE INVADER` | `100` | `0` | `16.8` | **`83.3`** | `151.1` | `55.3` | `0` | `0` | `5` |
| 4 | `DIAMOND CORE` | `100` | `0` | `24.8` | **`94.5`** | `280.7` | `202.3` | `0` | `0` | `5` |
| 5 | `DOS FORTRESS` | `100` | `0` | `27.5` | **`102.3`** | `199.9` | `60.6` | `0` | `0` | `5` |

### Distribuição de Power-ups Coletados (500 fases)

`E=301` | `S=120` | `M=217` | `W=203` | `L=208` | `F=175` | `+=96`

### Destaques

- Progressão de tempo médio suave e coerente: **`73.7s → 79.5s → 83.3s → 94.5s → 102.3s`**.
- Fase 5 caiu de **`158.0s` para `102.3s`** na média e de **`127.4s` para `60.6s`** na maior estagnação.
- **`0` saídas da arena (`OOB`)** e **`0` loops horizontais (`HLoop`)** em todas as **500 fases**.
- Limite de **`5` bolas simultâneas** respeitado em todas as fases.
- Compilação final `lazbuild BreakoutDOS.lpi`: **0 erros e 0 warnings**.

