# Kit Claude Assistente Roger - instalador para Windows (PowerShell 5.1+)
# Uso:  powershell -ExecutionPolicy Bypass -File .\install.ps1 [-Force] [-Brain] [-Liberado] [-McpJuridico]
#   -Force        sobrescreve skills que já existirem com o mesmo nome
#   -Brain        cria o Segundo Cérebro em ~/.claude/brain e liga o log de sessões
#   -Liberado     libera o Claude para ler, editar, rodar comandos e pesquisar sem pedir confirmação
#                 (bloqueia só comandos catastróficos: apagar disco, formatar, push --force)
#   -McpJuridico  instala os servidores MCP de legislação e jurisprudência BR (precisa de Python 3.10+)
# Nada é apagado: CLAUDE.md e settings.json originais vão para ~/.claude/backups/kit-<data>.

param([switch]$Force, [switch]$Brain, [switch]$Liberado, [switch]$McpJuridico)

$ErrorActionPreference = 'Stop'
$kit    = $PSScriptRoot
$claude = Join-Path $HOME '.claude'
$home2  = $HOME -replace '\\', '/'
$utf8   = [Text.UTF8Encoding]::new($false)
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$bak    = Join-Path $claude "backups\kit-$stamp"

function Say($msg, $color = 'Cyan') { Write-Host $msg -ForegroundColor $color }
function Add-Prop($obj, $name, $value) {
    if ($null -eq $obj.PSObject.Properties[$name]) { $obj | Add-Member -NotePropertyName $name -NotePropertyValue $value; return $true }
    return $false
}

Say "`n== Kit Claude Assistente Roger ==" 'Yellow'
New-Item -ItemType Directory -Force $claude, $bak, (Join-Path $claude 'skills'), (Join-Path $claude 'output-styles') | Out-Null

# 1. Backup
foreach ($f in 'CLAUDE.md', 'settings.json') {
    $p = Join-Path $claude $f
    if (Test-Path $p) { Copy-Item $p $bak }
}
Say "[1/6] Backup em $bak"

# 2. CLAUDE.md
$target = Join-Path $claude 'CLAUDE.md'
if (-not (Test-Path $target)) {
    Copy-Item (Join-Path $kit 'templates\CLAUDE.md') $target
    Say "[2/6] CLAUDE.md instalado em $target"
} else {
    Copy-Item (Join-Path $kit 'templates\CLAUDE.md') (Join-Path $claude 'CLAUDE.kit.md') -Force
    $cur = [IO.File]::ReadAllText($target, [Text.Encoding]::UTF8)
    if ($cur -notmatch [regex]::Escape('@~/.claude/CLAUDE.kit.md')) {
        [IO.File]::AppendAllText($target, "`n`n# Kit Claude Assistente Roger`n@~/.claude/CLAUDE.kit.md`n", $utf8)
    }
    Say "[2/6] Já havia CLAUDE.md: o kit entrou como CLAUDE.kit.md (importado no fim do seu arquivo)"
}

# 3. Skills
$copied = 0; $skipped = @()
Get-ChildItem (Join-Path $kit 'skills') -Directory | ForEach-Object {
    $dest = Join-Path $claude "skills\$($_.Name)"
    if ((Test-Path $dest) -and -not $Force) { $skipped += $_.Name; return }
    New-Item -ItemType Directory -Force $dest | Out-Null
    Copy-Item (Join-Path $_.FullName '*') $dest -Recurse -Force   # mescla: atualiza arquivos do kit e preserva os seus (ex.: marca gravada)
    $copied++
}
Say "[3/6] Skills copiadas: $copied"
if ($skipped.Count) { Say "      Já existiam (mantidas; use -Force para trocar): $($skipped -join ', ')" 'DarkYellow' }

# 4. Output style, statusline e hook
Copy-Item (Join-Path $kit 'config\output-styles\economico.md') (Join-Path $claude 'output-styles') -Force
Copy-Item (Join-Path $kit 'config\statusline.ps1') $claude -Force
if ($Brain) {
    $bdir = Join-Path $claude 'brain'
    New-Item -ItemType Directory -Force $bdir | Out-Null
    if (-not (Test-Path (Join-Path $bdir 'Brain.md'))) { Copy-Item (Join-Path $kit 'templates\Brain.md') $bdir }
    Copy-Item (Join-Path $kit 'config\hooks\session-log.ps1') $claude -Force
}
Say "[4/6] Estilo 'Econômico', barra de status$(if ($Brain) { ', Segundo Cérebro e log de sessões' })"

