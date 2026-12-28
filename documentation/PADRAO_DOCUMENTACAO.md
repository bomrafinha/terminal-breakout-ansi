# Padrão Oficial de Documentação e README — `bomrafinha`

> **Instrução direta para Agentes de IA:** Este arquivo é a **Fonte Única de Verdade (Single Source of Truth)** para criar, revisar ou padronizar a documentação (`README*.md` e `documentation/`) de qualquer repositório de **Rafael Rossa (`@bomrafinha`)**.  
> **Leia este arquivo inteiro antes de gerar qualquer documentação e siga todas as regras sem omitir etapas.**

---

## 📑 Índice

1. [Regras Obrigatórias para Agentes de IA (TL;DR)](#-regras-obrigatórias-para-agentes-de-ia-tldr)
2. [Diagnóstico do Portfólio e Referências de Mercado](#-diagnóstico-do-portfólio-e-referências-de-mercado)
3. [Arquitetura Internacional (i18n: EN / PT-BR / ES)](#-arquitetura-internacional-i18n-en--pt-br--es)
4. [Sistema Oficial de Badges (`style=plastic`)](#-sistema-oficial-de-badges-styleplastic)
5. [Sistema de UI/UX e Hierarquia Visual](#-sistema-de-uiux-e-hierarquia-visual)
6. [Adaptação por Tipo de Projeto](#-adaptação-por-tipo-de-projeto)
7. [Estrutura Recomendada da Pasta `documentation/`](#-estrutura-recomendada-da-pasta-documentation)
8. [Padronização de Nomes de Seções (EN / PT-BR / ES)](#-padronização-de-nomes-de-seções-en--pt-br--es)
9. [Templates Completos Prontos para Uso](#-templates-completos-prontos-para-uso)
   - [Template 1: `README.md` (English — Padrão Principal)](#template-1-readmemd-english--padrão-principal)
   - [Template 2: `README.pt-BR.md` (Português do Brasil)](#template-2-readmept-brmd-português-do-brasil)
   - [Template 3: `README.es.md` (Español)](#template-3-readmeesmd-español)
10. [Template para `CONTRIBUTING.md` e Guia de Agentes](#-template-para-contributingmd-e-arquivos-de-ia)
11. [Recursos Modernos, Tecnológicos e Personal Branding](#-recursos-modernos-tecnológicos-e-personal-branding)
12. [Guia Multiplataforma para o Agente (Windows & Linux)](#-guia-multiplataforma-para-o-agente-windows--linux)
13. [Captura Automatizada de Prints e Vídeos (Web, Terminal e Desktop)](#-captura-automatizada-de-prints-e-vídeos-web-terminal-e-desktop)
14. [Relatório Local de Pendências (`PENDENCIAS_DOCUMENTACAO.md`)](#-relatório-local-de-pendências-pendencias_documentacaomd)
15. [Antipadrões Proibidos (O que Nunca Fazer)](#-antipadrões-proibidos-o-que-nunca-fazer)
16. [Checklist Final de Verificação do Agente](#-checklist-final-de-verificação-do-agente)

---

## ⚡ Regras Obrigatórias para Agentes de IA (TL;DR)

Ao receber um pedido para documentar um repositório neste workspace:

1. **Inspecione o repositório antes de escrever.** Leia estrutura de pastas, código-fonte principal, scripts de build/run, dependências, testes, `LICENSE`, `git remote -v` (para descobrir `<REPO>` real) e docs existentes. **Nunca invente comandos, flags, versões, métricas ou funcionalidades que não existam no projeto.**
2. **Entregue sempre nos 3 idiomas (i18n obrigatório):**
   - `README.md` → **Inglês (EN)** *(padrão internacional da raiz do GitHub para maximizar alcance global)*.
   - `README.pt-BR.md` → **Português do Brasil (PT-BR)**.
   - `README.es.md` → **Español (ES)**.
   - *Exceção:* apenas se o usuário pedir explicitamente que a raiz seja em português (ex.: entrega acadêmica exclusiva no AVA), inverta `README.md` = PT-BR e crie `README.en.md` + `README.es.md`.
3. **Use exclusivamente o estilo de badges `style=plastic`**, seguindo exatamente a identidade visual da página principal do perfil [`github.com/bomrafinha`](https://github.com/bomrafinha). Nunca misture `flat`, `flat-square` ou `for-the-badge` com `plastic`.
4. **Use sempre links relativos** para arquivos internos (ex.: `documentation/en/architecture.md`, `./LICENSE`, `documentation/images/demo.gif`). **É proibido** usar caminhos absolutos locais (`file:///home/...`, `C:\...`, `E:\...`).
5. **Mantenha paridade total entre os 3 idiomas:** mesmas seções, mesma ordem, mesmos diagramas Mermaid, mesmas imagens e mesmas badges (traduzindo apenas textos e rótulos semânticos quando aplicável).
6. **Priorize UI/UX e conversão nos primeiros 30 segundos ("Above the Fold"):** barra de idiomas → logo/banner (se houver) → título + tagline de 1–2 linhas → badges limpas (máximo 2 linhas semânticas) → visual principal (screenshot/GIF/vídeo) → navegação rápida.
7. **Divulgação Progressiva (Progressive Disclosure):** mantenha o `README` enxuto, escaneável e convidativo. Detalhes extensos (referência de API, tutoriais longos, setup multiplataforma detalhado, relatórios acadêmicos, especificações originais) vão para `documentation/` ou `<details><summary>...</summary></details>`.
8. **Verifique o nome da branch padrão** (`main` vs `master`) e o nome exato do repositório antes de montar URLs do GitHub/Shields.io.
9. **Verifique se o repositório é `público` ou `privado` antes de adicionar badges.** Badges dinâmicas do GitHub (`github/v/release`, `github/last-commit`, `github/stars`, `github/issues`, `github/forks`, `github/license`, `github/actions/...`), `star-history.com` e `contrib.rocks` **não funcionam em repositórios privados** (exibem imagem quebrada ou erro `not found`). Veja a tabela de substituição segura na [Seção 4](#-repositório-público-vs-privado-regra-obrigatória-antes-das-badges).
10. **Crie e padronize a pasta `documentation/` na raiz do projeto.** Se ela não existir, crie-a com **todas as subpastas padrão** (imagens, idiomas e afins). Preencha as que se aplicam ao projeto e coloque um arquivo **`.gitkeep`** vazio em toda subpasta sem uso no momento, garantindo o padrão em todos os repositórios.
11. **Escopo é a documentação COMPLETA, não apenas o `README`.** O agente **não só pode, como deve** criar proativamente todo tipo de documentação necessária para o projeto (guia de instalação/setup, arquitetura, ADRs, referência de API/CLI/biblioteca, guia de testes, guia de deploy, troubleshooting/FAQ, segurança, changelog, relatório técnico/acadêmico, diagramas Mermaid, etc.) dentro de `documentation/`, mantendo tudo linkado nos 3 READMEs.
12. **Compatibilidade Multiplataforma (Windows e Linux):** os projetos são desenvolvidos frequentemente em ambos os sistemas. O agente **deve detectar o SO atual e usar as ferramentas nativas disponíveis** (PowerShell/CMD no Windows; Bash/sh/`curl`/`find` no Linux; ou `git`/`gh`/ferramentas da própria IDE em qualquer um). Nos arquivos `.md` gerados, use sempre **codificação UTF-8 (sem BOM)** e **barra normal `/`** em todos os links relativos (nunca `\`), mesmo quando estiver no Windows.
13. **Resolva o máximo possível sozinho na primeira tentativa — e registre apenas o inevitável em `documentation/PENDENCIAS_DOCUMENTACAO.md` (ignorado no `.gitignore`).** Esse arquivo existe somente para itens que realmente exigem ação externa ou credenciais/recursos inacessíveis ao agente; **nunca** use-o como atalho para deixar tarefas viáveis por fazer.

---

## 🔍 Diagnóstico do Portfólio e Referências de Mercado

### O que foi identificado nos 18 repositórios públicos de `github.com/bomrafinha`

| Fase / Estilo | Repositórios Exemplo | Pontos Fortes a Manter | Pontos a Corrigir no Novo Padrão |
| :--- | :--- | :--- | :--- |
| **Perfil Principal** | `bomrafinha` | Identidade visual coesa com badges **`style=plastic`**, ícones de marca, links sociais e apresentação clara. | Evitar excesso de base64 inline gigante em READMEs de projeto quando houver slug oficial no Simple Icons. |
| **Era Clássica (Delphi/C#/Java/Academic)** | `FormatConverter`, `SortingAlgorithms`, `Wiresquid`, `SuperTrunfo`, `SimuladorPopulacional`, `Semaforo`, `UCSfm` | Documentação detalhada, thumbnails clicáveis de vídeos no YouTube, índice numerado, seção de estrutura, `Workgroup`, checklist de contribuição, créditos e licença. | Parede de 20+ badges com estilos misturados (`flat` + `flat-square`), manutenção com ano fixo desatualizado (`maintenance/yes/2023`), apenas em PT-BR, ausência de Quick Start em código. |
| **Era Moderna (2026 — AI-assisted)** | `Rede-Neural-MLP`, `escalonador-de-transacoes`, `cfg-structure`, `dominance-frontier`, `IA_Ruby_Lab` | Emojis como âncoras visuais, diagramas Mermaid, alertas do GitHub (`> [!WARNING]`), Quick Start multiplataforma (Linux + Windows), pasta `documentation/`, suporte a agentes (`AGENTS.md`, `GEMINI.md`, `.agents/`). | `Rede-Neural-MLP` usou `for-the-badge` em vez de `plastic`; alguns links usaram `file:///home/...` (quebram no GitHub); apenas em PT-BR. |
| **Sem README Completo** | `Iluminacao`, `OpenGL`, `GraphicsExercises`, `Fractais`, `QLearning` | Códigos e entregas já existem no repositório. | Precisam de README estruturado no padrão com Quick Start, screenshots e descrição clara do propósito. |

### Boas práticas incorporadas de repositórios de referência no GitHub

- **`othneildrew/Best-README-Template`**: Fluxo de leitura "urgência decrescente" (Sobre → Recursos → Demo → Instalação → Uso → Roadmap → Contribuição → Licença), âncora "Voltar ao topo" opcional e botões de call-to-action logo abaixo da tagline.
- **`lobehub/lobe-chat` & `httpie/httpie`**: Cabeçalho centralizado de alto impacto, badges agrupadas com disciplina, apresentação visual antes da documentação técnica e blocos `<details>` para detalhes secundários.
- **`vuejs/core` & `trimstray/the-book-of-secret-knowledge`**: Barra de seleção de idioma limpa no topo apontando para arquivos dedicados (`README.md`, `README.pt-BR.md`, `README.es.md`).
- **`matiassingers/awesome-readme`**: Regra dos 30 segundos, parágrafos curtos (≤ 4 linhas), exemplos copiáveis de "instalar → rodar → ver resultado".
- **`henriquesebastiao/badges` & Simple Icons**: Uso de slugs oficiais e cores hexadecimais de marca para máxima legibilidade e consistência.

---

## 🌍 Arquitetura Internacional (i18n: EN / PT-BR / ES)

### Estrutura de arquivos na raiz

```text
meu-projeto/
├── README.md                  # 🇺🇸 Inglês (principal / global)
├── README.pt-BR.md            # 🇧🇷 Português do Brasil
├── README.es.md               # 🇪🇸 Español
├── CONTRIBUTING.md            # Guia de contribuição (opcional, recomendado)
├── LICENSE                    # Licença (ex.: MIT)
├── documentation/             # Documentação aprofundada (Progressive Disclosure)
│   ├── images/                # Screenshots, GIFs, diagramas, thumbnails de vídeo
│   ├── en/                    # (Opcional) Guias aprofundados em inglês
│   ├── pt-BR/                 # (Opcional) Guias aprofundados em português
│   └── es/                    # (Opcional) Guias aprofundados em espanhol
└── ... (código-fonte do projeto)
```

> [!TIP]
> Se o projeto tiver poucos documentos em `documentation/` (1 a 3 arquivos curtos), não é obrigatório criar subpastas `en/pt-BR/es` — basta usar sufixos (`guide.md`, `guide.pt-BR.md`, `guide.es.md`). Para projetos grandes ou bibliotecas, use subpastas por idioma.

### Barra de troca de idioma obrigatória (sempre no topo absoluto do arquivo)

Cole **exatamente** o bloco correspondente ao idioma do arquivo. O idioma atual aparece em **negrito** (sem link); os outros dois são links relativos com badges `style=plastic` ou texto limpo:

#### Em `README.md` (EN ativo):
```html
<p align="center">
  <img src="https://img.shields.io/badge/Language-English%20(Current)-0052CC?style=plastic" alt="English" />
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>
```

#### Em `README.pt-BR.md` (PT-BR ativo):
```html
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <img src="https://img.shields.io/badge/Idioma-Portugu%C3%AAs%20(Atual)-009C3B?style=plastic" alt="Português (Brasil)" />
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>
```

#### Em `README.es.md` (ES ativo):
```html
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <img src="https://img.shields.io/badge/Idioma-Espa%C3%B1ol%20(Actual)-AA151B?style=plastic" alt="Español" />
</p>
```

### Diretrizes de tradução e tom

- **Não faça tradução literal robótica.** Escreva naturalmente em cada idioma, mantendo o mesmo conteúdo técnico.
- **Mantenha termos técnicos universais intactos** quando forem padrão da área (ex.: `commit`, `pull request`, `backpropagation`, `deadlock`, `rollback`, `CLI`, `API`, `endpoint`, nomes de classes, funções e comandos).
- **Padronize os nomes das seções** conforme a tabela da [Seção 8](#-padronização-de-nomes-de-seções-en--pt-br--es).
- **Use links relativos entre os READMEs** (`README.md`, `README.pt-BR.md`, `README.es.md`) — nunca URLs absolutas do GitHub para arquivos internos, garantindo que funcionem tanto no GitHub quanto em forks e clones locais.
- **Em `documentation/`**, mantenha documentos acadêmicos originais (ex.: enunciados de professor em PT-BR) no idioma original e sinalize isso na descrição do link em EN/ES (ex.: `*(Original specification — Portuguese)*`).

---

## 🏷️ Sistema Oficial de Badges (`style=plastic`)

A identidade visual do perfil `bomrafinha` utiliza **`style=plastic`** via [Shields.io](https://shields.io/).

### Regras de ouro para badges

1. **Estilo obrigatório:** sempre adicione `style=plastic`. **Nunca** misture `flat`, `flat-square` ou `for-the-badge`.
2. **Organização em 2 linhas (evite parede de badges):**
   - **Linha 1 — Projeto & Comunidade (máx. 5–7 badges):** Versão/Release, Licença, Último Commit, Stars, Issues, Status (Ativo/Arquivado/Acadêmico).
   - **Linha 2 — Stack & Plataformas (máx. 4–8 badges):** Linguagem(ns) principal(is), Framework, Banco de Dados, Sistema(s) Operacional(is) suportado(s).
3. **Sem badges obsoletas ou ruidosas:** evite `repo age`, `author`, `closed issues`, `closed PRs`, `code size`, `language count` e `maintenance/yes/ANO` com ano hardcoded (eles envelhecem mal e poluem visualmente). Use `last-commit` no lugar.
4. **Ícones:** sempre use o parâmetro `logo=` com slug oficial do [Simple Icons](https://simpleicons.org/) e `logoColor=white` (ou `black` em fundos claros como `#FCC624` do Linux). Só use `data:image/svg+xml;base64,...` como último recurso para tecnologias sem ícone oficial no Simple Icons (como C#, Delphi antigo ou logos proprietários específicos), e prefira centralizar ícones customizados em uma seção própria ou simplificar para manter o Markdown legível.
5. **Badges clicáveis:** sempre que fizer sentido, envolva a badge dinâmica em `<a href="...">` apontando para a página de releases, licença, issues ou site oficial.

### Repositório Público vs. Privado (Regra Obrigatória Antes das Badges)

Antes de inserir qualquer badge ou widget externo, **verifique a visibilidade do repositório**:

```bash
# Via GitHub CLI (Windows ou Linux — recomendado)
gh repo view --json visibility,isPrivate

# Via Linux / macOS / WSL / Git Bash (curl)
curl -fsS -H "User-Agent: curl" "https://api.github.com/repos/bomrafinha/<REPO>" | grep -E '"private"|"visibility"'

# Via Windows PowerShell (se retornar 404 para um repo que existe localmente, trate como privado)
Invoke-RestMethod -Uri "https://api.github.com/repos/bomrafinha/<REPO>" -Headers @{"User-Agent"="PowerShell"} | Select-Object name, private, visibility
```

> Se não houver acesso à rede/CLI ou não for possível confirmar com certeza, **pergunte ao usuário** ou adote por padrão as **badges estáticas seguras** (que funcionam tanto em repos privados quanto públicos).

| Recurso / Badge | Repositório **Público** | Repositório **Privado** |
| :--- | :---: | :--- |
| `img.shields.io/github/v/release/...` | ✅ | ❌ Use estática: `badge/Version-1.0.0-brightgreen?style=plastic` |
| `img.shields.io/github/last-commit/...` | ✅ | ❌ Omitir ou usar `badge/Status-Active-blue?style=plastic` |
| `img.shields.io/github/stars/...` | ✅ | ❌ Remover (não aplicável) |
| `img.shields.io/github/issues/...` | ✅ | ❌ Remover |
| `img.shields.io/github/forks/...` | ✅ | ❌ Remover |
| `img.shields.io/github/license/...` | ✅ | ❌ Use estática: `badge/License-Proprietary-lightgrey?style=plastic` ou `License-MIT-lightgrey?style=plastic` |
| `img.shields.io/github/actions/workflow/status/...` | ✅ | ❌ Remover (não acessa Actions privadas sem token) |
| `star-history.com` / `contrib.rocks` | ✅ | ❌ **Proibido** (expõe erro/imagem quebrada) |
| Badges estáticas (`style=plastic` de Stack, SO, Status, Acadêmico) | ✅ | ✅ **100% compatíveis** |
| Barra de idiomas (`EN / PT-BR / ES` em `style=plastic`) | ✅ | ✅ **100% compatíveis** |
| Badges sociais (`GitHub`, `LinkedIn`, `YouTube`, `Blog`) | ✅ | ✅ **100% compatíveis** |

### Templates de Badges Dinâmicas (substitua `<REPO>` e `<BRANCH>`)

```html
<!-- Linha 1: Status, Versão, Atividade e Licença -->
<p align="center">
  <a href="https://github.com/bomrafinha/<REPO>/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/<REPO>?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/commits/<BRANCH>">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/<REPO>?style=plastic&color=blue" alt="Last Commit" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/<REPO>?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/<REPO>?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/network/members">
    <img src="https://img.shields.io/github/forks/bomrafinha/<REPO>?style=plastic&color=informational" alt="Forks" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/<REPO>?style=plastic&color=lightgrey" alt="License" />
  </a>
</p>
```

> [!NOTE]
> Se o repositório **ainda não tiver releases/tags publicadas**, remova a badge `v/release` (para não exibir `release not found`) ou substitua por uma badge estática de status, ex.:
> `![Status](https://img.shields.io/badge/Status-Active-brightgreen?style=plastic)` / `Completed` / `Archived` / `Academic`.

### Badges de Status (estáticas, opcionais)

```markdown
![Status: Active](https://img.shields.io/badge/Status-Active-brightgreen?style=plastic)
![Status: In Development](https://img.shields.io/badge/Status-In%20Development-blue?style=plastic)
![Status: Completed](https://img.shields.io/badge/Status-Completed-success?style=plastic)
![Status: Archived](https://img.shields.io/badge/Status-Archived-inactive?style=plastic)
![Academic: UCS](https://img.shields.io/badge/Academic-UCS-purple?style=plastic)
![Zero Dependencies](https://img.shields.io/badge/Dependencies-None-brightgreen?style=plastic)
![CI](https://img.shields.io/github/actions/workflow/status/bomrafinha/<REPO>/ci.yml?style=plastic&logo=githubactions&logoColor=white)
```

### Catálogo Oficial de Badges da Stack `bomrafinha` (`style=plastic`)

Use exatamente estas cores e logos para manter consistência com o perfil [`github.com/bomrafinha`](https://github.com/bomrafinha):

#### Linguagens
```markdown
![Delphi](https://img.shields.io/badge/Delphi-B22222?style=plastic&logo=delphi&logoColor=white)
![Lazarus](https://img.shields.io/badge/Lazarus-000000?style=plastic&logo=lazarus&logoColor=white)
![Object Pascal](https://img.shields.io/badge/Object%20Pascal-B22222?style=plastic&logo=delphi&logoColor=white)
![C](https://img.shields.io/badge/C-%23A8B9CC?style=plastic&logo=c&logoColor=white)
![C++](https://img.shields.io/badge/C++-%2300599C?style=plastic&logo=cplusplus&logoColor=white)
![C#](https://img.shields.io/badge/C%23-8A2BE2?style=plastic)
![Java](https://img.shields.io/badge/Java-%23ED8B00?style=plastic&logo=openjdk&logoColor=white)
![Ruby](https://img.shields.io/badge/Ruby-%23CC342D?style=plastic&logo=ruby&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=plastic&logo=python&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-%23323330?style=plastic&logo=javascript&logoColor=%23F7DF1E)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=plastic&logo=typescript&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-%23777BB4?style=plastic&logo=php&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-%23E34F26?style=plastic&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-%231572B6?style=plastic)
![Bash Script](https://img.shields.io/badge/Bash_Script-%23121011?style=plastic&logo=gnu-bash&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4169E1?style=plastic)
![PLpgSQL](https://img.shields.io/badge/PLpgSQL-33638D?style=plastic&logo=postgresql&logoColor=white)
![JSON](https://img.shields.io/badge/JSON-5E5C5C?style=plastic&logo=json&logoColor=white)
![YAML](https://img.shields.io/badge/YAML-CB171E?style=plastic&logo=yaml&logoColor=white)
![Markdown](https://img.shields.io/badge/Markdown-%23000000?style=plastic&logo=markdown&logoColor=white)
```

#### Frameworks, Engines e Infraestrutura
```markdown
![Rails](https://img.shields.io/badge/Rails-%23CC0000?style=plastic&logo=ruby-on-rails&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=plastic&logo=tailwindcss&logoColor=white)
![Spring](https://img.shields.io/badge/Spring-%236DB33F?style=plastic&logo=spring&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-%238511FA?style=plastic&logo=bootstrap&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-%230db7ed?style=plastic&logo=docker&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-%23009639?style=plastic&logo=nginx&logoColor=white)
![Unity](https://img.shields.io/badge/Unity-%23000000?style=plastic&logo=unity&logoColor=white)
![Godot Engine](https://img.shields.io/badge/Godot-%23478CBF?style=plastic&logo=godot-engine&logoColor=white)
![Arduino](https://img.shields.io/badge/Arduino-%2300979D?style=plastic&logo=arduino&logoColor=white)
![OpenGL](https://img.shields.io/badge/OpenGL-5586A4?style=plastic&logo=opengl&logoColor=white)
![WordPress](https://img.shields.io/badge/WordPress-%23117AC9?style=plastic&logo=wordpress&logoColor=white)
```

#### Bancos de Dados
```markdown
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-%23316192?style=plastic&logo=postgresql&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-%2307405e?style=plastic&logo=sqlite&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-%234479A1?style=plastic&logo=mysql&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-003545?style=plastic&logo=mariadb&logoColor=white)
![Oracle](https://img.shields.io/badge/Oracle-F80000?style=plastic)
![SQL Server](https://img.shields.io/badge/SQL%20Server-%23CC2927?style=plastic)
![Firebird](https://img.shields.io/badge/Firebird-%23f95311?style=plastic)
```

#### Plataformas / Sistemas Operacionais
```markdown
![Windows](https://img.shields.io/badge/Windows-0078D6?style=plastic)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black)
![Android](https://img.shields.io/badge/Android-3DDC84?style=plastic&logo=android&logoColor=white)
![WSL2](https://img.shields.io/badge/WSL2-0078D6?style=plastic&logo=linux&logoColor=white)
```

#### Badges Sociais / Autor (`bomrafinha`)
```html
<p align="center">
  <a href="https://github.com/bomrafinha">
    <img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" />
  </a>
  <a href="https://www.linkedin.com/in/bomrafinha/">
    <img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" />
  </a>
  <a href="https://www.youtube.com/bomrafinha">
    <img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" />
  </a>
  <a href="https://www.bomrafinha.dev">
    <img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" />
  </a>
  <a href="https://www.instagram.com/bomrafinha">
    <img src="https://img.shields.io/badge/Instagram-%23E4405F?style=plastic&logo=instagram&logoColor=white" alt="Instagram" />
  </a>
</p>
```

> [!NOTE]
> Se o projeto exibir versões específicas (ex.: `Delphi-XE2..10.3%20Rio`, `Ruby-3.4%2B`, `C-ISO%20C11`), preserve o estilo `plastic`:  
> `![Ruby 3.4+](https://img.shields.io/badge/Ruby-3.4%2B-%23CC342D?style=plastic&logo=ruby&logoColor=white)`

---

## 🎨 Sistema de UI/UX e Hierarquia Visual

Um README atraente funciona como a **landing page** do projeto. O visitante decide em **~30 segundos** se vai usar, testar ou dar uma estrela.

### Ordem de leitura "Above the Fold" (topo)

1. **Barra de Idiomas (`EN | PT-BR | ES`)** — sempre na primeira linha, centralizada.
2. **Hero Header (centralizado):**
   - Logo ou banner (se existir em `documentation/images/logo.png` ou `banner.png`; **não invente imagem quebrada**).
   - Título `#` ou `<h1 align="center">` claro e direto.
   - **Tagline / Elevator Pitch** (1–2 frases curtas respondendo: *o que é?* + *qual problema resolve?* + *para quem é?*).
3. **Badges (`style=plastic`)** — 2 linhas limpas: Projeto/Licença na linha 1; Stack/SO na linha 2.
4. **Links de Ação Rápida (Quick Nav)** — ex.: `[Quick Start](#-quick-start) · [Demo](#-demo) · [Documentation](#-documentation) · [Report Bug](../../issues)`.
5. **Hero Visual (se aplicável)** — screenshot principal, GIF curto (5–10 s) ou thumbnail clicável de vídeo no YouTube.
6. **Linha divisória `---`** separando o Hero do corpo da documentação.

### Regras de Escaneabilidade e Micro-UX

- **Parágrafos curtos:** máximo de **3 a 4 linhas** por parágrafo. Evite blocos densos de texto.
- **Emojis como âncoras visuais:** exatamente **1 emoji consistente** por heading `##` (nunca encha o meio das frases de emojis aleatórios).
- **Blocos de código sempre com linguagem explícita:** ```` ```bash ````, ```` ```cmd ````, ```` ```pascal ````, ```` ```ruby ````, ```` ```c ````, ```` ```json ````, ```` ```text ````.
- **Alertas nativos do GitHub** para chamar atenção sem poluir:
  - `> [!NOTE]` — contexto útil / observação neutra.
  - `> [!TIP]` — dica de produtividade / atalho.
  - `> [!IMPORTANT]` — pré-requisito essencial / aviso de compatibilidade.
  - `> [!WARNING]` — pegadinha comum / breaking change / cuidado técnico.
  - `> [!CAUTION]` — operação destrutiva ou risco de segurança.
- **Seções recolhíveis (`<details>`)** para conteúdo extenso ou secundário (ex.: árvore completa de arquivos, flags avançadas de CLI, changelog, lista longa de exemplos).
- **Compatibilidade Dark / Light Mode:** ao criar ou referenciar logos/diagramas com fundo sólido, prefira **PNG/SVG com fundo transparente** ou `<picture>` do GitHub:
  ```html
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="documentation/images/banner-dark.png" />
    <source media="(prefers-color-scheme: light)" srcset="documentation/images/banner-light.png" />
    <img alt="Project Banner" src="documentation/images/banner-light.png" width="100%" />
  </picture>
  ```
- **Diagramas com Mermaid** sempre que houver arquitetura, pipeline, fluxo de dados ou ciclo de vida (renderizam nativamente no GitHub em dark e light mode!).
- **Tabelas Markdown** para comparar opções, comandos, parâmetros de CLI, requisitos de plataforma ou resultados.
- **Thumbnails de vídeo no YouTube** (tradição dos projetos do `bomrafinha`): sempre use imagem clicável local com legenda clara abaixo (`*Click the image to watch the video*` / `*Clique na imagem para assistir ao vídeo*` / `*Haz clic en la imagen para ver el video*`).

---

## 🧩 Adaptação por Tipo de Projeto

O padrão é modular. **Não force seções que não fazem sentido** — adapte conforme o arquétipo do repositório:

| Seção | Lib / Pacote (ex.: `FormatConverter`) | App Web / API (ex.: `IA_Ruby_Lab`) | CLI / Motor (ex.: `cfg-structure`, `escalonador`) | Acadêmico / UCS (ex.: `Rede-Neural-MLP`) | Visual / Jogo / Gráficos (ex.: `OpenGL`, `Fractais`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Hero + i18n + Badges `plastic` | ✅ | ✅ | ✅ | ✅ | ✅ |
| Demo / Screenshots / Vídeo | ✅ (ou vídeo) | ✅ (GIF/UI) | ✅ (saída CLI) | ✅ | ✅ (obrigatório!) |
| About & Key Features | ✅ | ✅ | ✅ | ✅ | ✅ |
| Quick Start (≤ 3 passos) | ✅ | ✅ | ✅ | ✅ | ✅ |
| Usage / API / CLI Examples | ✅ (métodos) | ✅ (rotas/env) | ✅ (flags/cenários) | ✅ | Controles/Teclas |
| Architecture / Mermaid | ✅ (ou Workgroup) | ✅ | ✅ | ✅ (modelo/algo) | Opcional |
| Tests / Validation | Opcional | ✅ | ✅ | ✅ | Opcional |
| Project Structure | ✅ | ✅ | ✅ | ✅ | ✅ |
| Academic Context (Curso/Prof/Grupo) | ❌ | ❌ | ✅ (se aplicável) | ✅ (obrigatório!) | ✅ (se aplicável) |
| Roadmap / TODO | ✅ | ✅ | Opcional | Opcional | Opcional |
| AI / IDE Support (`AGENTS.md`) | Se existir | Se existir | Se existir | Se existir | Se existir |
| Contributing + License + Author | ✅ | ✅ | ✅ | ✅ | ✅ |

---

## 📁 Estrutura Padronizada da Pasta `documentation/`

> [!IMPORTANT]
> **Criação Obrigatória + `.gitkeep`:**
> - Se a pasta `documentation/` **não existir** na raiz do projeto, **crie-a imediatamente**.
> - Crie **todas as subpastas padrão** listadas abaixo.
> - Preencha cada subpasta com a documentação correspondente gerada para o projeto.
> - **Toda subpasta que ficar vazia / sem utilidade no momento DEVE receber um arquivo `.gitkeep`** (vazio) para que a árvore de `documentation/` seja versionada no Git e permaneça 100% padronizada em todos os projetos.

### Árvore Oficial de `documentation/`

```text
documentation/
├── images/                        # Screenshots, GIFs, banners, logos, thumbnails de vídeo
│   └── .gitkeep                   # (Obrigatório se não houver imagens ainda)
├── diagrams/                      # Diagramas exportados (SVG/PNG), fontes (.drawio, .mmd), sitemaps, workgroups
│   └── .gitkeep
├── en/                            # Documentação aprofundada em Inglês (EN)
│   ├── setup_guide.md             # Instalação e configuração detalhada (Linux/Windows/WSL2/Docker)
│   ├── architecture.md            # Arquitetura, módulos, fluxo de dados e visão técnica
│   ├── usage_examples.md          # Exemplos avançados, receitas e casos de uso
│   ├── api_reference.md           # Referência de API, rotas, classes, métodos ou flags de CLI
│   ├── testing_guide.md           # Estratégia de testes, cobertura e como executar a suíte
│   ├── deployment_guide.md        # Deploy, CI/CD, containers e produção (quando aplicável)
│   ├── troubleshooting.md         # FAQ e solução de problemas comuns
│   └── .gitkeep                   # (Se não houver arquivos ainda)
├── pt-BR/                         # Espelho em Português do Brasil (PT-BR)
│   └── ...                        # Mesmos arquivos de en/ traduzidos (ou .gitkeep)
├── es/                            # Espelho em Español (ES)
│   └── ...                        # Mesmos arquivos de en/ traduzidos (ou .gitkeep)
├── adr/                           # Architecture Decision Records (0001-decisao.md, ...)
│   └── .gitkeep
└── academic/                      # (Apenas projetos acadêmicos) Enunciado original, relatório formal, PDFs/notas
    └── .gitkeep
```

### Escopo Completo: Documente Tudo o que o Projeto Precisar

Este padrão **não se limita ao `README`**. Como responsável pela documentação do repositório, o agente de IA **não só pode, como deve** analisar a complexidade do projeto e criar proativamente **todo documento técnico necessário**, por exemplo:

| Categoria | Documentos que podem/devem ser criados | Quando criar |
| :--- | :--- | :--- |
| **Setup & Ambiente** | `setup_guide.md` (Linux, Windows, macOS, WSL2, Docker, variáveis `.env`) | Sempre que a instalação passar de 2 comandos ou for multiplataforma |
| **Arquitetura & Design** | `architecture.md`, diagramas Mermaid/SVG, `workgroup` (Delphi) | Projetos com múltiplos módulos, camadas, serviços ou bancos |
| **Decisões Técnicas** | `adr/0001-*.md` (Architecture Decision Records) | Quando houver escolhas relevantes de stack, protocolo, banco ou algoritmo |
| **Referência Técnica** | `api_reference.md`, `cli_reference.md`, `database_schema.md` | APIs REST/GraphQL, libs/pacotes, CLIs ou projetos com BD |
| **Uso Avançado** | `usage_examples.md`, tutoriais passo a passo, cenários de teste | Bibliotecas, frameworks, simuladores e motores |
| **Qualidade & Operação** | `testing_guide.md`, `deployment_guide.md`, `performance.md`, `troubleshooting.md` | Apps em produção, sistemas críticos ou com suíte de testes |
| **Governança (raiz / `.github/`)** | `CONTRIBUTING.md`, `CHANGELOG.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, `llms.txt` | Projetos open-source ou de portfólio público |
| **Acadêmico (`academic/`)** | `original_specification.md`, `academic_report.md`, `slides/`, PDFs de referência | Exclusivamente trabalhos de faculdade/disciplina |

> [!TIP]
> Sempre linke **cada documento criado** na seção `📚 Documentation` dos 3 arquivos `README*.md`, usando caminhos relativos (ex.: `[documentation/en/setup_guide.md](documentation/en/setup_guide.md)`, `[documentation/pt-BR/setup_guide.md](documentation/pt-BR/setup_guide.md)`, `[documentation/es/setup_guide.md](documentation/es/setup_guide.md)`).
> Documentos acadêmicos originais em português (em `documentation/academic/`) não precisam ser traduzidos — basta referenciá-los com a nota `*(Original specification — Portuguese)*` / `*(Especificación original — Portugués)*`.

---

## 🧭 Padronização de Nomes de Seções (EN / PT-BR / ES)

Use esta tabela para garantir **consistência visual e estrutural** entre todos os repositórios e os 3 idiomas:

| Emoji | English (`README.md`) | Português (`README.pt-BR.md`) | Español (`README.es.md`) |
| :---: | :--- | :--- | :--- |
| 📌 | `Table of Contents` | `Sumário` | `Tabla de Contenidos` |
| 🎯 | `About` | `Sobre o Projeto` | `Acerca del Proyecto` |
| ✨ | `Key Features` | `Principais Funcionalidades` | `Características Principales` |
| 🎬 | `Demo & Screenshots` | `Demonstração e Capturas de Tela` | `Demostración y Capturas` |
| 🧰 | `Tech Stack` | `Tecnologias Utilizadas` | `Tecnologías Utilizadas` |
| 🧠 | `Architecture` | `Arquitetura` | `Arquitectura` |
| 🚀 | `Quick Start` | `Início Rápido` | `Inicio Rápido` |
| 💡 | `Usage & Examples` | `Uso e Exemplos` | `Uso y Ejemplos` |
| 🧪 | `Tests` | `Testes` | `Pruebas` |
| 📁 | `Project Structure` | `Estrutura do Projeto` | `Estructura del Proyecto` |
| 📚 | `Documentation` | `Documentação` | `Documentación` |
| 🤖 | `AI Agent & IDE Support` | `Suporte a Agentes de IA e IDEs` | `Soporte para Agentes de IA e IDEs` |
| 🗺️ | `Roadmap` | `Roadmap` | `Hoja de Ruta` |
| 🤝 | `Contributing` | `Como Contribuir` | `Cómo Contribuir` |
| 🎓 | `Academic Context` | `Contexto Acadêmico` | `Contexto Académico` |
| 👤 | `Author & Credits` | `Autoria e Créditos` | `Autoría y Créditos` |
| 📄 | `License` | `Licença` | `Licencia` |

---

## 📋 Templates Completos Prontos para Uso

> Ao usar os templates abaixo, **remova seções que não se aplicam ao projeto** (consulte a [Matriz de Adaptação](#-adaptação-por-tipo-de-projeto)), **remova todos os comentários `<!-- ... -->` de instrução** e **substitua todos os placeholders `<...>` por dados reais do repositório**.

### Template 1: `README.md` (English — Padrão Principal)

````markdown
<p align="center">
  <img src="https://img.shields.io/badge/Language-English%20(Current)-0052CC?style=plastic" alt="English" />
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>

<!-- Optional logo/banner (include ONLY if the file exists in the repo)
<p align="center">
  <img src="documentation/images/banner.png" alt="<PROJECT_NAME> Banner" width="680" />
</p>
-->

<h1 align="center"><PROJECT_NAME></h1>

<p align="center">
  <strong><ONE_SENTENCE_VALUE_PROPOSITION></strong><br />
  <SHORT_SECOND_LINE_WHO_IT_IS_FOR_OR_KEY_BENEFIT>
</p>

<!-- Row 1: Release, Activity, Community & License (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/<REPO>/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/<REPO>?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/commits/<BRANCH>">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/<REPO>?style=plastic&color=blue" alt="Last Commit" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/<REPO>?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/<REPO>?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/<REPO>?style=plastic&color=lightgrey" alt="License" />
  </a>
</p>

<!-- Row 2: Tech Stack & Supported Platforms (style=plastic) -->
<p align="center">
  <!-- Replace with the exact badges from Section 4 -->
  <img src="https://img.shields.io/badge/<TECH>-<COLOR>?style=plastic&logo=<LOGO>&logoColor=white" alt="<TECH>" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> ·
  <a href="#-usage--examples">Usage</a> ·
  <a href="#-documentation">Documentation</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Report Bug</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Request Feature</a>
</p>

---

<!-- Optional Hero Demo / Screenshot / Video Thumbnail
<p align="center">
  <img src="documentation/images/demo.gif" alt="<PROJECT_NAME> Demo" width="760" />
</p>
-->

## 📌 Table of Contents

- [About](#-about)
- [Key Features](#-key-features)
- [Architecture](#-architecture)
- [Quick Start](#-quick-start)
- [Usage & Examples](#-usage--examples)
- [Tests](#-tests)
- [Project Structure](#-project-structure)
- [Documentation](#-documentation)
- [Roadmap](#-roadmap)
- [Contributing](#-contributing)
- [Author & Credits](#-author--credits)
- [License](#-license)

---

## 🎯 About

<CONCISE_PARAGRAPH_1: Problem statement and why this project exists (max 4 lines).>

<CONCISE_PARAGRAPH_2: What the project delivers and how it solves the problem (max 4 lines).>

---

## ✨ Key Features

- **<Feature 1>:** Brief, concrete benefit.
- **<Feature 2>:** Brief, concrete benefit.
- **<Feature 3>:** Brief, concrete benefit.
- **Cross-Platform:** Runs on <PLATFORMS>.

---

## 🎬 Demo & Screenshots

<!-- Remove this section if there are no visuals yet; add a YouTube thumbnail if available -->
<p align="center">
  <a href="<YOUTUBE_URL>">
    <img src="documentation/images/video-thumb.png" alt="Watch demo video" width="600" />
  </a><br />
  <em>Click the image to watch the demo video.</em>
</p>

---

## 🧠 Architecture

```mermaid
flowchart LR
    Input["Input / Request"] --> Core["Core Engine"]
    Core --> Output["Output / UI"]
```

---

## 🚀 Quick Start

### Prerequisites

- <PREREQUISITE_1> (e.g., `ruby >= 3.4` / `gcc` / `Delphi 10.3+`)
- <PREREQUISITE_2>

### Installation & Run

```bash
# 1. Clone the repository
git clone https://github.com/bomrafinha/<REPO>.git
cd <REPO>

# 2. Build / install dependencies
<BUILD_OR_INSTALL_COMMAND>

# 3. Run
<RUN_COMMAND>
```

> [!TIP]
> For detailed platform-specific setup (Linux / Windows / WSL2), see [documentation/en/setup_guide.md](documentation/en/setup_guide.md).

---

## 💡 Usage & Examples

```bash
<EXAMPLE_COMMAND_OR_SNIPPET>
```

<details>
<summary><b>CLI Options / Advanced Parameters</b></summary>

| Flag / Parameter | Description | Default |
| :--- | :--- | :--- |
| `<flag>` | `<description>` | `<default>` |

</details>

---

## 🧪 Tests

```bash
<TEST_COMMAND>
```

---

## 📁 Project Structure

```text
<REPO>/
├── src/                  # Source code
├── tests/                # Automated tests
├── documentation/        # Detailed guides, specs, and images
├── LICENSE               # Project license
├── README.md             # English documentation (primary)
├── README.pt-BR.md       # Portuguese documentation
└── README.es.md          # Spanish documentation
```

---

## 📚 Documentation

- [`documentation/en/setup_guide.md`](documentation/en/setup_guide.md) — Detailed installation and environment setup.
- [`documentation/en/architecture.md`](documentation/en/architecture.md) — Technical architecture and design decisions.

---

## 🤖 AI Agent & IDE Support

<!-- Include ONLY if AGENTS.md / .agents/ / .github/copilot-instructions.md exist -->
- [`AGENTS.md`](AGENTS.md) — Universal instructions for AI coding agents.
- [`.github/copilot-instructions.md`](.github/copilot-instructions.md) — GitHub Copilot & VS Code context.

---

## 🗺️ Roadmap

- [x] Initial working version
- [ ] <NEXT_MILESTONE>

See the [open issues](https://github.com/bomrafinha/<REPO>/issues) for a full list of proposed features and known issues.

---

## 🤝 Contributing

Contributions are welcome!

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/my-feature`).
3. Commit your changes (`git commit -m "feat: add my feature"`).
4. Push to the branch (`git push origin feature/my-feature`).
5. Open a Pull Request.

> [!NOTE]
> Use GitHub issue labels (`bug`, `enhancement`, `feature`, `documentation`) and reference resolved issues in commits (e.g., `Fixes #12`).

---

## 🎓 Academic Context

<!-- Include ONLY for university/course projects -->
- **Institution:** Universidade de Caxias do Sul (UCS)
- **Course:** <COURSE_NAME>
- **Professor:** <PROFESSOR_NAME>
- **Authors:** <TEAM_MEMBERS>

---

## 👤 Author & Credits

Developed by **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 License

Distributed under the <LICENSE_NAME> License. See [`LICENSE`](./LICENSE) for details.
````

---

### Template 2: `README.pt-BR.md` (Português do Brasil)

````markdown
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <img src="https://img.shields.io/badge/Idioma-Portugu%C3%AAs%20(Atual)-009C3B?style=plastic" alt="Português (Brasil)" />
  <a href="README.es.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ES-AA151B?style=plastic" alt="Español" /></a>
</p>

<h1 align="center"><NOME_DO_PROJETO></h1>

<p align="center">
  <strong><PROPOSTA_DE_VALOR_EM_UMA_FRASE></strong><br />
  <SEGUNDA_LINHA_CURTA_PUBLICO_ALVO_OU_BENEFICIO>
</p>

<!-- Linha 1: Release, Atividade, Comunidade e Licença (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/<REPO>/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/<REPO>?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/commits/<BRANCH>">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/<REPO>?style=plastic&color=blue" alt="Último Commit" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/<REPO>?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/<REPO>?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/<REPO>?style=plastic&color=lightgrey" alt="Licença" />
  </a>
</p>

<!-- Linha 2: Stack e Plataformas (style=plastic) -->
<p align="center">
  <img src="https://img.shields.io/badge/<TECH>-<COLOR>?style=plastic&logo=<LOGO>&logoColor=white" alt="<TECH>" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
</p>

<p align="center">
  <a href="#-início-rápido">Início Rápido</a> ·
  <a href="#-uso-e-exemplos">Uso</a> ·
  <a href="#-documentação">Documentação</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Reportar Bug</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Sugerir Melhoria</a>
</p>

---

## 📌 Sumário

- [Sobre o Projeto](#-sobre-o-projeto)
- [Principais Funcionalidades](#-principais-funcionalidades)
- [Arquitetura](#-arquitetura)
- [Início Rápido](#-início-rápido)
- [Uso e Exemplos](#-uso-e-exemplos)
- [Testes](#-testes)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Documentação](#-documentação)
- [Roadmap](#-roadmap)
- [Como Contribuir](#-como-contribuir)
- [Autoria e Créditos](#-autoria-e-créditos)
- [Licença](#-licença)

---

## 🎯 Sobre o Projeto

<PARAGRAFO_CURTO_1: Problema e motivação (máx. 4 linhas).>

<PARAGRAFO_CURTO_2: O que o projeto entrega e como resolve o problema (máx. 4 linhas).>

---

## ✨ Principais Funcionalidades

- **<Funcionalidade 1>:** Benefício direto e objetivo.
- **<Funcionalidade 2>:** Benefício direto e objetivo.
- **<Funcionalidade 3>:** Benefício direto e objetivo.
- **Multiplataforma:** Compatível com <PLATAFORMAS>.

---

## 🧠 Arquitetura

```mermaid
flowchart LR
    Entrada["Entrada / Requisição"] --> Core["Motor Principal"]
    Core --> Saida["Saída / Interface"]
```

---

## 🚀 Início Rápido

### Pré-requisitos

- <PRE_REQUISITO_1>
- <PRE_REQUISITO_2>

### Instalação e Execução

```bash
# 1. Clone o repositório
git clone https://github.com/bomrafinha/<REPO>.git
cd <REPO>

# 2. Compile / instale as dependências
<COMANDO_BUILD_OU_INSTALL>

# 3. Execute
<COMANDO_RUN>
```

> [!TIP]
> Para um guia detalhado por sistema operacional (Linux / Windows / WSL2), consulte [documentation/pt-BR/setup_guide.md](documentation/pt-BR/setup_guide.md).

---

## 💡 Uso e Exemplos

```bash
<COMANDO_EXEMPLO>
```

<details>
<summary><b>Opções de CLI / Parâmetros Avançados</b></summary>

| Flag / Parâmetro | Descrição | Padrão |
| :--- | :--- | :--- |
| `<flag>` | `<descrição>` | `<padrão>` |

</details>

---

## 🧪 Testes

```bash
<COMANDO_TESTES>
```

---

## 📁 Estrutura do Projeto

```text
<REPO>/
├── src/                  # Código-fonte
├── tests/                # Testes automatizados
├── documentation/        # Guias detalhados, especificações e imagens
├── LICENSE               # Licença do projeto
├── README.md             # Documentação em inglês (principal)
├── README.pt-BR.md       # Documentação em português (Brasil)
└── README.es.md          # Documentação em espanhol
```

---

## 📚 Documentação

- [`documentation/pt-BR/setup_guide.md`](documentation/pt-BR/setup_guide.md) — Instalação e configuração detalhada do ambiente.
- [`documentation/pt-BR/architecture.md`](documentation/pt-BR/architecture.md) — Arquitetura técnica e decisões de projeto.

---

## 🗺️ Roadmap

- [x] Versão inicial funcional
- [ ] <PROXIMO_MARCO>

Veja as [issues abertas](https://github.com/bomrafinha/<REPO>/issues) para a lista completa de melhorias propostas e problemas conhecidos.

---

## 🤝 Como Contribuir

Contribuições são muito bem-vindas!

1. Faça um fork do repositório.
2. Crie uma branch para sua alteração (`git checkout -b feature/minha-feature`).
3. Faça o commit (`git commit -m "feat: adiciona minha feature"`).
4. Envie para sua branch (`git push origin feature/minha-feature`).
5. Abra um Pull Request.

> [!NOTE]
> Utilize labels nas issues (`bug`, `enhancement`, `feature`, `documentation`) e referencie issues resolvidas nos commits (ex.: `Fixes #12`).

---

## 👤 Autoria e Créditos

Desenvolvido por **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 Licença

Distribuído sob a licença <NOME_DA_LICENCA>. Veja [`LICENSE`](./LICENSE) para mais detalhes.
````

---

### Template 3: `README.es.md` (Español)

````markdown
<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/English-EN-0052CC?style=plastic" alt="English" /></a>
  <a href="README.pt-BR.md"><img src="https://img.shields.io/badge/Portugu%C3%AAs-Brasil-009C3B?style=plastic" alt="Português (Brasil)" /></a>
  <img src="https://img.shields.io/badge/Idioma-Espa%C3%B1ol%20(Actual)-AA151B?style=plastic" alt="Español" />
</p>

<h1 align="center"><NOMBRE_DEL_PROYECTO></h1>

<p align="center">
  <strong><PROPUESTA_DE_VALOR_EN_UNA_FRASE></strong><br />
  <SEGUNDA_LINEA_CORTA_PUBLICO_OBJETIVO_O_BENEFICIO>
</p>

<!-- Línea 1: Release, Actividad, Comunidad y Licencia (style=plastic) -->
<p align="center">
  <a href="https://github.com/bomrafinha/<REPO>/releases">
    <img src="https://img.shields.io/github/v/release/bomrafinha/<REPO>?style=plastic&color=brightgreen" alt="Release" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/commits/<BRANCH>">
    <img src="https://img.shields.io/github/last-commit/bomrafinha/<REPO>?style=plastic&color=blue" alt="Último Commit" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/stargazers">
    <img src="https://img.shields.io/github/stars/bomrafinha/<REPO>?style=plastic&color=yellow" alt="Stars" />
  </a>
  <a href="https://github.com/bomrafinha/<REPO>/issues">
    <img src="https://img.shields.io/github/issues/bomrafinha/<REPO>?style=plastic&color=orange" alt="Issues" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/github/license/bomrafinha/<REPO>?style=plastic&color=lightgrey" alt="Licencia" />
  </a>
</p>

<!-- Línea 2: Stack y Plataformas (style=plastic) -->
<p align="center">
  <img src="https://img.shields.io/badge/<TECH>-<COLOR>?style=plastic&logo=<LOGO>&logoColor=white" alt="<TECH>" />
  <img src="https://img.shields.io/badge/Windows-0078D6?style=plastic" alt="Windows" />
  <img src="https://img.shields.io/badge/Linux-FCC624?style=plastic&logo=linux&logoColor=black" alt="Linux" />
</p>

<p align="center">
  <a href="#-inicio-rápido">Inicio Rápido</a> ·
  <a href="#-uso-y-ejemplos">Uso</a> ·
  <a href="#-documentación">Documentación</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Reportar Error</a> ·
  <a href="https://github.com/bomrafinha/<REPO>/issues">Solicitar Función</a>
</p>

---

## 📌 Tabla de Contenidos

- [Acerca del Proyecto](#-acerca-del-proyecto)
- [Características Principales](#-características-principales)
- [Arquitectura](#-arquitectura)
- [Inicio Rápido](#-inicio-rápido)
- [Uso y Ejemplos](#-uso-y-ejemplos)
- [Pruebas](#-pruebas)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Documentación](#-documentación)
- [Hoja de Ruta](#-hoja-de-ruta)
- [Cómo Contribuir](#-cómo-contribuir)
- [Autoría y Créditos](#-autoría-y-créditos)
- [Licencia](#-licencia)

---

## 🎯 Acerca del Proyecto

<PARRAFO_CORTO_1: Problema y motivación (máx. 4 líneas).>

<PARRAFO_CORTO_2: Qué ofrece el proyecto y cómo resuelve el problema (máx. 4 líneas).>

---

## ✨ Características Principales

- **<Característica 1>:** Beneficio directo y concreto.
- **<Característica 2>:** Beneficio directo y concreto.
- **<Característica 3>:** Beneficio directo y concreto.
- **Multiplataforma:** Compatible con <PLATAFORMAS>.

---

## 🧠 Arquitectura

```mermaid
flowchart LR
    Entrada["Entrada / Solicitud"] --> Core["Motor Principal"]
    Core --> Salida["Salida / Interfaz"]
```

---

## 🚀 Inicio Rápido

### Prerrequisitos

- <PRERREQUISITO_1>
- <PRERREQUISITO_2>

### Instalación y Ejecución

```bash
# 1. Clona el repositorio
git clone https://github.com/bomrafinha/<REPO>.git
cd <REPO>

# 2. Compila / instala las dependencias
<COMANDO_BUILD_O_INSTALL>

# 3. Ejecuta
<COMANDO_RUN>
```

> [!TIP]
> Para una guía detallada por sistema operativo (Linux / Windows / WSL2), consulta [documentation/es/setup_guide.md](documentation/es/setup_guide.md).

---

## 💡 Uso y Ejemplos

```bash
<COMANDO_EJEMPLO>
```

<details>
<summary><b>Opciones de CLI / Parámetros Avanzados</b></summary>

| Flag / Parámetro | Descripción | Predeterminado |
| :--- | :--- | :--- |
| `<flag>` | `<descripción>` | `<predeterminado>` |

</details>

---

## 🧪 Pruebas

```bash
<COMANDO_PRUEBAS>
```

---

## 📁 Estructura del Proyecto

```text
<REPO>/
├── src/                  # Código fuente
├── tests/                # Pruebas automatizadas
├── documentation/        # Guías detalladas, especificaciones e imágenes
├── LICENSE               # Licencia del proyecto
├── README.md             # Documentación en inglés (principal)
├── README.pt-BR.md       # Documentación en portugués (Brasil)
└── README.es.md          # Documentación en español
```

---

## 📚 Documentación

- [`documentation/es/setup_guide.md`](documentation/es/setup_guide.md) — Instalación y configuración detallada del entorno.
- [`documentation/es/architecture.md`](documentation/es/architecture.md) — Arquitectura técnica y decisiones de diseño.

---

## 🗺️ Hoja de Ruta

- [x] Versión inicial funcional
- [ ] <PROXIMO_HITO>

Consulta los [issues abiertos](https://github.com/bomrafinha/<REPO>/issues) para ver la lista completa de mejoras propuestas y problemas conocidos.

---

## 🤝 Cómo Contribuir

¡Las contribuciones son bienvenidas!

1. Haz un fork del repositorio.
2. Crea una rama para tu cambio (`git checkout -b feature/mi-funcion`).
3. Haz commit de tus cambios (`git commit -m "feat: agrega mi función"`).
4. Sube los cambios (`git push origin feature/mi-funcion`).
5. Abre un Pull Request.

> [!NOTE]
> Usa etiquetas en los issues (`bug`, `enhancement`, `feature`, `documentation`) y referencia los issues resueltos en los commits (ej.: `Fixes #12`).

---

## 👤 Autoría y Créditos

Desarrollado por **Rafael Rossa (`@bomrafinha`)**.

<p align="center">
  <a href="https://github.com/bomrafinha"><img src="https://img.shields.io/badge/GitHub-%23121011?style=plastic&logo=github&logoColor=white" alt="GitHub" /></a>
  <a href="https://www.linkedin.com/in/bomrafinha/"><img src="https://img.shields.io/badge/LinkedIn-%230077B5?style=plastic" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/bomrafinha"><img src="https://img.shields.io/badge/YouTube-%23FF0000?style=plastic&logo=youtube&logoColor=white" alt="YouTube" /></a>
  <a href="https://www.bomrafinha.dev"><img src="https://img.shields.io/badge/Blog-%23000000?style=plastic&logo=blogger&logoColor=white" alt="Blog" /></a>
</p>

---

## 📄 Licencia

Distribuido bajo la licencia <NOMBRE_DE_LA_LICENCIA>. Consulta [`LICENSE`](./LICENSE) para más detalles.
````

---

## 🤖 Template para `CONTRIBUTING.md` e Arquivos de IA

Quando o repositório crescer, separe as instruções de contribuição em `CONTRIBUTING.md` (mantendo o `README` enxuto) e, se o usuário usar agentes de IA no projeto, referencie no `AGENTS.md` / `GEMINI.md` / `.github/copilot-instructions.md`:

```markdown
## Documentação
Sempre siga o padrão definido em `../PADRAO_DOCUMENTACAO.md` (ou na raiz de `E:\Projetos`):
- Idiomas obrigatórios: `README.md` (EN), `README.pt-BR.md` (PT-BR), `README.es.md` (ES).
- Badges exclusivamente no estilo `style=plastic`.
- Links internos sempre relativos (nunca `file:///`).
- Manter paridade entre os 3 idiomas ao alterar funcionalidades, comandos ou estrutura.
```

---

## 🚀 Recursos Modernos, Tecnológicos e Personal Branding

Estes recursos elevam o repositório do nível "projeto funcional" para **vitrine profissional de engenharia de software**, atraindo recrutadores, estrelas, colaboradores e visibilidade internacional para **@bomrafinha**.

> [!IMPORTANT]
> **Equilíbrio é elegância:** use apenas os recursos que agregam valor real ao repositório. Não adicione widgets quebrados ou estatísticas vazias (ex.: não inclua `Star History` em repo com 0 stars ou badge de `Codespaces` sem `.devcontainer`).

### 1. Subtítulo Animado (`readme-typing-svg`) — Opcional no Hero

Ideal para o `README` do perfil (`bomrafinha/bomrafinha`) ou projetos-vitrine principais:

```html
<p align="center">
  <img
    src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=500&size=20&pause=1200&color=2F81F7&center=true&vCenter=true&width=650&lines=Fast+%26+modular+architecture;Cross-platform+Linux+%26+Windows;Built+with+clean+code+%26+AI-native+docs"
    alt="Typing SVG"
  />
</p>
```

### 2. Badges Modernas de Engenharia e DX (`style=plastic`)

Adicione apenas as que forem **verdadeiras** no repositório:

```markdown
<!-- Experiência do Desenvolvedor (DX) e Deploy -->
![Open in Codespaces](https://img.shields.io/badge/Open%20in-GitHub%20Codespaces-181717?style=plastic&logo=github&logoColor=white)
![Live Demo](https://img.shields.io/badge/Live%20Demo-Online-brightgreen?style=plastic&logo=vercel&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=plastic&logo=docker&logoColor=white)
![Devcontainer](https://img.shields.io/badge/Devcontainer-Supported-007ACC?style=plastic&logo=visualstudiocode&logoColor=white)

<!-- Qualidade, Padrões e Governança -->
![CI Status](https://img.shields.io/github/actions/workflow/status/bomrafinha/<REPO>/ci.yml?style=plastic&logo=githubactions&logoColor=white&label=CI)
![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-FE5196?style=plastic&logo=conventionalcommits&logoColor=white)
![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen?style=plastic&logo=github&logoColor=white)
![llms.txt](https://img.shields.io/badge/AI%20Ready-llms.txt-8E75B2?style=plastic&logo=google-gemini&logoColor=white)
![Docs](https://img.shields.io/badge/Docs-Online-009688?style=plastic&logo=readthedocs&logoColor=white)
```

### 3. Documentação AI-Native (`llms.txt` + `AGENTS.md`)

Posicione seus projetos na vanguarda da engenharia assistida por IA:

- **`AGENTS.md`**: guia universal para agentes (Antigravity, Claude Code, Codex, Cursor).
- **`GEMINI.md`** e **`.agents/`**: regras e skills específicas para o ecossistema Google Antigravity.
- **`.github/copilot-instructions.md`**: instruções contextuais para GitHub Copilot no VS Code.
- **`llms.txt`** *(opcional, na raiz)*: índice conciso em Markdown listando os principais arquivos, comandos e arquitetura do projeto para que qualquer LLM entenda o repositório com 1 única leitura.

Modelo mínimo de `llms.txt`:
```markdown
# <PROJECT_NAME>

> <ONE_SENTENCE_DESCRIPTION>

## Documentation
- [README (EN)](README.md): Overview, quick start, and usage.
- [README (PT-BR)](README.pt-BR.md): Portuguese documentation.
- [README (ES)](README.es.md): Spanish documentation.
- [Architecture](documentation/en/architecture.md): Technical architecture and modules.

## Key Commands
- Build: `<BUILD_COMMAND>`
- Run: `<RUN_COMMAND>`
- Test: `<TEST_COMMAND>`
```

### 4. Star History Chart (Dark/Light Mode Automático)

Para projetos com tração/estrelas, adicione ao final do README (antes de `License`):

```html
## ⭐ Star History

<a href="https://star-history.com/#bomrafinha/<REPO>&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=bomrafinha/<REPO>&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=bomrafinha/<REPO>&type=Date" />
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=bomrafinha/<REPO>&type=Date" width="100%" />
  </picture>
</a>
```

### 5. Gráfico de Contribuidores (`contrib.rocks`)

Para projetos com 2+ contribuidores (ou trabalhos em grupo da UCS):

```html
## 👥 Contributors

<a href="https://github.com/bomrafinha/<REPO>/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=bomrafinha/<REPO>" alt="Contributors" />
</a>
```

### 6. Arquivos Profissionais de Saúde da Comunidade (`.github/`)

Para repositórios open-source principais, inclua:

- **`CHANGELOG.md`** — seguindo [Keep a Changelog](https://keepachangelog.com/) + [Conventional Commits](https://www.conventionalcommits.org/).
- **`SECURITY.md`** — instruções de reporte responsável de vulnerabilidades.
- **`CODE_OF_CONDUCT.md`** — padrão Contributor Covenant.
- **`.github/ISSUE_TEMPLATE/`** — formulários YAML (`bug_report.yml`, `feature_request.yml`).
- **`.github/PULL_REQUEST_TEMPLATE.md`** — checklist curto de testes e atualização dos 3 READMEs.
- **`.github/dependabot.yml`** — atualização automática de dependências (Ruby/npm/Actions/Docker).
- **`.devcontainer/devcontainer.json`** — permite abrir e rodar o projeto em 1 clique no **GitHub Codespaces** ou **VS Code Dev Containers**.

### 7. Automação de Qualidade da Documentação (GitHub Actions)

Workflow enxuto opcional em `.github/workflows/docs-check.yml` para validar automaticamente links quebrados a cada Push/PR:

```yaml
name: Docs Check

on:
  push:
    paths: ["**/*.md"]
  pull_request:
    paths: ["**/*.md"]

jobs:
  link-check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: lycheeverse/lychee-action@v2
        with:
          args: --verbose --no-progress "**/*.md"
          fail: true
```

### 8. Docs-as-Code (Quando o Projeto Crescer)

Quando `documentation/` ultrapassar ~10 páginas, publique um site moderno gratuito no **GitHub Pages** usando:
- **VitePress** ou **Astro Starlight** (ultrarrápidos, ótimos para projetos JS/TS, APIs e portfólio);
- **MkDocs Material** (excelente para projetos Python, C/C++, Pascal, acadêmicos e engenharia — suporte nativo a i18n, busca e Mermaid).

### 9. Funil de Promoção Pessoal (`@bomrafinha`)

Todo repositório público deve funcionar como porta de entrada para o seu portfólio:

- **No rodapé (`Author & Credits`)**, mantenha as badges clicáveis `style=plastic` para **GitHub**, **LinkedIn**, **YouTube** e **Blog (`bomrafinha.dev`)**.
- **Quando houver vídeo ou artigo técnico**, destaque logo na seção `Demo` ou `Documentation` (ex.: `🎥 Watch the technical walkthrough on YouTube` / `📝 Read the deep-dive article on bomrafinha.dev`).
- **Cross-promotion discreta opcional** (em `<details>` para não distrair do projeto):
  ```markdown
  <details>
  <summary><b>More projects by @bomrafinha</b></summary>

  - [FormatConverter](https://github.com/bomrafinha/FormatConverter) — JSON/XML format converter package for Delphi.
  - [Rede-Neural-MLP](https://github.com/bomrafinha/Rede-Neural-MLP) — Multi-Layer Perceptron neural network built from scratch in Ruby.
  - [escalonador-de-transacoes](https://github.com/bomrafinha/escalonador-de-transacoes) — Strict 2PL transaction scheduler simulator in Object Pascal.

  </details>
  ```
- **Widgets de Estatísticas (`github-readme-stats`, `github-readme-streak-stats`, `github-profile-trophy`)**: use **apenas no README do perfil (`bomrafinha/bomrafinha`)**, nunca repetidos dentro de cada repositório.

---

## 💻 Guia Multiplataforma para o Agente (Windows & Linux)

Como os repositórios de `@bomrafinha` alternam entre **Windows** e **Linux**, o agente **nunca deve depender de uma ferramenta exclusiva de um único SO**. Detecte o ambiente atual e escolha o comando equivalente (ou use diretamente as ferramentas nativas de arquivo/busca da própria IDE).

| Tarefa | Linux / macOS / WSL / Git Bash (`bash`) | Windows (`PowerShell`) |
| :--- | :--- | :--- |
| **Branch atual e remote** | `git branch --show-current; git remote -v` | `git branch --show-current; git remote -v` |
| **Criar `documentation/` e subpastas + `.gitkeep`** | `for d in images diagrams en pt-BR es adr academic; do mkdir -p "documentation/$d"; [ -z "$(ls -A "documentation/$d")" ] && touch "documentation/$d/.gitkeep"; done` | `'images','diagrams','en','pt-BR','es','adr','academic' \| ForEach-Object { $p = "documentation/$_"; New-Item -ItemType Directory -Force -Path $p \| Out-Null; if (-not (Get-ChildItem -Force $p)) { New-Item -ItemType File -Path "$p/.gitkeep" \| Out-Null } }` |
| **Checar visibilidade (`public`/`private`)** | `gh repo view --json visibility,isPrivate` ou `curl -fsS https://api.github.com/repos/bomrafinha/<REPO>` | `gh repo view --json visibility,isPrivate` ou `Invoke-RestMethod https://api.github.com/repos/bomrafinha/<REPO>` |
| **Caçar links proibidos (`file:///`, `C:\`, `E:\`, `/home/`)** | `grep -rnE "file:///\|/home/\|[A-Z]:\\\\" README*.md documentation/` | `Select-String -Path README*.md, documentation\**\*.md -Pattern "file:///|/home/|[A-Z]:\\" -ErrorAction SilentlyContinue` |
| **Caçar placeholders esquecidos** | `grep -rnE "<REPO>\|<BRANCH>\|<PROJECT_NAME>" README*.md` | `Select-String -Path README*.md -Pattern "<REPO>|<BRANCH>|<PROJECT_NAME>"` |

### Regras de Portabilidade ao Gerar Documentação

- **Caminhos em Markdown:** sempre use `/` (ex.: `documentation/images/demo.png`), **nunca** `\`.
- **Encoding:** sempre salve todos os arquivos `.md` em **UTF-8 sem BOM** (com preferência por quebras de linha **LF**, via `.gitattributes` quando disponível).
- **Comandos de uso no README:** se o projeto rodar em Windows e Linux, **documente os dois** (ex.: `run.cmd` e `./run.sh`, ou blocos separados para `bash` e `powershell`/`cmd`).
- **Fallback sem rede/CLI:** se `gh`, `curl` ou acesso à internet não estiverem disponíveis no ambiente do agente, não trave — assuma o modo seguro para badges (estáticas `style=plastic`) e informe o usuário no resumo final.

---

## 🎬 Captura Automatizada de Prints e Vídeos (Web, Terminal e Desktop)

Sempre que for viável no ambiente atual, o agente **deve capturar evidências visuais reais** do projeto funcionando (e/ou de sua instalação e uso) e integrá-las à documentação em `documentation/images/`.

### Fluxo Obrigatório em 5 Etapas

1. **Detectar o SO e o ambiente gráfico:**
   - Identificar se está em **Windows** ou **Linux** (`X11`, `Wayland` ou `headless`/sem display).
   - Identificar o tipo do projeto (**Web**, **Terminal/CLI** ou **Desktop/GUI**).
2. **Verificar se as ferramentas necessárias estão instaladas** (veja a tabela abaixo).
3. **Instalar e configurar o que faltar** (adequado ao propósito do projeto):
   - Use o gerenciador disponível no sistema (`winget`, `choco`, `scoop`, `npm`, `pip` no Windows; `apt`, `dnf`, `pacman`, `npm`, `pip` no Linux).
   - Se a instalação exigir permissão administrativa/`sudo` indisponível ou falhar por falta de rede, **não trave** — use a melhor alternativa disponível e relate claramente no resumo final.
4. **Executar o projeto, capturar, otimizar e documentar:**
   - Opere o projeto nos fluxos principais (instalação, tela inicial, uso principal, saída esperada, testes).
   - Salve **todas as imagens e vídeos finais** em `documentation/images/` (nomes descritivos em `kebab-case`, ex.: `demo.gif`, `install-flow.gif`, `home-screen.png`, `cli-output.png`).
   - Converta vídeos brutos em `.gif` leve (com `ffmpeg`) ou `.mp4` compacto e **adicione/referencie nos 3 READMEs** (`README.md`, `README.pt-BR.md`, `README.es.md`) e nos guias de `documentation/`.
   - Remova arquivos temporários intermediários (`.cast`, gravações brutas `.raw`, scripts `.tape` descartáveis).
5. **Encerrar todas as ferramentas e processos abertos (OBRIGATÓRIO):**
   - Ao finalizar, **verifique ativamente** se algum servidor local (`dev server`, Rails, Node, Python, etc.), navegador/Chromium, gravador (`ffmpeg`, `wf-recorder`), display virtual (`Xvfb`) ou janela/executável do projeto ficou aberto.
   - **Encerre todos os processos iniciados durante a captura** antes de concluir a tarefa.

### Ferramentas por Tipo de Projeto e Sistema Operacional

| Tipo | Ferramenta Principal | Verificar | Instalar (Linux) | Instalar (Windows) |
| :--- | :--- | :--- | :--- | :--- |
| **Web** | **Playwright** *(screenshots `.png` + vídeos `.webm`)* ou Browser subagent / Chrome DevTools MCP | `npx playwright --version` | `npm i -D playwright && npx playwright install chromium` | `npm i -D playwright; npx playwright install chromium` |
| **Terminal / CLI** | **[VHS](https://github.com/charmbracelet/vhs)** *(gera `.gif`/`.mp4` de terminal)* | `vhs --version` | Pacote oficial / `brew install vhs` / `go install github.com/charmbracelet/vhs@latest` | `winget install charmbracelet.vhs` ou `scoop install vhs` |
| **Terminal (Alt.)** | `asciinema` + `agg` ou `termshot` | `asciinema --version` | `apt install asciinema` / `dnf install asciinema` | Preferir **VHS** ou usar dentro do WSL2 |
| **Desktop / Vídeo** | **`ffmpeg`** *(converte, otimiza e grava tela/janela)* | `ffmpeg -version` | `sudo apt install ffmpeg` / `sudo dnf install ffmpeg` | `winget install Gyan.FFmpeg` |
| **Desktop / Print (Linux X11)** | `scrot` ou `maim` + `xdotool` *(automação)* | `which scrot xdotool` | `sudo apt install scrot xdotool` | — |
| **Desktop / Print (Linux Wayland)** | `grim` + `wf-recorder` | `which grim wf-recorder` | `sudo apt install grim wf-recorder` | — |
| **Desktop Headless (Linux)** | `Xvfb` *(display virtual)* | `which Xvfb` | `sudo apt install xvfb` | — |
| **Desktop / Automação (Win/Linux)** | Python `mss` + `pyautogui` *(ou `pywinauto` no Win)* | `python3 -c "import mss, pyautogui"` | `pip install mss pyautogui pillow` | `pip install mss pyautogui pillow pywinauto` |

> [!TIP]
> **Para projetos Web**, prefira o **Browser subagent** nativo (quando estiver no Antigravity) ou **Playwright** (tanto no Antigravity quanto no VS Code Copilot) — é o método mais rápido, confiável e funciona sem precisar mover o mouse físico do usuário.  
> **Para projetos de Terminal/CLI**, prefira **VHS** — o arquivo `.tape` gera GIFs nítidos, leves e com aparência profissional.

### Otimização de Vídeo para GIF Leve (`ffmpeg`)

Sempre otimize GIFs antes de salvar no repositório para não inflar o tamanho do Git:

```bash
# Gera GIF otimizado (10 fps, 800px de largura, paleta adaptativa)
ffmpeg -i demo_raw.mp4 -vf "fps=10,scale=800:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -loop 0 documentation/images/demo.gif
```

### Verificação e Encerramento de Processos ao Finalizar

```bash
# Linux / WSL / Git Bash — listar possíveis processos abertos pelo agente
ps aux | grep -E "ffmpeg|wf-recorder|Xvfb|chromium|chrome|playwright|rails|vite|node|python" | grep -v grep

# Encerrar processo específico (use o PID exato que VOCÊ iniciou)
kill <PID>
```

```powershell
# Windows (PowerShell) — listar possíveis processos abertos pelo agente
Get-Process ffmpeg, chrome, chromium, msedge, node, ruby, python -ErrorAction SilentlyContinue | Select-Object Name, Id, MainWindowTitle

# Encerrar processo específico (use o PID exato que VOCÊ iniciou)
Stop-Process -Id <PID> -Force
```

> [!WARNING]
> **Nunca mate processos do usuário indiscriminadamente** (ex.: o navegador pessoal dele ou outro editor). Guarde os **PIDs** dos processos que o próprio agente iniciou durante a sessão de captura e encerre apenas esses.

---

## 📝 Relatório Local de Pendências (`PENDENCIAS_DOCUMENTACAO.md`)

> [!IMPORTANT]
> **Autonomia Máxima Primeiro!**  
> O agente **deve tentar resolver absolutamente tudo sozinho e já na primeira execução** (inspecionar código, instalar ferramentas de captura quando permitido, gerar diagramas Mermaid, criar os 3 idiomas, gerar docs técnicas e validar links).  
> O arquivo `documentation/PENDENCIAS_DOCUMENTACAO.md` **NÃO é uma desculpa para adiar trabalho** — ele serve **exclusivamente** para itens que o agente tentou resolver e **realmente não conseguiu** sem ajuda externa (ex.: upload de vídeo no YouTube, credenciais/login, `sudo` bloqueado, ausência de monitor gráfico em desktop, URL de produção/artigo ainda inexistente, confirmação de licença ou integrantes do grupo não presentes no código).

### Regras Obrigatórias

1. **Caminho fixo e nome todo em maiúsculas:** `documentation/PENDENCIAS_DOCUMENTACAO.md`.
2. **Obrigatório no `.gitignore`:** garanta que a linha abaixo exista no `.gitignore` da raiz do projeto (criando o `.gitignore` se não existir) para que este arquivo **nunca seja commitado nem enviado ao GitHub**:
   ```gitignore
   # Relatório local de pendências de documentação (não versionar)
   documentation/PENDENCIAS_DOCUMENTACAO.md
   ```
3. **Quando criar/atualizar:**
   - Se restar **1 ou mais pendências reais**, crie (ou atualize) `documentation/PENDENCIAS_DOCUMENTACAO.md` seguindo o template abaixo e avise o usuário no resumo final.
   - Se **tudo** tiver sido concluído sem pendências externas, **não crie** um arquivo vazio desnecessário (e, se existir um `PENDENCIAS_DOCUMENTACAO.md` antigo já 100% resolvido, apague-o ou marque tudo como concluído).
4. **Seja específico e acionável:** informe exatamente **o quê** faltou, **o que já foi tentado**, **o motivo do bloqueio** e **qual ação o usuário precisa fazer** (incluindo em qual arquivo/seção inserir o resultado).

### Template de `documentation/PENDENCIAS_DOCUMENTACAO.md`

```markdown
# PENDÊNCIAS DE DOCUMENTAÇÃO (LOCAL — NÃO VERSIONAR)

> Arquivo local ignorado pelo Git (`.gitignore`).  
> Lista apenas itens que o agente tentou concluir sozinho e exigem ação externa ou informação não disponível no repositório.

- **Projeto:** `<PROJECT_NAME>`
- **Data:** `<YYYY-MM-DD>`
- **Ambiente:** `<Windows / Linux (X11/Wayland/Headless)>`
- **Visibilidade verificada:** `<Público / Privado / Não confirmado>`

---

## Itens Pendentes

### 1. `<Título curto da pendência>`
- **Status:** Pendente de ação externa
- **O que faltou:** `<ex.: Vídeo demonstrativo no YouTube / Screenshot da tela principal>`
- **O que foi tentado:** `<ex.: Tentativa de captura com ffmpeg falhou porque o ambiente está sem display gráfico>`
- **Motivo do bloqueio:** `<ex.: Requer login na conta do YouTube / permissão sudo / ambiente gráfico>`
- **Ação necessária do usuário:** `<Passo objetivo para resolver>`
- **Onde adicionar após resolver:** `<ex.: README.md, README.pt-BR.md e README.es.md — seção "Demo & Screenshots">`
```

---

## 🚫 Antipadrões Proibidos (O que Nunca Fazer)

| ❌ Não faça | ✅ Faça em vez disso |
| :--- | :--- |
| Links `file:///home/...` ou `E:\Projetos\...` | Links relativos (`documentation/guia.md`, `./LICENSE`) |
| Misturar `flat`, `flat-square`, `for-the-badge` e `plastic` | Usar **100% `style=plastic`** |
| Parede com 15–25 badges seguidas | Máx. **2 linhas** organizadas (Status/Licença + Stack/SO) |
| Badge `maintenance/yes/2023` com ano fixo | Badge dinâmica `github/last-commit` |
| Badge `v/release` em repo sem nenhuma tag/release | Badge estática `Status-Active` / `Completed` / `Academic` |
| Deixar seções vazias (ex.: `Descrição das Funções`) | Escrever conteúdo real ou remover a seção |
| Blocos de código sem linguagem (```` ``` ````) | Sempre indicar (`bash`, `cmd`, `pascal`, `ruby`, `c`, `json`) |
| Parágrafos longos (8+ linhas) | Parágrafos curtos (≤ 4 linhas), bullets e tabelas |
| Escrever só em PT-BR em projeto público | Sempre gerar `README.md` (EN), `README.pt-BR.md` e `README.es.md` |
| Inventar benchmarks, comandos ou features inexistentes | Documentar **somente** o que foi verificado no repositório |
| Colar screenshots/logos quebrados que não existem | Só referenciar imagens reais em `documentation/images/` |

---

## ✅ Checklist Final de Verificação do Agente

Antes de concluir qualquer tarefa de documentação, valide **todos** os itens abaixo:

- [ ] Os 3 arquivos existem e estão sincronizados: `README.md` (EN), `README.pt-BR.md` (PT-BR) e `README.es.md` (ES).
- [ ] A barra de idiomas no topo funciona e aponta para os caminhos relativos corretos em todos os 3 arquivos.
- [ ] **100% das badges usam `style=plastic`** e combinam com o perfil `github.com/bomrafinha`.
- [ ] Não há badges `v/release` quebradas (caso o repositório não tenha releases).
- [ ] Nenhum link interno usa `file:///`, `C:\`, `E:\` ou `/home/...`.
- [ ] Todos os links relativos para `LICENSE`, `documentation/...` e `images/...` apontam para arquivos que realmente existem.
- [ ] Todos os comandos de instalação, build, execução e testes foram conferidos contra os arquivos reais do projeto (`Makefile`, `package.json`, `Gemfile`, `.lpi`, `run.sh`, `run.cmd`, etc.).
- [ ] Todos os blocos de código possuem identificador de linguagem para syntax highlighting.
- [ ] Não restou nenhum placeholder (`<REPO>`, `<BRANCH>`, `<!-- TODO -->`, etc.).
- [ ] Os parágrafos são curtos, claros e escaneáveis; diagramas Mermaid (se usados) têm sintaxe válida.
- [ ] No `README.es.md`, verifique que nenhum título ficou em português (ex.: `Estructura del Proyecto`, nunca `Projeto`).
- [ ] Contexto acadêmico foi incluído apenas se o repositório for trabalho de faculdade/disciplina.
- [ ] Recursos modernos/extras (`Star History`, `Codespaces`, `CI`, `llms.txt`, `Typing SVG`) foram incluídos apenas quando fazem sentido e **sem links/badges quebrados**.
- [ ] A visibilidade do repositório (`público` vs `privado`) foi verificada **antes** de inserir badges; em repositórios privados, nenhuma badge dinâmica do GitHub, `star-history.com` ou `contrib.rocks` foi usada.
- [ ] A pasta `documentation/` existe na raiz com **todas as subpastas padrão** (`images/`, `diagrams/`, `en/`, `pt-BR/`, `es/`, `adr/`, `academic/`).
- [ ] Toda subpasta vazia ou sem uso em `documentation/` contém um arquivo `.gitkeep`.
- [ ] Além dos 3 READMEs, **toda a documentação técnica necessária** para o projeto foi criada proativamente (ex.: `setup_guide.md`, `architecture.md`, `api_reference.md`, `usage_examples.md`, `testing_guide.md`, `troubleshooting.md`, etc.) e linkada nos 3 READMEs com caminhos relativos.
- [ ] Todos os arquivos `.md` foram salvos em **UTF-8 (sem BOM)**, usam barra normal **`/`** nos links relativos e foram gerados/validados usando ferramentas compatíveis com o SO atual (Windows ou Linux).
- [ ] Quando aplicável/possível, imagens e/ou vídeos reais do projeto foram capturados em `documentation/images/` (com GIFs otimizados via `ffmpeg` e links inseridos nos 3 READMEs).
- [ ] **Todos os processos, servidores, navegadores, gravadores e displays virtuais abertos pelo agente foram encerrados** e arquivos temporários de captura foram removidos.
- [ ] `documentation/PENDENCIAS_DOCUMENTACAO.md` está registrado no `.gitignore` (não será commitado). Se houver pendências que realmente exigem ajuda externa, elas estão listadas com o que foi tentado e a ação necessária; se não houver pendências, nada ficou incompleto por falta de esforço.
- [ ] O rodapé inclui os links de marca pessoal (`GitHub`, `LinkedIn`, `YouTube`, `bomrafinha.dev`) em `style=plastic`.
