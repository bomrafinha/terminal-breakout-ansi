# Relatório de Testes — Rodada 01

## Como os testes foram executados

Executamos **3 partidas reais** contra `./BreakoutDOS` via **pseudo-terminal (PTY)** em Python (`80x24`), interpretando o fluxo ANSI completo e reconstruindo a tela em memória para ler posições de bola, raquete, blocos e HUD:

| Partida | Estratégia do Bot | Duração | Pontuação Máx. | Blocos Rest. (de 36) | Vidas Finais | Exit Code |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Rastreio automático (`A`/`D`) + teste de Pausa e Som | 10s | `2050` | `25` (Combo x6) | `3` | `0` |
| 2 | Rastreio automático (setas `←`/`→`) | 8s | `1030` | `30` (Combo x5) | `3` | `0` |
| 3 | Sem movimento (teste de perda de vidas e Game Over) | ~6s | `185` | `34` | `0` (`GAME OVER`) | `0` |

**Validações positivas na Rodada 01:**
- Entrada e saída do *alternate screen buffer* (`?1049h` / `?1049l`) corretas.
- `stderr` vazio em todas as partidas.
- Alternância de som (`S`) na tela inicial funcionando (`SOUND: ON` ↔ `SOUND: OFF`).
- Emissão de `bell` (`\x07`) confirmada na perda de vidas (3 bells na Partida 3).
- Pausa (`P`), retomada (`P`), perda de vidas, persistência de `HIGH SCORE` (`2050`) e tela `GAME OVER` funcionando corretamente.

---

## Melhorias e Correções Identificadas

### 1. Separador horizontal do painel lateral desalinhado e curto
- **Problema encontrado:** na linha 20 da barra lateral (`STATUS`), o separador `─────────────────` começava em `SX` e deixava 2 espaços em branco à direita, sem se conectar às bordas duplas verticais.
- **O que foi feito:** em `src/Presentation/HUD/GameHUD.pas`, substituído por `'╠═══════════════════╣'` desenhado a partir de `SX - 1`, conectando exatamente nas duas bordas duplas da caixa.
- **Por quê:** deixa o acabamento visual fiel aos jogos/menus clássicos em modo texto DOS.

### 2. Formatação de `SCORE` e `HIGH SCORE` desalinhada no HUD
- **Problema encontrado:** `%10d` alinhava os números à direita com muitos espaços vazios à esquerda, gerando um visual menos equilibrado em relação aos rótulos.
- **O que foi feito:** em `src/Presentation/HUD/GameHUD.pas`, centralizados os títulos e valores com preenchimento de zeros estilo arcade (`Format('%.7d', [Score])`, ex.: `0002050`).
- **Por quê:** melhora a leitura rápida da pontuação e reforça a estética retrô arcade.

### 3. Linha vazia no rodapé da legenda da tela inicial + falta da dica `Q: QUIT`
- **Problema encontrado:** a caixa `POWER-UPS` em `TitleState.pas` tinha uma linha inteira em branco (linha 17), e a barra inferior não indicava a tecla de sair (`Q`).
- **O que foi feito:** em `src/Presentation/States/TitleState.pas`, preenchida a linha 17 com a legenda visual dos **tipos de blocos** (`1HP`, `2HP`, `3HP`, `Indestr.`) e atualizado o rodapé para incluir `Q: QUIT` e `HI-SCORE: %.7d`.
- **Por quê:** aproveita melhor o espaço útil e ensina ao jogador a diferença visual entre blocos antes de começar.

### 4. Feedback visual de explosão TNT (`BOOM!`) na borda da arena
- **Problema encontrado:** `FWorld.ScreenShake` era decrementado em `PlayingState.Update`, mas não gerava retorno visual extra ao explodir um bloco TNT.
- **O que foi feito:** em `src/Presentation/HUD/GameHUD.pas`, `OnGameEvent` agora dispara flash dourado na moldura da arena (`FBorderFlashColor := dcYellow`) sempre que recebe o evento `'BOOM!'`.
- **Por quê:** torna as explosões em cadeia imediatamente perceptíveis sem desalinha­mento da moldura.

### 5. Estado residual de direção ao entrar em `TPlayingState`
- **Problema encontrado:** `FMoveLeft` e `FMoveRight` não eram zerados ao entrar no estado de jogo ativo (`OnEnter`).
- **O que foi feito:** sobrescrito `TPlayingState.OnEnter` em `src/Presentation/States/PlayingState.pas` para zerar ambos os flags.
- **Por quê:** evita que uma tecla pressionada antes de pausar/reiniciar continue movendo a raquete indevidamente no retorno.

---

## Próximo passo

Recompilar com `lazbuild BreakoutDOS.lpi` e iniciar a **Rodada 02** com testes adicionais (incluindo varredura de limites esquerdo/direito da raquete, reinício com `R`, retomada pós-`GAME OVER` e inspeção visual da linha `╠═══╣` corrigida).