# 5. settings.json (só acrescenta o que falta; nunca troca o que você já configurou)
$sp = Join-Path $claude 'settings.json'
try {
    $s = if (Test-Path $sp) { [IO.File]::ReadAllText($sp, [Text.Encoding]::UTF8) | ConvertFrom-Json } else { [pscustomobject]@{} }
    $frag = [IO.File]::ReadAllText((Join-Path $kit 'config\settings.kit.json'), [Text.Encoding]::UTF8) | ConvertFrom-Json

    if (Add-Prop $s 'env' $frag.env) { } else { Add-Prop $s.env 'ENABLE_TOOL_SEARCH' 'true' | Out-Null }
    foreach ($k in 'language', 'spinnerVerbs', 'spinnerTipsOverride') { Add-Prop $s $k $frag.$k | Out-Null }

    $ps = 'powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File'
    $okStatus = Add-Prop $s 'statusLine' ([pscustomobject]@{ type = 'command'; command = "$ps $home2/.claude/statusline.ps1"; padding = 0 })
    if (-not $okStatus) { Say "      statusLine já existia: mantida a sua" 'DarkYellow' }

    if ($Brain) {
        $hookCmd = "$ps $home2/.claude/session-log.ps1"
        Add-Prop $s 'hooks' ([pscustomobject]@{}) | Out-Null
        $existing = @($s.hooks.SessionEnd) | Where-Object { $_ }
        $already = ($existing | ConvertTo-Json -Depth 10) -match 'session-log\.ps1'
        if (-not $already) {
            $entry = [pscustomobject]@{ hooks = @([pscustomobject]@{ type = 'command'; command = $hookCmd; timeout = 15 }) }
            $new = @($existing) + $entry
            if ($s.hooks.PSObject.Properties['SessionEnd']) { $s.hooks.SessionEnd = $new } else { $s.hooks | Add-Member -NotePropertyName SessionEnd -NotePropertyValue $new }
        }
    }
    if ($Liberado) {
        Add-Prop $s 'permissions' ([pscustomobject]@{}) | Out-Null
        $allow = @('Bash', 'PowerShell', 'Read', 'Edit', 'Write', 'Glob', 'Grep', 'NotebookEdit', 'WebFetch', 'WebSearch', 'mcp__leis', 'mcp__br-juris')
        $deny  = @('Bash(rm -rf /)', 'Bash(rm -rf /*)', 'Bash(rm -rf ~)', 'Bash(rm -rf ~/*)', 'Bash(git push --force*)', 'Bash(git push -f*)', 'Bash(mkfs*)', 'Bash(dd if=*)',
                   'PowerShell(Format-Volume*)', 'PowerShell(Clear-Disk*)', 'PowerShell(Remove-Item -Recurse -Force C:\*)', 'PowerShell(git push --force*)', 'PowerShell(git push -f*)')
        foreach ($pair in @(@('allow', $allow), @('deny', $deny))) {
            $cur = @(@($s.permissions.($pair[0])) | Where-Object { $_ })
            $merged = @($cur + $pair[1] | Select-Object -Unique)
            if ($s.permissions.PSObject.Properties[$pair[0]]) { $s.permissions.($pair[0]) = $merged } else { $s.permissions | Add-Member -NotePropertyName $pair[0] -NotePropertyValue $merged }
        }
        if ($s.permissions.PSObject.Properties['defaultMode']) { $s.permissions.defaultMode = 'acceptEdits' } else { $s.permissions | Add-Member -NotePropertyName defaultMode -NotePropertyValue 'acceptEdits' }
        Say "      Permissões liberadas (só o catastrófico fica bloqueado)" 'DarkYellow'
    }
    [IO.File]::WriteAllText($sp, ($s | ConvertTo-Json -Depth 20), $utf8)
    Say "[5/6] settings.json atualizado (PT-BR, dicas, busca de ferramentas, barra de status)"
} catch {
    Say "[5/6] Não consegui mesclar o settings.json ($($_.Exception.Message)). Copie à mão de config\settings.kit.json." 'Red'
}

# 6. MCP jurídico (opcional)
if ($McpJuridico) {
    $py = Get-Command python -ErrorAction SilentlyContinue
    $cl = Get-Command claude -ErrorAction SilentlyContinue
    if (-not $py -or -not $cl) {
        Say "[6/6] Pulei o MCP jurídico: precisa de 'python' (3.10+) e 'claude' no PATH" 'Red'
    } else {
        $base = Join-Path $claude 'mcp-legal'
        foreach ($m in @(@('leis', 'leis-mcp', @('-m', 'leis_mcp', 'serve')), @('br-juris', 'br-eli-mcp', @('-m', 'br_eli_mcp')))) {
            $venv = Join-Path $base $m[0]
            if (-not (Test-Path "$venv\Scripts\python.exe")) { & python -m venv $venv }
            & "$venv\Scripts\python.exe" -m pip install -q --upgrade $m[1]
            & claude mcp remove --scope user $m[0] 2>$null | Out-Null
            & claude mcp add --scope user $m[0] -- "$venv\Scripts\python.exe" @($m[2])
        }
        Say "[6/6] MCPs 'leis' e 'br-juris' instalados (escopo do usuário)"
    }
} else {
    Say "[6/6] MCP jurídico não pedido (rode com -McpJuridico se quiser)" 'DarkGray'
}

Say "`nPronto. Próximos passos:" 'Green'
Say "  1. Abra $target (ou CLAUDE.kit.md) e preencha a seção 0 'SOBRE MIM'." 'Green'
Say "  2. Reinicie o Claude Code. Teste: /skills e, em /config, o estilo de saída 'Econômico'." 'Green'
Say "  3. Opcional: /plugin > Discover > instale 'sales' (Anthropic) para o pacote comercial." 'Green'
Say "  Voltar atrás: copie os arquivos de $bak de volta para $claude." 'DarkGray'
