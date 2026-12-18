# Kit Claude Pro

Pacote para deixar o **Claude Code** com o mesmo nível de um assistente técnico e estratégico afiado: protocolo de comportamento em PT-BR, 65 skills (código, segurança, design, vídeo, jurídico BR, conselho C-level), barra de status com consumo de contexto, modo econômico de tokens e um Segundo Cérebro opcional.

Não traz nenhum dado de empresa, marca ou cliente: você preenche o seu.

## Instalar

Pré-requisito: [Claude Code](https://docs.claude.com/claude-code) instalado e logado.

**Windows (PowerShell):**
```powershell
cd kit-claude-pro
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Brain
```

**macOS / Linux:**
```bash
cd kit-claude-pro
bash install.sh --brain
```

Opções:

| Opção | O que faz |
|---|---|
| `-Force` / `--force` | troca skills que você já tenha com o mesmo nome |
| `-Brain` / `--brain` | cria o Segundo Cérebro em `~/.claude/brain/Brain.md` (e, no Windows, o log automático de sessões) |
| `-McpJuridico` (Windows) | instala os servidores MCP `leis` (legislação) e `br-juris` (Câmara, Senado, STJ, TST, TCU, CARF, DataJud). Precisa de Python 3.10+ |

O instalador **não apaga nada**: faz backup do `CLAUDE.md` e do `settings.json` em `~/.claude/backups/kit-<data>` e só acrescenta configurações que ainda não existem. Se você já tem um `CLAUDE.md`, o kit entra como `CLAUDE.kit.md`, importado no fim do seu.

## Depois de instalar (5 minutos)

1. Abra `~/.claude/CLAUDE.md` (ou `CLAUDE.kit.md`) e preencha a **seção 0, SOBRE MIM**. É o que faz o Claude decidir como você decidiria.
2. Reinicie o Claude Code e rode `/skills` para ver tudo carregado.
3. Em `/config`, escolha o estilo de saída **Econômico** se quiser respostas mais curtas.
4. Primeira conversa de estratégia: peça *"rode o cs-onboard"* para ele gravar o contexto da sua empresa.
5. Primeira arte: a skill `design-marca` pede logo, cores e fontes e grava o kit da sua marca.
6. Opcional: `/plugin` → Discover → instale **sales** (Anthropic) para prospecção, pipeline e follow-up.

## O que vem no kit

**Protocolo (`templates/CLAUDE.md`)**: assistente estilo JARVIS em PT-BR. Executa em vez de só sugerir, testa antes de dizer que terminou, pede autorização antes de ações destrutivas, gastos ou publicação, economiza tokens, pensa em margem, CAC e ROI, e mantém memória do que você corrige.

**Skills (`skills/`)**

| Área | Skills |
|---|---|
| Conselho C-level | `ceo-advisor`, `cfo-advisor`, `cmo-advisor`, `cto-advisor`, `coo-advisor`, `cpo-advisor`, `cro-advisor`, `chro-advisor`, `ciso-advisor`, `vpe-advisor`, `chief-ai-officer-advisor`, `chief-data-officer-advisor`, `chief-customer-officer-advisor`, `general-counsel-advisor`, `chief-of-staff`, `board-meeting`, `executive-mentor`, `decision-logger`, `agent-protocol`, `cs-onboard` |
| Código e segurança | `code-reviewer`, `debugging-wizard`, `test-master`, `playwright-expert`, `fullstack-guardian`, `api-designer`, `sql-pro`, `secure-code-guardian`, `security-reviewer`, `feature-forge`, `the-fool` |
| Design e UX | `frontend-design`, `landing-page-designer`, `website-rebuild`, `local-business-rebuild`, `design-system-generator`, `00-design-references`, `web-design-guidelines`, `color-system`, `typography-scale`, `spacing-system`, `layout-grid`, `design-token`, `component-spec`, `visual-hierarchy`, `responsive-design`, `navigation-patterns`, `form-design`, `error-handling-ux`, `feedback-patterns`, `loading-states`, `data-visualization`, `accessibility-audit`, `critique-color`, `critique-information-density`, `critique-visual-hierarchy` |
| Marca e conteúdo | `design-marca` (carrossel, post, anúncio, comunicado em HTML renderizado em PNG) |
| Vídeo | `ffmpeg-skill` (precisa de FFmpeg 6.1+ e Python 3.10+), `edicao-video-camadas` (método de edição em 10 camadas, CapCut) |
| Jurídico Brasil | `brasil-legal`, `legal-br` (com fontes oficiais), `contrato-review`, `alertas-contratuais`, `atendimento-titular-lgpd`, `ripd-generator` |

**Config (`config/`)**: barra de status com modelo, esforço, contexto em barra, tokens e limites 5h/7d (nome exibido muda pela variável `CLAUDE_STATUS_NAME`); estilo de saída Econômico; hook de log de sessões; dicas e verbos do spinner em português.

**Segundo Cérebro (`templates/Brain.md`)**: uma nota única (abre no Obsidian) com Projetos, Ambiente, Decisões, Armadilhas e Pendências. O Claude lê antes de trabalhar e atualiza ao fim. Para usar outra pasta, defina a variável `CLAUDE_BRAIN_DIR` e ajuste o caminho na seção 10.1 do CLAUDE.md.

## macOS / Linux: barra de status

A barra é um script PowerShell. Instale o PowerShell 7 (`brew install powershell` ou o pacote da sua distro) e adicione ao `~/.claude/settings.json`:

```json
"statusLine": { "type": "command", "command": "pwsh -NoProfile -File ~/.claude/statusline.ps1", "padding": 0 }
```
e copie `config/statusline.ps1` para `~/.claude/`.

## Desfazer

Copie os arquivos de `~/.claude/backups/kit-<data>/` de volta para `~/.claude/` e apague as pastas das skills que não quiser em `~/.claude/skills/`.

## Créditos

Várias skills são de terceiros, com licença própria preservada dentro de cada pasta. Veja [CREDITS.md](CREDITS.md).
