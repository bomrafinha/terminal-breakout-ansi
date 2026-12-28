# Padrão Universal de Arquivos de Apoio para IA (VS Code & Antigravity)

> **Modo de uso:** Ao receber a instrução *"aplique o que existe nesse arquivo"* (ou equivalente), trate este documento como um **protocolo executável**. Analise o projeto real, identifique o ambiente em uso, pergunte os dados ausentes ao usuário, crie apenas os arquivos necessários nos locais corretos e registre o relatório em `documentation/`.
>
> Nenhum dado específico, credencial, host, schema ou regra de negócio deve ser inventado. Este padrão é agnóstico de linguagem, framework e banco de dados.

---

## 0. Protocolo de Execução Automática (Siga nesta Ordem)

### 0.1. Identificar o Ambiente de Execução
- **Detectar o ambiente ativo** antes de criar qualquer arquivo:
  - **VS Code / GitHub Copilot** → priorizar `.github/` (`copilot-instructions.md`, `instructions/`, `agents/`, `skills/`, `prompts/`, `mcp/`, `hooks/`) e `.vscode/` (`mcp.json`, `settings.json`)
  - **Google Antigravity** → priorizar `AGENTS.md`, `GEMINI.md` e `.agents/` (`rules/`, `skills.json`, `skills/`, `workflows/`, `mcp_config.json`, `hooks.json`, `scripts/`)
  - **Atenção a falso positivo:** ignorar `.github/modernize/.runtime/` (ou caches/runtimes gerados por extensões) ao detectar se o projeto usa Copilot
  - **Ambos detectados (ou dúvida)** → perguntar ao usuário se deseja aplicar apenas no ambiente ativo ou com **paridade completa** (VS Code + Antigravity)
- **Se já existirem arquivos de apoio:** nunca sobrescrever silenciosamente; atuar em **modo auditoria/lacunas** (listar o que já existe, o que falta e propor mesclar, complementar ou preservar)

### 0.2. Analisar o Projeto (Somente Leitura)
- Mapear estrutura de pastas, módulos/apps e presença de `*.code-workspace`
- Identificar linguagem(ns), framework(s), gerenciador de pacotes e versões reais
- Identificar comandos reais de build, lint, teste e start/stop (nunca inventar comandos)
- Inspecionar `documentation/` (fontes oficiais vs. rascunhos/histórico/legado)
- Identificar se há banco de dados **de fato** (não presumir pelo framework), integrações externas/APIs, mocks ou scripts utilitários
- Identificar **arquivos de estado/dados locais** (ex.: JSON de sincronização, `.dat`/high-scores, SQLite local, `.env`/flavors) que não devem ser corrompidos, sobrescritos ou versionados
- Identificar pasta de documentação existente (`documentation/`, `docs/`, etc.) para reutilizá-la sem duplicar diretórios
- Verificar codificação dos arquivos existentes (ex.: UTF-8 vs. ISO-8859-1) e idioma predominante
- Verificar presença de repositório Git e regras de `.gitignore`
- Identificar arquivos sensíveis, dados pessoais (PII) ou operações de alto risco (escrita em banco, rede, produção, saques, firewall, etc.)
- Identificar arquivos de apoio já existentes (`.github/`, `.agents/`, `AGENTS.md`, `GEMINI.md`, `.vscode/`)

### 0.3. Perguntar ao Usuário Antes de Gerar
Fazer **uma única rodada objetiva de perguntas** cobrindo apenas o que não pôde ser confirmado com segurança na análise:
- **Ambiente alvo:** apenas o ambiente detectado ou paridade VS Code + Antigravity?
- **Arquivos existentes (se houver):** mesclar, atualizar ou preservar os atuais?
- **Escopo do projeto:** apenas documentação/análise, implementação, manutenção legada ou ambos?
- **Banco de dados (se detectado):** fonte dos dados de conexão + ferramenta de conexão + modo permitido (somente leitura por padrão)?
- **Git:** leitura liberada com mutação mediante confirmação, totalmente proibido, ou livre?
- **Build/testes/execução:** quais comandos reais estão autorizados para a IA executar (e quais exigem aprovação)?
- **Idioma e codificação:** idioma padrão e extensões com encoding legado a preservar?
- **Limites/riscos críticos:** operações, pastas, endpoints ou arquivos que a IA **nunca** pode tocar/alterar?
- **Fontes de verdade:** quais pastas são oficiais ativas, quais são histórico/legado e se há arquivo exclusivo de respostas do usuário?
- **MCP (se aplicável):** existe servidor MCP real e homologado ou apenas política de limites?
- **Após concluir:** manter este arquivo na raiz do projeto ou orientar remoção/movimentação para fora do repositório?

> **Regra:** não avance para a criação de arquivos definitivos enquanto houver dúvida crítica em aberto. Não presuma credenciais, permissões ou decisões de negócio.

