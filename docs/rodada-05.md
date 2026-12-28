# Relatório de Testes — Rodada 05 (Campanha Completa 1→5, Fluidez e Resposta)

## Como os testes foram executados

Após recompilar com `lazbuild BreakoutDOS.lpi` (**0 erros e 0 warnings**), executamos duas validações completas:

1. **Campanha completa (`PhysicsPlaythroughTest`):** todas as 5 fases jogadas do início ao fim usando diretamente as units reais de `src/`.
2. **Benchmark de responsividade e fluidez ao vivo (PTY):** medição real do deslocamento da raquete por toque único (`D` e seta `←`) e taxa de saída ANSI durante gameplay ativo a ~60 FPS.

---

## Resultado da Campanha Completa (Fases 1 a 5)

| Fase | Nome | Concluída | Blocos | Tempo | Maior Estagnação | Saída da Arena (OOB) | Loop Horiz. | Máx. Bolas |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `RAINBOW WALL` | **`True`** | `36 → 0` | `89.6s` | `12.0s` | `0` | `0` | `1` |
| 2 | `PYRAMID FORT` | **`True`** | `34 → 0` | `55.5s` | `8.1s` | `0` | `0` | `1` |
| 3 | `SPACE INVADER` | **`True`** | `40 → 0` | `74.1s` | `11.5s` | `0` | `0` | `3` |
| 4 | `DIAMOND CORE` | **`True`** | `39 → 0` | `87.4s` | `15.1s` | `0` | `0` | `1` |
| 5 | `DOS FORTRESS` | **`True`** | `57 → 0` | `85.0s` | `15.0s` | `0` | `0` | `3` |

- **Pontuação final acumulada:** `63.130`
- **Status geral:** `ALL_STAGES_OK=True`
- **Comparativo na Fase 5:** a maior estagnação caiu de `67.0s` (Rodada 04) para **`15.0s`** após a correção da "chaminé" de ouro e da separação espacial nas colisões.

---

## Resultado de Responsividade e Fluidez (PTY ao Vivo)

| Métrica | Valor Medido | Avaliação |
| --- | --- | --- |
| Centro inicial da raquete | `30.0` | Centralizado na arena |
| Toque único em `D` | `35.0` (`+5.0` colunas) | Resposta rápida e previsível |
| Toque único em `←` (seta) | `30.0` (`-5.0` colunas) | **Simetria exata** entre `A/D` e setas |
| Banda ANSI em jogo ativo | **`1992 bytes/s`** (~`33.2 bytes/frame` @ 60 FPS) | Extremamente leve graças ao double-buffer diff |

---

## Veredito Final

Com **todas as 5 fases concluídas do início ao fim**, **0 colisões fora da arena**, **0 loops horizontais**, **todas as 10 asserções de mecânica aprovadas** (power-ups, TNT 3×3, Fireball, ouro, limites e lasers), **simetria exata de resposta no teclado** e **baixo volume ANSI por frame**, o jogo está validado de ponta a ponta.

### O que ainda vale testar manualmente (subjetivo/hardware)
- Contraste das 16 cores ANSI no seu emulador de terminal preferido.
- Volume/presença do sinal sonoro (`bell` / `\x07`), caso o terminal esteja com o bell desabilitado.

