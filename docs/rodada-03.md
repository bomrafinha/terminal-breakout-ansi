# Relatório de Testes — Rodada 03 (Verificação Final)

## Como os testes foram executados

Após recompilar com `lazbuild BreakoutDOS.lpi` (**0 erros e 0 warnings**), executamos **2 partidas de verificação** via PTY com asserções automatizadas sobre os frames capturados:

| Partida | Cenário Testado | Resultado | Detalhes |
| --- | --- | --- | --- |
| 1 | Rastreio automático (`A`/`D`) + Pausa/Retomada + validação da linha 20 | **OK** | Pontuação `230`, `34` blocos restantes, `pause=True`, `resume=True`, `exit_code=0`, `stderr` vazio |
| 2 | Perda de bola + Reinício com `R` | **OK** | Status exibiu `READY!` limpo após `R`, sem resquício de `BALL LOST!` |

## Verificações de Regressão e Acabamento

- **Linha 20 do painel lateral:** validada exatamente com **80 caracteres**:
  ```text
  ║                                                        ║╠════════════════════╣
  ```
- **Reinício (`R`):** `Score` volta para `0`, `Lives` para `3`, `Bricks` para `36` e o HUD exibe `READY!` corretamente.
- **Compilação:** `lazbuild BreakoutDOS.lpi` limpo (`1580 lines compiled, 0.5 sec`, 0 erros, 0 warnings).
- **Convenções do projeto:** mantida a arquitetura em camadas, 1 classe por unit, `begin ... end;` explícitos e comentários em português.

## Conclusão

Nenhum bug ou ajuste pendente foi encontrado na Rodada 03. O jogo está estável, visualmente alinhado em `80x24` e pronto para uso.