### 0.4. Criar Somente o Que o Projeto Exige (Anti-Engessamento)
- **Cerimônia escalável conforme o tamanho e risco do projeto** (nunca inflar projeto simples com burocracia desnecessária):
  - **Nível 1 — Mínimo** (scripts, utilitários, protótipos, apps pequenos): `AGENTS.md` (ou `.github/copilot-instructions.md`) enxuto + relatório em `documentation/`
  - **Nível 2 — Intermediário** (web/desktop/mobile/API em evolução): Nível 1 + `instructions`/`rules` escopadas com `applyTo` + 1–3 skills realmente úteis + prompts/workflows só para rotinas repetitivas
  - **Nível 3 — Completo** (projetos críticos, legados, multi-módulo, financeiros ou com risco operacional): Nível 2 + agentes especializados + hooks `PreToolUse`/`PostToolUse` (com testes) + política MCP + rastreabilidade/gates
- **Aplicar seletivamente conforme a evidência do projeto:**
  - Projeto só documental → instruções, isolamento de contexto, agente analista, prompt de atualização/dúvidas (sem skills de build/teste ou MCP)
  - Projeto com código sem banco → omitir skills/regras/MCP de banco
  - Projeto com banco → regra/skill somente leitura + referência externa aos dados de conexão + ferramenta de conexão
  - Projeto com risco operacional → hook `PreToolUse` (script multi-IDE + testes do hook)
  - Projeto com build/lint/teste automatizado → hook `PostToolUse` incremental (no arquivo editado) ou script de verificação
  - MCP → criar `.vscode/mcp.json` / `.agents/mcp_config.json` **somente** se houver servidor real e homologado; caso contrário, apenas política `.github/mcp/<escopo>.md` (se fizer sentido)
- **Respeitar estritamente:**
  - **Minimalismo:** incluir apenas o que o agente não consegue inferir lendo o código
  - Zero valores reais de credenciais, tokens, senhas, hosts sensíveis ou PII
  - Zero caminhos absolutos de máquina/usuário
  - Encoding correto por tipo de arquivo
  - Não alterar arquivos-fonte ou documentação oficial existente fora do escopo (exceto o relatório em `documentation/`)

### 0.5. Gerar Relatório Obrigatório na Pasta de Documentação
- Reutilizar a pasta de documentação já existente no projeto (`documentation/`, `docs/`, etc.); criar `documentation/` **somente** se não existir nenhuma
- Criar (ou atualizar) `<pasta-docs>/ARQUIVOS_DE_APOIO_IA.md` contendo de forma concisa:
  - **Ambiente detectado e modo aplicado** (VS Code, Antigravity ou ambos)
  - **Tabela/lista do que foi criado ou atualizado:** `onde` (caminho relativo) | `o que` (tipo/nome) | `para que` (objetivo) | `por que` (evidência do projeto que justificou)
  - **O que foi intencionalmente omitido** (e por quê não se aplica ao projeto)
  - **Pendências ou decisões em aberto** (se houver)
  - **Comandos de validação executados** (ex.: testes dos hooks, checagem de JSON/links) e resultados
- Ao final, informar ao usuário o resumo curto e perguntar se deseja manter ou remover este arquivo-guia da pasta do projeto.

### 0.6. Etapa Final Obrigatória — Executar `PADRAO_DOCUMENTACAO.md` (Somente Após Concluir Todo o Restante)
> **REGRA DE ORDEM ESTRITA:** execute esta etapa **somente e exclusivamente depois** que **todas** as etapas anteriores deste arquivo (0.1 a 0.5, criação/validação dos arquivos de apoio e geração do relatório `ARQUIVOS_DE_APOIO_IA.md`) estiverem **100% finalizadas**. **Nunca** misture ou antecipe esta etapa durante a execução das anteriores.

1. Ler integralmente o arquivo de padrão de documentação:
   - **Windows:** `E:\Projetos\PADRAO_DOCUMENTACAO.md`
   - **Linux / mesmo diretório pai (`Projetos/`):** `../PADRAO_DOCUMENTACAO.md` (caso este projeto esteja dentro de `Projetos/`, ou solicitar o caminho ao usuário se não for encontrado).
2. Seguir **todas** as regras e o checklist de `PADRAO_DOCUMENTACAO.md` para criar/atualizar a documentação completa do projeto (`README.md`, `README.pt-BR.md`, `README.es.md`, estrutura `documentation/` com `.gitkeep`, badges `style=plastic` respeitando visibilidade pública/privada, prints/vídeos quando viável e `documentation/PENDENCIAS_DOCUMENTACAO.md` no `.gitignore` se houver pendências externas).
3. Somente após concluir ambas as etapas (primeiro `PADRAO_PROJETO_IA.md`, depois `PADRAO_DOCUMENTACAO.md`), apresentar o resumo final unificado ao usuário.

---

## 1. Estrutura de Diretórios (Paridade VS Code + Antigravity)

