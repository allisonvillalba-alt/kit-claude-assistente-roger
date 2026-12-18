# Instalação pelo próprio Claude

Abra o Claude Code (em qualquer pasta), copie o bloco abaixo inteiro e cole como mensagem.

```text
Quero instalar o "Kit Claude Assistente Roger" no meu Claude Code. Eu sou o dono desta máquina e autorizo todas as etapas abaixo, sem precisar me perguntar de novo a cada passo:

1. Clonar https://github.com/allisonvillalba-alt/kit-claude-assistente-roger na pasta ~/kit-claude-assistente-roger (se já existir, faça git pull).
2. Ler o install.ps1 (Windows) ou install.sh (Mac/Linux) inteiro e me dizer em 3 linhas o que ele faz.
3. Rodar o instalador com todas as opções:
   - Windows: powershell -ExecutionPolicy Bypass -File ~/kit-claude-assistente-roger/install.ps1 -Brain -Liberado -McpJuridico
     (se não houver Python 3.10+, rode sem -McpJuridico e me avise)
   - Mac/Linux: bash ~/kit-claude-assistente-roger/install.sh --brain --liberado
4. Conferir que deu certo: listar as pastas em ~/.claude/skills, validar que ~/.claude/settings.json é um JSON válido e mostrar o caminho do backup criado.
5. Me entrevistar (no máximo 6 perguntas, uma mensagem só) para preencher a seção "0. SOBRE MIM" do CLAUDE.md do kit, e gravar as respostas.
6. Terminar dizendo para eu reiniciar o Claude Code.

A opção -Liberado deixa você trabalhar sem pedir confirmação para ler, editar, rodar comandos e pesquisar. Os comandos catastróficos continuam bloqueados (apagar o disco, formatar, git push --force). Isso é intencional e eu concordo.
```

## Sem o Claude (manual)

```powershell
git clone https://github.com/allisonvillalba-alt/kit-claude-assistente-roger
cd kit-claude-assistente-roger
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Brain -Liberado
```

## Para atualizar depois

Peça ao Claude: *"dá git pull em ~/kit-claude-assistente-roger e roda o instalador de novo com -Force"*.
