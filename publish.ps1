param(
  [string]$Message = "post: update site",
  [switch]$BuildOnly
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# 构建缓存放在项目内，避免污染全局 npm 缓存
$env:npm_config_cache = Join-Path $PSScriptRoot ".npm-cache"

# 关键：GitHub 部署提交必须用新身份，否则会写成主号 An2erika
$env:GIT_AUTHOR_NAME = "Ailveas"
$env:GIT_AUTHOR_EMAIL = "ailveas@users.noreply.github.com"
$env:GIT_COMMITTER_NAME = "Ailveas"
$env:GIT_COMMITTER_EMAIL = "ailveas@users.noreply.github.com"

Write-Host "[1/4] clean + generate" -ForegroundColor Cyan
npx hexo clean
npx hexo generate
if ($LASTEXITCODE -ne 0) { throw "hexo generate 失败" }

if ($BuildOnly) {
  Write-Host "构建完成，public/ 已更新（未部署）" -ForegroundColor Green
  return
}

Write-Host "[2/4] deploy -> gh-pages" -ForegroundColor Cyan
npx hexo deploy
if ($LASTEXITCODE -ne 0) { throw "hexo deploy 失败" }

Write-Host "[3/4] commit source -> main" -ForegroundColor Cyan
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  git commit -q -m $Message
  git push origin main
} else {
  Write-Host "源码无改动，跳过提交" -ForegroundColor DarkGray
}

Write-Host "[4/4] 身份校验" -ForegroundColor Cyan
$deployAuthor = git -C .deploy_git log -1 --pretty="%an <%ae>"
$mainAuthor = git log -1 --pretty="%an <%ae>"
Write-Host "gh-pages: $deployAuthor"
Write-Host "main    : $mainAuthor"
if ($deployAuthor -notlike "Ailveas*") { Write-Host "警告：部署提交作者不是 Ailveas" -ForegroundColor Red }