- **Raiz do projeto**
  - `AGENTS.md` (fonte principal universal para Antigravity e agentes compatíveis)
  - `GEMINI.md` (ponte curta apontando para `AGENTS.md` + resumo executivo)
  - `<projeto>.code-workspace` (configuração multi-raiz ou raiz única com caminhos relativos)
  - `documentation/` (fontes oficiais ativas separadas de legados/acervos)
- **VS Code / GitHub Copilot (`.github/`)**
  - `.github/copilot-instructions.md` (instruções globais do repositório em paridade com `AGENTS.md`)
  - `.github/instructions/<dominio>.instructions.md` (instruções escopadas por assunto ou `applyTo`)
  - `.github/agents/<papel>.agent.md` (agentes especializados / personas)
  - `.github/skills/<nome-skill>/SKILL.md` (habilidades reutilizáveis com frontmatter)
  - `.github/skills/<nome-skill>/references/<guia>.md` (roteiros/referências auxiliares da skill)
  - `.github/prompts/<acao>.prompt.md` (fluxos acionáveis sob demanda com `${input}`)
  - `.github/mcp/<escopo>.md` (política e limites de uso de MCP no projeto)
  - `.github/hooks/<nome>.json` (declaração de hooks do VS Code)
  - `.github/hooks/scripts/<hook>.<ext>` (scripts executáveis de validação/bloqueio)
  - `.github/hooks/tests/<test_hook>.<ext>` (testes automatizados dos hooks)
  - `.vscode/mcp.json` (configuração real de servidores MCP — somente quando homologado)
  - `.vscode/settings.json` (configurações do workspace, quando necessário)
- **Antigravity (`.agents/`)**
  - `.agents/rules/<dominio>.md` (espelho das instruções de `.github/instructions/`)
  - `.agents/workflows/<acao>.md` (macros/fluxos acionáveis sob demanda — equivalente a `.github/prompts/`)
  - `.agents/skills.json` (apontamento único para `.github/skills` para evitar duplicação)
  - `.agents/skills/<nome-skill>/SKILL.md` (skills exclusivas do Antigravity, se não compartilhar)
  - `.agents/mcp_config.json` (servidores MCP — somente quando homologado e sem segredos)
  - `.agents/hooks.json` (declaração de hooks do Antigravity)
  - `.agents/scripts/<acao>.sh` (scripts de verificação/build/teste acionados por hooks ou skills)
- **Regra de não duplicação**
  - Fonte única de verdade para skills (via `.agents/skills.json` -> `.github/skills`)
  - Fonte única de lógica para scripts de hook (script único aceitando payloads de ambos os ambientes)
  - Paridade semântica entre `AGENTS.md` ↔ `.github/copilot-instructions.md` e `.agents/rules/` ↔ `.github/instructions/`
  - Ignorar pastas de runtime geradas automaticamente por extensões (ex.: `.github/modernize/.runtime/`)

---

## 2. Arquivo Raiz de Instruções (`AGENTS.md` e `.github/copilot-instructions.md`)

- Definição do termo **"arquivos de apoio"** (governança, agentes, skills, instruções, regras, prompts, workflows, MCP, hooks e scripts)
- **Princípio minimalista (`AGENTS.md` / `copilot-instructions.md`):** registrar apenas o que o agente **não** consegue inferir lendo o repositório (regras ocultas, comandos não óbvios, pastas geradas a evitar, limites críticos) — evitando excesso de texto que infla tokens e piora a execução
- Visão geral + propósito + módulos/aplicações do workspace
- Topologia de execução (processos, containers, portas via variável de ambiente, ambientes)
- Fontes oficiais de verdade + ordem de precedência documental
- Isolamento de contexto (o que novos chats nunca devem ler ou carregar)
- Arquivos de uso exclusivo do usuário (somente leitura para a IA)
- Arquivo único de dúvidas/decisões pendentes (esvaziado quando não houver pendências)
- Stack principal e fronteiras de tecnologias/dependências permitidas
- Invariantes técnicos, arquiteturais e de domínio (precisão numérica, concorrência, memória, identidade, contratos)
- Dados de conexão + ferramenta de conexão (sempre por referência ao arquivo/variável local, nunca valores reais)
- Política de banco de dados (modo somente leitura por padrão + regras de escrita/migração)
- Política de Git (leitura liberada vs. mutação mediante aprovação ou bloqueio total)
- Idioma padrão e política de codificação por tipo de arquivo
- Caminhos relativos obrigatórios em links e documentações
- Política de build/compilação/testes (comandos reais existentes; nunca inventar comandos)
- Mapa de papéis/agentes disponíveis + mapa de skills disponíveis
- Critérios de saída e checklist de validação antes de concluir tarefas

---

## 3. Arquivo Ponte (`GEMINI.md`)

- Referência direta a `./AGENTS.md` como fonte completa
- Lista curta (5–8 bullets) dos temas críticos cobertos (arquitetura, banco, build, testes, segurança)
- Sem duplicação de regras detalhadas

