# adlib installer for Windows.
#
#   irm https://github.com/limaresearch/adlib/releases/latest/download/install.ps1 | iex
#
# In this version adlib runs on Windows inside WSL (Windows Subsystem for
# Linux); there is no native Windows build yet. This script checks for WSL
# and runs the Linux installer inside it.
#
# Environment: ADLIB_VERSION (default: latest) is passed through to WSL.

$ErrorActionPreference = 'Stop'
$repo = 'limaresearch/adlib'
$version = if ($env:ADLIB_VERSION) { $env:ADLIB_VERSION } else { 'latest' }

if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) {
    Write-Host 'adlib runs inside WSL on Windows, and WSL is not installed.'
    Write-Host 'Install it from an administrator PowerShell, restart, then run this script again:'
    Write-Host '    wsl --install'
    exit 1
}

$distros = (wsl.exe --list --quiet) -replace "`0", '' | Where-Object { $_.Trim() -ne '' }
if (-not $distros) {
    Write-Host 'WSL has no Linux distribution yet. Install one, then run this script again:'
    Write-Host '    wsl --install -d Ubuntu'
    exit 1
}

if ($version -eq 'latest') {
    $url = "https://github.com/$repo/releases/latest/download/install.sh"
} else {
    $url = "https://github.com/$repo/releases/download/$version/install.sh"
}

Write-Host "Installing adlib ($version) inside WSL..."
wsl.exe -e sh -c "curl -fsSL '$url' | ADLIB_VERSION='$version' sh"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ''
Write-Host 'adlib lives inside WSL: open your WSL terminal (e.g. "wsl"), run adlib setup there, and run your coding agent inside WSL too.'
Write-Host 'Help: support@limaresearch.com'
