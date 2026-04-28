# Setup Node.js from E:\nodejs and run the project
param(
    [string]$NodePath = "E:\nodejs"
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Node.js Setup & Project Runner" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js exists at the specified path
if (-not (Test-Path "$NodePath\node.exe")) {
    Write-Host "ERROR: Node.js not found at $NodePath" -ForegroundColor Red
    Write-Host "Please install Node.js to $NodePath first" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Node.js found at: $NodePath" -ForegroundColor Green
Write-Host ""

# Add to PATH if not already there
$currentPath = [System.Environment]::GetEnvironmentVariable("PATH", "User")
if ($currentPath -notlike "*$NodePath*") {
    Write-Host "Adding $NodePath to PATH..." -ForegroundColor Yellow
    [System.Environment]::SetEnvironmentVariable(
        "PATH",
        "$currentPath;$NodePath",
        "User"
    )
    Write-Host "✓ PATH updated" -ForegroundColor Green
} else {
    Write-Host "✓ PATH already configured" -ForegroundColor Green
}

Write-Host ""

# Refresh PATH for current session
$env:PATH = "$env:PATH;$NodePath"

# Verify versions
Write-Host "Checking versions..." -ForegroundColor Yellow
& "$NodePath\node.exe" --version
& "$NodePath\npm.cmd" --version
Write-Host ""

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Yellow
Push-Location "C:\Users\maazs\Downloads\nexus-platform"
& "$NodePath\npm.cmd" install
Pop-Location
Write-Host ""

# Start dev server
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting development server..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Push-Location "C:\Users\maazs\Downloads\nexus-platform"
& "$NodePath\npm.cmd" run dev
Pop-Location