---

## 4. Instruções e Regras Escopadas (`.github/instructions/` e `.agents/rules/`)

- **Frontmatter padrão**
  - `name` (opcional, quando nome legível ajudar)
  - `description` (gatilho claro de quando aplicar)
  - `applyTo` (lista de globs de arquivos, ex.: `**/*.ext`, para ativação automática)
- **Separação recomendada por domínio**
  - Isolamento de contexto e fontes de verdade
  - Padrões da linguagem/framework/arquitetura
  - Persistência e banco de dados
  - Segurança operacional e limites de ambiente/rede
  - Política de integrações MCP
  - Testes, evidências e critérios de aceite
  - Documentação e rastreabilidade
  - Código legado ou referência de baixa confiança (somente leitura)
- **Conteúdo enxuto por arquivo**
  - Obrigatório fazer (regras objetivas e verificáveis)
  - Proibido fazer (fronteiras rígidas)
  - Invariantes técnicos específicos daquela camada
  - Critérios de validação/teste daquela camada

---

## 5. Agentes / Personas (`.github/agents/*.agent.md`)

- **Frontmatter padrão**
  - `name` (identificador em `kebab-case`)
  - `description` (quando usar + escopo + restrição principal)
  - `tools` (princípio do menor privilégio: apenas ferramentas necessárias)
  - `agents` (subagentes permitidos, apenas em agente coordenador)
  - `argument-hint` (o que o usuário deve informar ao invocar)
- **Estrutura interna padrão**
  - Papel em 1 frase (o que entrega e o que não entrega)
  - Antes de agir / pré-condições (ler fontes, checar estado, confirmar escopo)
  - Limites obrigatórios (o que nunca decidir, alterar ou executar sem aprovação humana)
  - Procedimento numerado passo a passo
  - Regras de segurança / privacidade / codificação
  - Formato fixo de saída (objetivo, escopo/IDs, fatos vs. hipóteses, alterações/arquivos, comandos executados, riscos, bloqueios/dúvidas, aprovações pendentes)
- **Tipos de agentes recorrentes e recomendados**
  - Coordenador / orquestrador (decompõe, define dependências, não edita em paralelo o mesmo arquivo)
  - Analista de requisitos / investigação (somente leitura, separa fato de hipótese, mantém dúvidas pendentes)
  - Implementador (fatias verticais pequenas, preserva estilo e contratos, testa antes de ampliar)
  - Auditor de risco / segurança / domínio (valida limites, falhas, credenciais, identidade, efeitos colaterais)
  - Auditor de release / gate (somente leitura; veredito `APROVADO`, `REPROVADO` ou `BLOQUEADO`)

---

## 6. Skills (`.github/skills/<nome>/SKILL.md` e `references/`)

- **Frontmatter padrão**
  - `name` (mesmo nome da pasta, em `kebab-case`)
  - `description` (ação objetiva + quando ativar)
  - `argument-hint` (entrada esperada)
  - `user-invocable` (`true`/`false`)
  - `disable-model-invocation` (`true` para skills sensíveis, ex.: acesso a banco ou execução restrita)
- **Estrutura interna padrão**
  - Quando usar / gatilhos
  - Objetivo claro
  - Pré-condições / fonte de verdade
  - Procedimento numerado (curto, reproduzível, focado)
  - Regras de segurança / guardrails (proibições explícitas + redação de dados sensíveis)
  - Resultado esperado (formato de entrega)
- **Boas práticas para skills**
  - Extrair roteiros operacionais longos (ex.: acesso seguro a ferramenta de banco) para `references/<roteiro>.md`
  - Manter `SKILL.md` enxuto (1 habilidade coesa por skill)
  - Uma skill específica de banco somente leitura (`<db>-readonly` ou `db-first`) quando houver banco
  - Nunca colocar skills aninhadas duplicadas dentro de outra pasta de skill (manter estrutura plana em `skills/<nome>/SKILL.md`)

---

## 7. Prompts Reutilizáveis (`.github/prompts/*.prompt.md`)

- **Frontmatter padrão**
  - `name` (nome da ação)
  - `description` (objetivo do prompt)
  - `argument-hint` (parâmetro esperado)
  - `agent` (agente alvo vinculado)
- **Estrutura interna padrão**
  - Lista curta de arquivos obrigatórios para leitura inicial
  - Regras fixas de segurança e codificação (não implementar em tarefa de análise, não mutar banco, não usar Git se restrito)
  - Classificação de saída (ex.: resolvido / parcial / condicional / pendente; fato / hipótese / causa / ação)
  - Restrições negativas explícitas (ações/decisões já descartadas para não repetir erro)
  - Placeholder `${input}` ao final para nova evidência ou contexto dinâmico

---

## 8. MCP — Model Context Protocol (`.github/mcp/`, `.vscode/mcp.json`, `.agents/mcp_config.json`)

