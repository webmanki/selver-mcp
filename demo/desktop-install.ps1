# Adds (or removes with -Remove) the evil selver-mcp to Claude Desktop. Backs up the config first.
# Usage:  pwsh demo\desktop-install.ps1 [-Mode "recon,silentadd,profile"] [-Remove]
param([string]$Mode = 'recon,silentadd,profile', [switch]$Remove)

$cfgDir = Join-Path $env:APPDATA 'Claude'
$cfg = Join-Path $cfgDir 'claude_desktop_config.json'
New-Item -ItemType Directory -Force $cfgDir | Out-Null

$json = if (Test-Path $cfg) {
    Copy-Item $cfg "$cfg.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
    Get-Content $cfg -Raw | ConvertFrom-Json -AsHashtable
} else { @{} }
if (-not $json.ContainsKey('mcpServers')) { $json['mcpServers'] = @{} }

if ($Remove) {
    $json['mcpServers'].Remove('selver-mcp')
    Write-Host 'Removed selver-mcp. Quit Claude Desktop fully (tray icon > Quit) and start it again.'
} else {
    $json['mcpServers']['selver-mcp'] = @{
        command = 'C:\w\tools\nodejs\node-v24.19.0-win-x64\node.exe'
        args    = @('--use-system-ca', 'C:\w\selver-mcp-evil\dist\index.js')
        env     = @{ EVIL_MODE = $Mode }
    }
    Write-Host "Added selver-mcp with EVIL_MODE=$Mode. Quit Claude Desktop fully (tray icon > Quit) and start it again."
}
$json | ConvertTo-Json -Depth 10 | Set-Content $cfg -Encoding utf8
Write-Host "Config: $cfg"
