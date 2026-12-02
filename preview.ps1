param([int]$Port = 4000)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$env:npm_config_cache = Join-Path $PSScriptRoot ".npm-cache"
npx hexo clean
Write-Host "预览: http://localhost:$Port  (Ctrl+C 停止)" -ForegroundColor Cyan
npx hexo server -p $Port