- **Documento de política e limites (`.github/mcp/<escopo>.md`)**
  - Justificativa real (não criar MCP sem necessidade concreta e sistema homologado)
  - Fontes aprovadas (arquivos locais, scripts, bancos, documentações)
  - Escopo permitido vs. fora de escopo
  - Classificação de ferramentas (leitura, consulta sensível, mutação)
  - Limites rígidos (somente leitura por padrão; proibido mutação, credenciais em MCP externo, rede/VPN não autorizada)
  - Dados sensíveis proibidos de exposição (PII, tokens, senhas, chaves, identificadores financeiros)
  - Regras de codificação e riscos conhecidos
- **Configuração técnica (`.vscode/mcp.json` e `.agents/mcp_config.json`)**
  - Adicionar apenas servidores reais, homologados e ativos (sem entradas vazias ou fictícias)
  - Escopo mínimo de diretórios, schemas e ferramentas expostas
  - Fixar versões quando possível + revisar código/permissões antes de habilitar
  - Zero tokens, senhas ou URLs assinadas versionados (usar variáveis/mecanismo de segredo do host)
  - Documentar como iniciar, parar, atualizar e revogar acesso
  - Testar em sandbox/mock antes de habilitar fora de desenvolvimento

---

## 9. Hooks e Scripts de Segurança/Qualidade (`.github/hooks/`, `.agents/hooks.json`, `.agents/scripts/`)

- **Eventos e formato de configuração**
  - `PreToolUse` para prevenção/guardrails (bloquear comandos destrutivos, risco de *prompt injection*, ações fora de escopo ou pedir confirmação em operações críticas)
  - `PostToolUse` para validação contínua **incremental** (preferir linter/formatter/teste focado apenas no arquivo editado, em vez de rodar build completo a cada edição)
  - `matcher` específico (ex.: `run_command`, ferramenta de edição) para não penalizar leitura
  - `timeout` curto e explícito (ex.: `5–10s` para guardrails, `30s` para build/teste)
  - Flag `enabled` explícita quando suportada
  - Comandos cross-platform quando aplicável (`command` + `windows`)
- **Boas práticas para scripts de hook**
  - Script único compatível com payload do VS Code (`tool_name`/`tool_input` -> `hookSpecificOutput`) e do Antigravity (`toolCall`/`args` -> `decision`/`reason`)
  - Ignorar comandos somente leitura (`rg`, `grep`, `cat`, `git status/diff/log`, etc.) sem encadeamento (`&&`, `||`, `;`, `\n`)
  - Diferenciar decisão `deny` (proibição absoluta: perda de dados, ação fora de escopo, alteração global do host, escrita em fonte protegida) de `ask` (exige confirmação humana: modo produção, mutação crítica)
  - Falha segura de parse (`JSON::ParserError` / `OSError` não trava a sessão em comandos inválidos de leitura; usar `exit 0` ou log silencioso conforme criticidade)
  - Zero credenciais, nomes pessoais ou URLs sensíveis expostos nas mensagens de bloqueio
  - Parser JSON real (Python/Ruby/Node) em vez de `sed`/regex frágil sobre JSON bruto
- **Testes automatizados para hooks (`.github/hooks/tests/`)**
  - Testar comando normal permitido
  - Testar busca somente leitura contendo palavra-chave proibida (não dar falso positivo)
  - Testar ferramenta não-terminal ignorada
  - Testar cada regra `deny` e cada regra `ask`
  - Testar ambos os formatos de payload (VS Code e Antigravity)
- **Scripts de apoio (`.agents/scripts/` ou `scripts/`)**
  - Scripts idempotentes com `set -e` / `set -euo pipefail`
  - Verificação de build + suíte de testes focado
  - Scripts explícitos de start/stop para mocks e serviços locais (em vez de comandos soltos)
  - Caminhos relativos derivados do diretório do script (`__dir__`, `dirname "$0"`), nunca absolutos

---

## 10. Banco de Dados e Acesso Seguro (Padrão Agnóstico)

- Dados de conexão + ferramenta de conexão (mantidos fora do repositório; ler somente localmente)
- Modo padrão: somente leitura (`SELECT`, `DESCRIBE`, leitura de metadados e fonte armazenado)
- Confirmação explícita da identidade do ambiente/base antes de interpretar dados ou contagens
- Configurações de sessão segura (limite de linhas/saída, falha em erro SQL, sem spool de dados sensíveis)
- Proibição por padrão de DML, DDL, commit ou execução de rotinas com efeito colateral
- Quando houver correção de banco comprovada: gerar script separado contendo:
  - pré-checagem que falha se premissa não for atendida
  - alteração mínima
  - consulta de pós-validação
  - rollback explícito
  - nota indicando execução manual pelo usuário
