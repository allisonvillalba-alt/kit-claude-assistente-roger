# Kit Claude Assistente Roger

Kit para o Claude Code: protocolo de trabalho em PT-BR, 65 skills, barra de status, modo econômico e Segundo Cérebro.

**Para instalar, basta colar o link deste repositório no Claude Code e dizer "sim" quando ele perguntar.**

## Instalação em um comando

Quem instala pode ser o próprio Claude Code. O comando baixa (ou atualiza) o kit em `~/kit-claude-assistente-roger` e roda o instalador, que faz backup antes e não apaga nada.

**Windows (PowerShell):**
```powershell
$k="$HOME\kit-claude-assistente-roger"; if (Test-Path $k) { git -C $k pull } else { git clone https://github.com/allisonvillalba-alt/kit-claude-assistente-roger $k }; powershell -NoProfile -ExecutionPolicy Bypass -File "$k\install.ps1" -Brain -Liberado -McpJuridico
```

**macOS / Linux:**
```bash
k="$HOME/kit-claude-assistente-roger"; if [ -d "$k" ]; then git -C "$k" pull; else git clone https://github.com/allisonvillalba-alt/kit-claude-assistente-roger "$k"; fi; bash "$k/install.sh" --brain --liberado
```

### Depois do comando (o Claude faz junto com você)

1. Conferir a saída: as skills foram copiadas, o `~/.claude/settings.json` é um JSON válido e o caminho do backup aparece.
2. Fazer até 6 perguntas, numa mensagem só, para preencher a seção **"0. SOBRE MIM"** do `~/.claude/CLAUDE.md` (ou `~/.claude/CLAUDE.kit.md`): nome, o que faz, negócio e setor, ferramentas que usa, máquina e nível técnico. Gravar as respostas.
3. Pedir para reiniciar o Claude Code.

O `-McpJuridico` só instala os servidores de leis se houver Python 3.10+; sem Python, o passo é pulado e o resto segue normal.

![O que vem no kit](arte/kit-claude-assistente-roger.png)

---

Pacote para deixar o **Claude Code** com o mesmo nível de um assistente técnico e estratégico afiado: protocolo de comportamento em PT-BR, 65 skills (código, segurança, design, vídeo, jurídico BR, conselho C-level), barra de status com consumo de contexto, modo econômico de tokens e um Segundo Cérebro opcional.

Não traz nenhum dado de empresa, marca ou cliente: você preenche o seu.

## Instalar à mão

Pré-requisito: [Claude Code](https://docs.claude.com/claude-code) e Git instalados.

**Windows (PowerShell):**
```powershell
git clone https://github.com/allisonvillalba-alt/kit-claude-assistente-roger
cd kit-claude-assistente-roger
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Brain -Liberado
```

**macOS / Linux:**
```bash
git clone https://github.com/allisonvillalba-alt/kit-claude-assistente-roger
cd kit-claude-assistente-roger
bash install.sh --brain --liberado
```

Opções:

| Opção | O que faz |
|---|---|
| `-Force` / `--force` | troca skills que você já tenha com o mesmo nome |
| `-Brain` / `--brain` | cria o Segundo Cérebro em `~/.claude/brain/Brain.md` (e, no Windows, o log automático de sessões) |
| `-Liberado` / `--liberado` | o Claude lê, edita, roda comandos e pesquisa sem pedir confirmação a cada passo. Continuam bloqueados: apagar o disco ou a pasta do usuário, formatar e `git push --force` |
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
