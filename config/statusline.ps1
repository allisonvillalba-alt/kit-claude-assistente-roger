# STATUS BAR - statusLine do Claude Code
# Nome exibido: variavel de ambiente CLAUDE_STATUS_NAME (padrao: JARVIS)
# Recebe o JSON da sessao via stdin e imprime 2 linhas com cores ANSI.
# Campos ausentes aparecem como N/D (nunca tratados como zero).

$ErrorActionPreference = 'Stop'
[Console]::InputEncoding  = [Text.Encoding]::UTF8
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)

$e = [char]27
$R = "$e[0m"; $DIM = "$e[2m"; $B = "$e[1m"
$CYAN = "$e[96m"; $BLUE = "$e[94m"; $GREEN = "$e[92m"; $YELLOW = "$e[93m"; $RED = "$e[91m"; $GRAY = "$e[90m"
$SEP = " $GRAY|$R "
$ND  = "${GRAY}N/D$R"
$pt  = [Globalization.CultureInfo]::GetCultureInfo('pt-BR')
$BRAND = if ($env:CLAUDE_STATUS_NAME) { $env:CLAUDE_STATUS_NAME } else { 'JARVIS' }

function Get-Field($obj, [string]$path) {
    foreach ($p in $path.Split('.')) {
        if ($null -eq $obj) { return $null }
        $prop = $obj.PSObject.Properties[$p]
        if ($null -eq $prop) { return $null }
        $obj = $prop.Value
    }
    return $obj
}
function Get-Color([double]$pct) {
    if ($pct -ge 80) { return $RED } elseif ($pct -ge 50) { return $YELLOW } else { return $GREEN }
}
function Format-N($n) { ([double]$n).ToString('N0', $pt) }
function Limit-Text([string]$s, [int]$max) {
    if ($s.Length -le $max) { return $s } else { return $s.Substring(0, $max - 1) + [char]0x2026 }
}

try {
    $raw = [Console]::In.ReadToEnd()
    $d = $raw | ConvertFrom-Json
} catch {
    Write-Output "${CYAN}${B}$BRAND$R$SEP${RED}status indisponivel (JSON invalido)$R"
    exit 0
}

# ---------- Linha 1: identidade ----------
$name = Get-Field $d 'model.display_name'
$id   = Get-Field $d 'model.id'
$ver  = Get-Field $d 'version'
$eff  = Get-Field $d 'effort.level'
if ($null -eq $eff) { $tmp = Get-Field $d 'effort'; if ($tmp -is [string]) { $eff = $tmp } }
$dir  = Get-Field $d 'workspace.project_dir'
if (-not $dir) { $dir = Get-Field $d 'workspace.current_dir' }
if (-not $dir) { $dir = Get-Field $d 'cwd' }

$modelTxt = if ($name) { "$CYAN$B" + (Limit-Text $name.ToUpper() 22) + $R } else { $ND }
if ($id -and $id -ne $name) { $modelTxt += " $DIM$BLUE(" + (Limit-Text $id 32) + ")$R" }
$verTxt  = if ($ver) { "${BLUE}CODE v$ver$R" } else { "${BLUE}CODE$R $ND" }
$effTxt  = if ($eff) { "${BLUE}ESFORCO:$R $CYAN$B$("$eff".ToUpper())$R" } else { "${BLUE}ESFORCO:$R $ND" }
$dirTxt  = if ($dir) { "$GRAY>$R " + (Limit-Text (Split-Path $dir -Leaf) 24) } else { $ND }

$line1 = "$CYAN$B" + [char]0x25C6 + " $BRAND$R$SEP$modelTxt$SEP$verTxt$SEP$effTxt$SEP$dirTxt"

# ---------- Linha 2: contexto ----------
$size = Get-Field $d 'context_window.context_window_size'
$usedPct = Get-Field $d 'context_window.used_percentage'
$remPct  = Get-Field $d 'context_window.remaining_percentage'
$cu = Get-Field $d 'context_window.current_usage'
$tokens = $null
if ($null -ne $cu) {
    # Tokens ocupando a janela atual = entrada + cache (saida nao conta)
    $tokens = 0
    foreach ($k in 'input_tokens', 'cache_creation_input_tokens', 'cache_read_input_tokens') {
        $v = Get-Field $cu $k; if ($null -ne $v) { $tokens += [double]$v }
    }
}
if ($null -eq $usedPct -and $null -ne $tokens -and $size) { $usedPct = 100.0 * $tokens / $size }
if ($null -eq $remPct -and $null -ne $usedPct) { $remPct = 100 - [double]$usedPct }

$segments = 20
if ($null -ne $usedPct) {
    $u = [Math]::Max(0, [Math]::Min(100, [double]$usedPct))
    $c = Get-Color $u
    $fill = [int][Math]::Round($u / 100 * $segments)
    $bar = "$c" + ([string][char]0x2588 * $fill) + "$GRAY" + ([string][char]0x2591 * ($segments - $fill)) + $R
    $ctxTxt = "${BLUE}CONTEXTO$R [$bar] $c$B$([Math]::Round($u))%$R"
} else {
    $ctxTxt = "${BLUE}CONTEXTO$R [$GRAY" + ([string][char]0x2591 * $segments) + "$R] $ND"
}
$tokTxt = "${BLUE}TOKENS:$R " + $(if ($null -ne $tokens) { Format-N $tokens } else { $ND }) + " / " + $(if ($size) { Format-N $size } else { $ND })
$remTxt = "${BLUE}RESTANTE:$R " + $(if ($null -ne $remPct) { "$([Math]::Round([double]$remPct))%" } else { $ND })

$line2 = "$ctxTxt$SEP$tokTxt$SEP$remTxt"

# ---------- Limites de uso (somente se fornecidos) ----------
foreach ($rl in @(@('five_hour', '5H'), @('seven_day', '7D'))) {
    $p = Get-Field $d "rate_limits.$($rl[0]).used_percentage"
    if ($null -ne $p) {
        $c = Get-Color ([double]$p)
        $txt = "${BLUE}$($rl[1]):$R $c$([Math]::Round([double]$p))%$R"
        $reset = Get-Field $d "rate_limits.$($rl[0]).resets_at"
        if ($reset) {
            try { $txt += " $GRAY" + [DateTimeOffset]::FromUnixTimeSeconds([long]$reset).ToLocalTime().ToString('dd/MM HH:mm') + $R } catch {}
        }
        $line2 += "$SEP$txt"
    }
}

Write-Output $line1
Write-Output $line2
