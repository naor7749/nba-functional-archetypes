param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^https://github\.com/.+/.+\.git$')]
    [string]$RepoUrl
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'Git is not installed or is not available in PATH.'
}

if (-not (Test-Path '.git')) {
    git init
}

git branch -M main

git add .

$changes = git status --porcelain
if ($changes) {
    git commit -m 'Initial commit: NBA functional archetypes analysis'
}
else {
    Write-Host 'No uncommitted changes found.'
}

$origin = git remote 2>$null | Where-Object { $_ -eq 'origin' }
if ($origin) {
    git remote set-url origin $RepoUrl
}
else {
    git remote add origin $RepoUrl
}

git push -u origin main