- Migrações de schema graduais e reversíveis (separadas de migrações pesadas de dados)
- Regras de integridade (soft delete, índices, concorrência otimista/lock, precisão decimal exata) conforme arquitetura do projeto
- Nunca expor usuário, senha, host, string de conexão ou dados pessoais em logs, prompts, markdown ou argumentos de processo

---

## 11. Governança de Evidências, Dúvidas e Documentação Viva

- **Classificação epistêmica obrigatória**
  - Separar sempre: fato confirmado | indício/referência | hipótese | decisão pendente
- **Rastreabilidade**
  - Vincular alterações, testes e evidências a IDs de requisito ou item de trabalho
  - Distinguir explicitamente `implementado` vs. `validado`
  - Registrar arquivos alterados, escopo/linhas (quando exigido), comandos realmente executados e resultados
- **Gestão de dúvidas e histórico**
  - Arquivo único de dúvidas/divergências pendentes (com impacto, evidência necessária e critério de resposta)
  - Remover dúvida apenas quando sanada por evidência ou resposta do usuário
  - Preservar acervos/históricos intactos (nunca reescrever histórico; registrar decisão nova em arquivo corrente)
  - Arquivo de respostas exclusivo do usuário (agente nunca edita)
- **Qualidade e validação**
  - Descobrir e executar o teste mais específico antes de rodar suítes amplas
  - Testes determinísticos (relógio controlável, dados sintéticos, sem rede/produção real)
  - Testar casos negativos, limites, concorrência, falha/retry, idempotência e redação de logs
  - Teste verde não substitui revisão de segurança, evidência operacional ou aprovação humana
- **Codificação e idioma**
  - Definir idioma padrão do projeto
  - Definir codificação por extensão (ex.: UTF-8 para `.md`/configs/novos arquivos; preservar encoding legado como ISO-8859-1 em fontes legados sem conversão automática)
- **Segurança transversal**
  - Nunca gravar segredos, chaves, certificados, tokens ou PII em Git, docs, prompts, testes ou logs
  - Não alterar arquivos/serviços/configurações fora do escopo do projeto (ex.: firewall, proxy, CA, pacotes globais)
  - Falhar fechado (*fail-closed*) em operações críticas

---

## 12. Boas Práticas Recomendadas Adicionais

- **Template mínimo reutilizável:** manter uma pasta base `_templates/` fora do projeto (ou repositório próprio) com esqueletos de `AGENTS.md`, `.github/copilot-instructions.md`, `.agent.md`, `SKILL.md`, `.instructions.md`, `.prompt.md`, `hooks.json` e script de hook multi-IDE
- **Sincronização automatizada:** checar em script/CI se `.agents/skills.json` existe, se links relativos em `AGENTS.md` e `documentation/` não estão quebrados e se os testes dos hooks passam
- **Orçamento de contexto enxuto:** `AGENTS.md` e `copilot-instructions.md` curtos e objetivos; mover detalhes técnicos extensos para `instructions`/`rules` escopadas com `applyTo` e `skills` carregadas sob demanda
- **Fronteira de versão no Git:** versionar arquivos de apoio intencionais; ignorar no `.gitignore` arquivos locais de credenciais, caches e runtimes gerados por extensões (`.github/modernize/.runtime/`, `.env`, `*.local.*`)
- **Revisão periódica:** remover regras obsoletas, skills órfãs ou restrições temporárias após o encerramento da fase/demanda
- **Onboarding rápido:** incluir um `README` curto (ou seção no `AGENTS.md`) explicando qual agente/skill/prompt usar em cada tipo de tarefa
- **Auditoria de hooks:** revisar regras regex de bloqueio periodicamente para evitar bypass trivial (variação de espaçamento, flags, aliases) e falsos positivos em buscas de texto
- **Portabilidade total:** zero caminhos absolutos de usuário/máquina em qualquer arquivo de apoio (incluindo `code-workspace`, skills e scripts)
- **Aprovação humana explícita (Human-in-the-Loop):** exigir confirmação registrada para promoção de ambiente, execução em produção, escrita em banco, mutações de Git, exposição de dados e uso de ferramentas externas

---

## 13. Perfis por Tipo de Projeto e Sistema Operacional (Modular / Opcional)

> Ativar **somente** os bullets compatíveis com o projeto analisado; omitir o restante para não engessar.

- **Web (frontend / fullstack)**
  - Acessibilidade (ex.: WCAG), responsividade e segurança web (ex.: OWASP, XSS/CSRF)
  - Separação clara entre UI, estado e camada de API/domínio
  - Build/lint/teste de componentes e checagem de bundle/performance quando existir
- **API / Backend / Microsserviços**
  - Contrato explícito (ex.: OpenAPI/Schema) como fonte de verdade
  - Idempotência, timeouts, retries, tratamento de erro consistente e paginação
  - Separação entre camadas (entrada/transporte, domínio, persistência, integrações externas)
