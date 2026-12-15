
$ErrorActionPreference = "Stop"

$file = "app/index.html"

Write-Host "Starting application tests..."

if (!(Test-Path $file)) {
    throw "FAIL: Application HTML file not found."
}

$content = Get-Content $file -Raw

if ($content -notmatch "Welcome to Jenkins CI/CD!") {
    throw "FAIL: Expected heading not found."
}

if ($content -notmatch "<title>Jenkins CI/CD Demo</title>") {
    throw "FAIL: Expected page title not found."
}

Write-Host "PASS: HTML file exists."
Write-Host "PASS: Application heading exists."
Write-Host "PASS: Page title exists."
Write-Host "All application tests passed!"
