---
name: build-validate
description: Compila o Breakout DOS Edition com lazbuild (ou fpc) e valida integridade básica do repositório sem executar o jogo interativo.
argument-hint: "[opcional: clean | fpc]"
user-invocable: true
disable-model-invocation: false
---

## Quando usar
Após alterações em arquivos `.pas`, `.lpr`, `.lpi` ou antes de concluir uma tarefa de implementação/refatoração.

## Objetivo
Garantir que o binário `BreakoutDOS` compila sem erros e que não há artefatos indevidos ou links quebrados.

## Pré-condições
- `lazbuild` ou `fpc` disponível no `PATH`.
- Trabalhar na raiz do repositório (caminhos relativos).

## Procedimento
1. Verificar se todas as units novas em `src/` estão registradas em `BreakoutDOS.lpi`.
2. Executar o build principal:
   - Padrão: `lazbuild BreakoutDOS.lpi`
   - Limpo (se solicitado): `lazbuild --build-all BreakoutDOS.lpi`
   - Fallback sem Lazarus:
     ```bash
     mkdir -p lib/x86_64-linux && fpc -Mobjfpc -Sh -FUlib/x86_64-linux \
       -Fusrc/Core -Fusrc/Infrastructure/Console -Fusrc/Domain/Entities \
       -Fusrc/Domain/Levels -Fusrc/Domain/Physics -Fusrc/Presentation/HUD \
       -Fusrc/Presentation/States BreakoutDOS.lpr
     ```
3. Conferir o código de saída e listar qualquer `Error`, `Fatal` ou `Warning` relevante.
4. Verificar `git status -s` para confirmar que `lib/`, `BreakoutDOS`, `BreakoutDOS.lps` e `breakout_hiscore.dat` não estão sendo rastreados como novos arquivos para commit.

## Regras de segurança
- **Não** executar `./BreakoutDOS` automaticamente em sessões não interativas (depende de TTY real).
- **Não** alterar, apagar ou sobrescrever `breakout_hiscore.dat`.
- **Não** inventar comandos de teste unitário (o projeto não possui suíte automatizada).

## Resultado esperado
Resumo curto contendo: comando executado, status (`OK` / `FALHA`), warnings relevantes e situação do `git status`.