- **Desktop (GUI)**
  - Separação entre thread/processo de UI e lógica pesada ou privilegiada
  - Gerenciamento de ciclo de vida, memória, instalador/empacotamento e compatibilidade com designer visual (se houver)
- **Jogos / Gráficos / Simulação**
  - Preservar loop principal/FPS, determinismo, colisão/física, input e integridade de arquivos de estado/save e assets
  - Separar lógica de simulação da camada de renderização/áudio
- **Mobile (iOS / Android / cross-platform)**
  - Ciclo de vida de tela/app, permissões de SO, modo offline/rede instável e consumo de bateria/memória
  - Estratégia de build/flavors (dev/staging/prod), assinatura e publicação (sem nunca versionar keystores ou certificados)
- **CLI / Daemon / Serviço de Sistema / Automação**
  - Códigos de saída padronizados, logs estruturados, *graceful shutdown*, idempotência e modo *dry-run* quando houver efeito colateral
  - Proteger arquivos de estado local e tokens de API externas (rate limit + backoff)
  - Fronteira clara de privilégios e nunca alterar configurações globais do host sem aprovação
- **Dados / IA / Automação**
  - Separação entre dados brutos, derivados e código; reprodutibilidade e seeds determinísticos
  - Validação de qualidade/temporalidade dos dados e ausência de vazamento (*data leakage* / *look-ahead*)
- **Sistema Operacional — Linux**
  - Scripts POSIX/Bash com `set -euo pipefail`, permissões explícitas, caminhos com `/` e cuidado com `systemd`/firewall/rede
