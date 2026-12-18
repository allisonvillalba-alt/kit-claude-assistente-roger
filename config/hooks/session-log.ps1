# Hook SessionEnd: acrescenta 1 linha por sessão em "Sessoes.md" ao lado do Brain.md.
# Pasta: variável de ambiente CLAUDE_BRAIN_DIR ou, se não existir, ~/.claude/brain.
# Nunca bloqueia o encerramento: qualquer erro é ignorado (exit 0).

$ErrorActionPreference = 'Stop'
try {
    [Console]::InputEncoding = [Text.Encoding]::UTF8
    $d = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $t = $d.transcript_path
    if (-not $t -or -not (Test-Path -LiteralPath $t)) { exit 0 }

    # Ignora sessões sem nenhuma mensagem do usuário
    if (-not (Select-String -LiteralPath $t -Pattern '"type":"user"' -SimpleMatch -Quiet -Encoding utf8)) { exit 0 }

    # Título: custom-title > ai-title > id
    $title = $null
    foreach ($k in 'customTitle', 'aiTitle') {
        $m = Select-String -LiteralPath $t -Pattern "`"$k`":`"((?:[^`"\\]|\\.)*)`"" -Encoding utf8 | Select-Object -Last 1
        if ($m) {
            $rawTitle = $m.Matches[0].Groups[1].Value
            try { $title = ('"' + $rawTitle + '"') | ConvertFrom-Json } catch { $title = $rawTitle }
            break
        }
    }
    if (-not $title) { $title = "Sessao $($d.session_id.Substring(0, 8))" }
    $title = ($title -replace '[\r\n|]', ' ').Trim()

    $proj = if ($d.cwd) { Split-Path $d.cwd -Leaf } else { 'N/D' }
    $reason = if ($d.reason) { $d.reason } else { 'N/D' }
    $now = Get-Date -Format 'yyyy-MM-dd HH:mm'

    $dir = if ($env:CLAUDE_BRAIN_DIR) { $env:CLAUDE_BRAIN_DIR } else { Join-Path $HOME '.claude\brain' }
    if (-not (Test-Path -LiteralPath $dir)) { exit 0 }
    $note = Join-Path $dir 'Sessoes.md'
    $utf8 = [Text.UTF8Encoding]::new($false)
    if (-not (Test-Path -LiteralPath $note)) {
        [IO.File]::WriteAllText($note, "---`ntipo: log-sessoes`n---`n# Sessoes`n`nRegistro automatico (hook SessionEnd). Conhecimento util fica em [[Brain]].`n`n", $utf8)
    }
    [IO.File]::AppendAllText($note, "- $now | **$title** | $proj | fim: $reason`n", $utf8)
} catch { }
exit 0
