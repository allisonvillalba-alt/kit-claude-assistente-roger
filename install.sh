#!/usr/bin/env bash
# Kit Claude Assistente Roger - instalador para macOS/Linux
# Uso: bash install.sh [--force] [--brain] [--liberado]
# Nada é apagado: CLAUDE.md e settings.json originais vão para ~/.claude/backups/kit-<data>.
set -euo pipefail

KIT="$(cd "$(dirname "$0")" && pwd)"
C="$HOME/.claude"
BAK="$C/backups/kit-$(date +%Y%m%d-%H%M%S)"
FORCE=0; BRAIN=0; LIB=0
for a in "$@"; do case "$a" in --force) FORCE=1;; --brain) BRAIN=1;; --liberado) LIB=1;; esac; done

mkdir -p "$C/skills" "$C/output-styles" "$BAK"
for f in CLAUDE.md settings.json; do [ -f "$C/$f" ] && cp "$C/$f" "$BAK/"; done
echo "[1/5] Backup em $BAK"

if [ ! -f "$C/CLAUDE.md" ]; then
  cp "$KIT/templates/CLAUDE.md" "$C/CLAUDE.md"; echo "[2/5] CLAUDE.md instalado"
else
  cp "$KIT/templates/CLAUDE.md" "$C/CLAUDE.kit.md"
  grep -q '@~/.claude/CLAUDE.kit.md' "$C/CLAUDE.md" || printf '\n\n# Kit Claude Assistente Roger\n@~/.claude/CLAUDE.kit.md\n' >> "$C/CLAUDE.md"
  echo "[2/5] Já havia CLAUDE.md: o kit entrou como CLAUDE.kit.md (importado no fim)"
fi

n=0; skip=""
for d in "$KIT"/skills/*/; do
  name="$(basename "$d")"
  if [ -e "$C/skills/$name" ] && [ $FORCE -eq 0 ]; then skip="$skip $name"; continue; fi
  mkdir -p "$C/skills/$name"; cp -R "$d". "$C/skills/$name/"; n=$((n+1))  # mescla, preserva arquivos seus
done
echo "[3/5] Skills copiadas: $n"; [ -n "$skip" ] && echo "      Já existiam (use --force para trocar):$skip"

cp "$KIT/config/output-styles/economico.md" "$C/output-styles/"
if [ $BRAIN -eq 1 ]; then mkdir -p "$C/brain"; [ -f "$C/brain/Brain.md" ] || cp "$KIT/templates/Brain.md" "$C/brain/"; fi
echo "[4/5] Estilo 'Econômico'$( [ $BRAIN -eq 1 ] && echo ' e Segundo Cérebro em ~/.claude/brain')"

# settings.json: só acrescenta chaves que faltam (precisa de python3)
PY=""
for c in python3 python; do "$c" -c 'import json' >/dev/null 2>&1 && { PY="$c"; break; }; done
if [ -n "$PY" ]; then
  "$PY" - "$C/settings.json" "$KIT/config/settings.kit.json" "$LIB" <<'PY'
import json, os, sys
sp, fp = sys.argv[1], sys.argv[2]
s = json.load(open(sp, encoding="utf-8")) if os.path.exists(sp) else {}
f = json.load(open(fp, encoding="utf-8"))
s.setdefault("env", {}).setdefault("ENABLE_TOOL_SEARCH", "true")
for k in ("language", "spinnerVerbs", "spinnerTipsOverride"):
    s.setdefault(k, f[k])
if sys.argv[3] == "1":
    p = s.setdefault("permissions", {})
    allow = ["Bash", "Read", "Edit", "Write", "Glob", "Grep", "NotebookEdit", "WebFetch", "WebSearch", "mcp__leis", "mcp__br-juris"]
    deny = ["Bash(rm -rf /)", "Bash(rm -rf /*)", "Bash(rm -rf ~)", "Bash(rm -rf ~/*)", "Bash(git push --force*)", "Bash(git push -f*)", "Bash(mkfs*)", "Bash(dd if=*)"]
    for k, v in (("allow", allow), ("deny", deny)):
        p[k] = list(dict.fromkeys(p.get(k, []) + v))
    p["defaultMode"] = "acceptEdits"
json.dump(s, open(sp, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
PY
  echo "[5/5] settings.json atualizado"
else
  echo "[5/5] Sem Python: copie à mão as chaves de config/settings.kit.json"
fi
echo "Obs.: a barra de status e o log de sessões são scripts PowerShell; no Mac/Linux só funcionam com 'pwsh' instalado (veja o README)."
echo "Pronto. Preencha a seção 0 'SOBRE MIM' do CLAUDE.md e reinicie o Claude Code."