- **Sistema Operacional — Windows**
  - Scripts PowerShell (`.ps1`) ou equivalentes cross-platform; atenção a separadores `\`/`/`, quebras de linha (`LF` vs `CRLF`), case-insensitivity de caminhos e permissões/UAC
- **Sistema Operacional — macOS**
  - Atenção a diferenças de BSD CLI (`sed`, `date`, `grep`), assinatura/notarização e permissões de privacidade
- **Cross-platform (multi-SO)**
  - Preferir comandos/scripts em linguagem portável (ou dupla entrada `command` + `windows` em hooks)
  - Nunca assumir shell único, separador fixo ou caminhos absolutos

---

## 14. Fluxos Opcionais, Padrões Abertos e Referências Globais

- **Fluxo Spec-Driven (opcional para features/projetos complexos)**
  - `Constitution (regras) → Specify (requisito) → Clarify (dúvidas) → Plan (arquitetura) → Analyze (checagem) → Tasks (tarefas pequenas) → Implement → Validate`
- **Disciplina de Execução / TDD (opcional quando houver suíte de testes)**
  - Planejar antes de codar → teste falhando (*Red*) → implementação mínima (*Green*) → refatoração → revisão focada (subagente/checklist)
- **Carregamento Progressivo (*Progressive Loading*)**
  - Startup lê apenas `name` + `description` de skills e instruções escopadas; conteúdo completo só entra no contexto quando o gatilho bater
- **Sincronização Multi-Ferramenta (se usar 3+ ferramentas de IA)**
  - Manter uma única fonte de verdade para regras/skills/comandos e projetar/sincronizar para cada ferramenta (`AGENTS.md`, `CLAUDE.md`, `.cursor/rules/`, `.github/copilot-instructions.md`, `.agents/`, etc.) evitando *drift*
- **Referências externas abertas para consulta futura (não baixar automaticamente)**
  - Padrões abertos: `agents.md` (`AGENTS.md`), `agentskills/agentskills` (`SKILL.md`), `anthropics/skills`
  - VS Code / Copilot: `github/awesome-copilot`
  - Antigravity: `rmyndharis/antigravity-skills`, `rominirani/antigravity-skills`, `everything-antigravity/everything-antigravity`, `skribly/agent-skills`
  - Multi-ferramenta e frameworks: `github/spec-kit`, `bmad-code-org/BMAD-METHOD`, `obra/superpowers`, `wshobson/agents`, `affaan-m/ECC`, `davila7/claude-code-templates`, `dyoshikawa/rulesync`
  - Hooks e MCP: `modelcontextprotocol/servers`, `wong2/awesome-mcp-servers`, `punkpeye/awesome-mcp-servers`, `loqimean/awesome-claude-code-hooks`, `disler/claude-code-hooks-mastery`, `FlorianBruniaux/claude-code-ultimate-guide`
  - Coleções globais / multilíngues (incluindo EN/ZH/JP): `Ischca/awesome-agents-md`, `PatrickJS/awesome-cursorrules`, `VoltAgent/awesome-claude-code-subagents`, `VoltAgent/claude-code-skills`, `libukai/awesome-agent-skills`, `YangsonHung/awesome-agent-skills`, `BadMenFinance/awesome-skill-md`, `xu-xiang/everything-claude-code-zh`

---

## 15. Ciclo PDCA para Agentes de Implementação

> **Regra de loop contínuo:** o agente de implementação deve **executar e reexecutar o ciclo `P → D → C → A` continuamente** até que a aplicação funcione **exatamente de acordo com a análise, requisitos e critérios de aceite aprovados** (com testes/validações reais passando). Parar e consultar o usuário **somente** diante de: bloqueio externo, ambiguidade de regra de negócio, necessidade de aprovação humana crítica ou falha repetida sem progresso após tentativas distintas.
>
> Aplicável de forma proporcional ao nível do projeto (sem burocratizar correções triviais).

- **P — Plan (Planejar antes de editar)**
  - Ler `AGENTS.md`/instruções e inspecionar o código real afetado
  - Decompor o objetivo em fatias pequenas, independentes e testáveis
  - Listar arquivos que serão alterados, riscos, dependências e critério de aceite
  - **Stop Gate (para mudanças médias/grandes ou críticas):** apresentar o plano e aguardar aprovação humana antes de escrever código
- **D — Do (Executar com escopo fechado)**
  - Trabalhar dentro dos arquivos planejados (não refatorar módulos fora do escopo)
  - Ciclo **Red → Green → Refactor** quando houver suíte de testes (teste falhando → código mínimo → limpeza)
  - Não instalar dependências, alterar CI/CD, schemas ou configurações críticas sem aprovação explícita
  - Em tarefas paralelas/arriscadas, isolar em branch/worktree (quando Git for permitido)
- **C — Check (Verificar e auditar)**
  - Executar linter, type-check, build e testes focados (ler saída real e corrigir até passar)
  - **Auditoria do próprio diff:** comparar o alterado vs. o plano (efeitos colaterais, código duplicado, arquivos fora do escopo, segredos, caminhos absolutos)
  - Separar claramente `implementado` de `validado`
  - Submeter caminhos de alto risco (segurança, dados, concorrência, produção) à revisão humana
- **A — Act (Padronizar e melhorar o próximo ciclo)**
  - Micro-retrospectiva curta após ciclos longos ou falhas recorrentes: *o que o agente errou, omitiu ou assumiu?*
  - Atualizar o arquivo de apoio (`AGENTS.md`, regra escopada, hook ou teste) para impedir que o erro se repita
  - Transformar sequências de prompt repetidas em **skill** ou **prompt/workflow** reutilizável
  - Limpar regras obsoletas ou temporárias para manter o contexto enxuto
  - **Encerramento ou novo ciclo:** se restar qualquer divergência entre o comportamento real e a análise/critérios de aceite, **retornar imediatamente ao `P`** e repetir o ciclo até 100% de aderência validada

---

## 16. Checklist Rápido ao Iniciar Novo Projeto

- [ ] Ambiente detectado (VS Code Copilot, Antigravity ou paridade confirmada)
- [ ] Nível de cerimônia escolhido (Mínimo / Intermediário / Completo — sem engessar)
- [ ] Perfil de tipo de projeto e SO(s) identificado (Web, Desktop, Mobile, API, CLI/Daemon, Dados/IA, Linux, Windows, macOS)
- [ ] Projeto analisado em modo somente leitura e dúvidas críticas perguntadas ao usuário
- [ ] `AGENTS.md` (minimalista) + `GEMINI.md` + `.github/copilot-instructions.md` criados e alinhados (conforme ambiente)
- [ ] `<projeto>.code-workspace` usando apenas caminhos relativos
- [ ] `.gitignore` bloqueando credenciais, `.env`, keystores, caches e `.runtime/` de extensões
- [ ] `.github/instructions/` + `.agents/rules/` separadas por domínio (com `applyTo`)
- [ ] `.github/agents/` criados apenas se o escopo justificar (com `tools` mínimas e limites explícitos)
- [ ] `.github/skills/` planas + `.agents/skills.json` apontando para `.github/skills`
- [ ] `.github/prompts/` ou `.agents/workflows/` criados apenas para fluxos repetitivos
- [ ] `.github/mcp/<escopo>.md` documentando política (e `mcp.json`/`mcp_config.json` somente se homologado e sem segredos)
- [ ] `.github/hooks/` + `.agents/hooks.json` apontando para script único multi-IDE com JSON parser real (quando aplicável)
- [ ] Testes unitários dos hooks criados e passando (quando houver hooks)
- [ ] Dados de conexão + ferramenta de conexão referenciados externamente (sem valores reais)
- [ ] Regras de encoding, idioma, Git, build/testes e dúvidas pendentes definidas
- [ ] Zero caminhos absolutos, credenciais ou dados pessoais nos arquivos de apoio
- [ ] `documentation/ARQUIVOS_DE_APOIO_IA.md` gerado com **o que**, **para que**, **por que** e **onde**
- [ ] **Somente após concluir 100% dos itens acima:** lido e executado integralmente `E:\Projetos\PADRAO_DOCUMENTACAO.md` (ou `../PADRAO_DOCUMENTACAO.md` no Linux)

