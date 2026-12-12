$root = $PSScriptRoot
$frontend = Join-Path $root "Frontend"
$dlpGateway = Join-Path $root "dlp-gateway"
$sandbox = Join-Path $root "sandbox"

Write-Host "Starting development services..." -ForegroundColor Cyan

# Start Frontend
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$frontend'; npm ci; npm run dev" -WindowStyle Normal

# Start DLP Gateway
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$dlpGateway'; python -m venv .venv; .\.venv\Scripts\Activate.ps1; python -m pip install -r requirements.txt; uvicorn gateway.main:app --host 0.0.0.0 --port 8001" -WindowStyle Normal

# Start Sandbox Harness
Start-Process powershell -ArgumentList "-NoExit", "-Command", "Set-Location '$sandbox'; python -m venv .venv; .\.venv\Scripts\Activate.ps1; python -m pip install -r requirements.txt; uvicorn harness.main:app --host 0.0.0.0 --port 8000" -WindowStyle Normal

Write-Host "Services are starting in new windows." -ForegroundColor Green
Write-Host "UI will be at http://localhost:5173" -ForegroundColor Yellow
