$compiler = "clang++"

Write-Host "[build] " -ForegroundColor Green -NoNewLine
Write-Host "creating build folder"
mkdir -Force build/windows | Out-Null

Write-Host "[build] " -ForegroundColor Green -NoNewLine
Write-Host "compiling"

$output = & $compiler `
    -c src/windows/process.cpp `
    -o process.obj `
    -Iheaders 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "[build] compilation failed" -ForegroundColor Red
    $output
    exit 1
}

Write-Host "[build] " -ForegroundColor Green -NoNewLine
Write-Host "packing static library"

$output = lib /nologo /OUT:build/windows/nox-process.lib process.obj 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "[build] packing failed" -ForegroundColor Red
    $output
    exit 1
}

Write-Host "[build] " -ForegroundColor Green -NoNewLine
Write-Host "cleaning cache"

Remove-Item process.obj