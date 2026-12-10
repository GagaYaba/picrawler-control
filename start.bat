@echo off
rem Starts PiWee (backend + frontend) in Docker. Needs Docker Desktop running.
cd /d "%~dp0"

if not exist picrawler-backend\pyproject.toml git submodule update --init picrawler-backend
if not exist picrawler-frontend\package.json git submodule update --init picrawler-frontend

if not exist .env (
  powershell -NoProfile -Command "$b = New-Object byte[] 32; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); 'API_TOKEN=' + (-join ($b | ForEach-Object { $_.ToString('x2') })) | Set-Content -Encoding ascii .env"
  echo Created .env with a new API token.
)

docker compose up --build -d
if errorlevel 1 (
  echo Start-up failed. Is Docker Desktop running?
  pause
  exit /b 1
)

echo.
echo Application : http://localhost:5173
echo API         : http://localhost:8000/health
echo Token       : see API_TOKEN in the .env file
echo Stop        : stop.bat
start http://localhost:5173
