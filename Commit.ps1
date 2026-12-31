if (-not (Test-Path "index.html") -or -not (Test-Path "Build")) {
    Write-Error "Ошибка: скрипт запущен не из папки WebGL-билда (не найдены index.html или Build)."
    exit 1
}

if (-not (Test-Path ".nojekyll")) {
    New-Item -ItemType File -Name ".nojekyll" -Force | Out-Null
}

$env:GIT_TERMINAL_PROMPT = "0"
$u = "https://" + "github.com" + "/tsapurovivana-dev/GuGa.git"

git remote set-url origin $u
git -c core.autocrlf=false add -A
git commit -m "Update WebGL build"
git push -u origin main --force

if ($LASTEXITCODE -eq 0) {
    Write-Host "Готово: билд успешно загружен на GitHub Pages." -ForegroundColor Green
} else {
    Write-Error "Ошибка при отправке на GitHub (код $LASTEXITCODE). Проверь сеть и запусти скрипт ещё раз."
}