# Setup script for Compliance Checker Agent
# Run this script with: .\setup.ps1

Write-Host "=== Compliance Checker Agent Setup ===" -ForegroundColor Green

# Check Python installation
Write-Host "`nChecking Python installation..." -ForegroundColor Cyan
$pythonVersion = py --version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Python found: $pythonVersion" -ForegroundColor Green
} else {
    Write-Host "Python is not installed. Please install Python 3.9+ from https://www.python.org" -ForegroundColor Red
    exit 1
}

# Check Node.js installation
Write-Host "`nChecking Node.js installation..." -ForegroundColor Cyan
$nodeVersion = node --version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Node.js found: $nodeVersion" -ForegroundColor Green
} else {
    Write-Host "Node.js is not installed. Please install from https://nodejs.org" -ForegroundColor Red
    exit 1
}

# Create Python virtual environment
Write-Host "`nCreating Python virtual environment..." -ForegroundColor Cyan
py -m venv venv
if ($LASTEXITCODE -eq 0) {
    Write-Host "Virtual environment created successfully" -ForegroundColor Green
} else {
    Write-Host "Failed to create virtual environment" -ForegroundColor Red
    exit 1
}

# Activate Python virtual environment
Write-Host "`nActivating Python virtual environment..." -ForegroundColor Cyan
& .\venv\Scripts\Activate.ps1

# Install Python dependencies
Write-Host "`nInstalling Python dependencies..." -ForegroundColor Cyan
pip install -r requirements.txt

# Navigate to Node.js project
cd compliance-checker

# Install Node.js dependencies
Write-Host "`nInstalling Node.js dependencies..." -ForegroundColor Cyan
npm install

Write-Host "`n=== Setup Complete ===" -ForegroundColor Green
Write-Host "Python venv is activated: $((Test-Path .\venv) -and (Test-Path 'env:VIRTUAL_ENV'))" -ForegroundColor Cyan
Write-Host "To activate the virtual environment again, run: .\venv\Scripts\Activate.ps1" -ForegroundColor Yellow
