$RiceportTerminal = $null
try {
    $RiceportGlobal = Get-Content -LiteralPath (Join-Path $env:LOCALAPPDATA 'Riceport\global.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($RiceportGlobal.options.windowsPort.terminalThemeChoice -ne 'own') {
        $RiceportTerminals = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'terminals.json') -Raw -Encoding UTF8 | ConvertFrom-Json
        $RiceportTerminal = $RiceportTerminals.environments.($RiceportGlobal.activeRice)
    }
} catch { }
Remove-Variable RiceportGlobal, RiceportTerminals -ErrorAction SilentlyContinue
if ($RiceportTerminal -and (Test-Path -LiteralPath (Join-Path $PSScriptRoot "$RiceportTerminal\profile.ps1"))) {
    . (Join-Path $PSScriptRoot "$RiceportTerminal\profile.ps1")
}
Remove-Variable RiceportTerminal -ErrorAction SilentlyContinue
