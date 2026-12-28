# Relatório de Testes — Rodada 02

## Como os testes foram executados

Após aplicar as correções da Rodada 01 e recompilar (`lazbuild BreakoutDOS.lpi` — 0 erros, 0 warnings), executamos **2 partidas reais** via PTY focando em validar as correções visuais e testar novos cenários (varredura de bordas da raquete e reinício `R` durante a partida):

| Partida | Estratégia do Bot | Duração | Pontuação Máx. | Verificações | Exit Code |
| --- | --- | --- | --- | --- | --- |
| 1 | Rastreio automático (`A`/`D`) + Título + Pausa | 10s | `300+` | Partículas, TNT `[**]`, rastro `.`, dano `▒▒▒▒` | `0` |
| 2 | Varredura lateral (setas `←`/`→`) + Reinício (`R`) | 6s | `50` | Limite direito atingido, `restart_verified = True` | `0` |

**Validações positivas confirmadas:**
- `SCORE` (`0000300`) e `HIGH SCORE` (`0002050`) agora estão centralizados e com zeros à esquerda no padrão arcade.
- Legenda dos tipos de blocos na tela inicial (`1HP`, `2HP`, `3HP`, `Indestr.`) exibida corretamente sem linha vazia.
- `R` (Restart) zera corretamente `Score` (`0`), `Lives` (`3`) e `Bricks` (`36`).
- `stderr` vazio e alternância de *alternate screen* limpa.

---

## Bugs Reais Encontrados e Corrigidos na Rodada 02

### 1. Separador horizontal do painel lateral com 1 caractere a menos (`╠═══════════════════╣║`)
- **Problema encontrado:** na inspeção real do frame da linha 20, o separador tinha **19** caracteres `═` em vez de **20**, fazendo o caractere `╣` cair na coluna 79 e deixando a borda `║` antiga na coluna 80 (`╠═══════════════════╣║`).
- **O que foi feito:** em `src/Presentation/HUD/GameHUD.pas`, ajustado o separador para exatamente **20** caracteres `═` (`'╠════════════════════╣'`), ocupando das colunas `59` a `80` (`SX - 1` até `SCREEN_WIDTH`).
- **Por quê:** fecha perfeitamente a moldura dupla do painel `STATUS` sem caractere duplicado na borda direita.

### 2. Mensagem de status antiga (`BALL LOST!`) persistia após reiniciar com `R`
- **Problema encontrado:** na Partida 2, o jogador perdeu uma bola e pressionou `R` para reiniciar; embora pontuação (`0`), vidas (`3`) e blocos (`36`) tenham sido reiniciados, o HUD continuou exibindo `'BALL LOST!'`.
- **O que foi feito:** criado o método `ResetStatus` em `src/Presentation/HUD/GameHUD.pas` (limpando mensagem, cor, timer de status e flash da borda para `'READY!'`) e chamado dentro de `TGameWorld.ResetGame` (`src/Core/GameWorld.pas`).
- **Por quê:** garante que cada nova partida comece com o HUD limpo e coerente com o estado inicial do jogo.

---

## Próximo passo

Recompilar com `lazbuild BreakoutDOS.lpi` e executar a **Rodada 03** para confirmar visualmente o separador `╠════════════════════╣`, o status `'READY!'` após `R` e estabilidade geral da partida.

