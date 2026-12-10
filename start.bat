@echo off
rem Starts PiWee (backend + frontend) in Docker. Needs Docker Desktop running.
cd /d "%~dp0"

rem The submodule pointers can be old (empty repositories). If the code is missing, use develop.
if not exist picrawler-backend\pyproject.toml (
  git submodule update --init picrawler-backend
  git -C picrawler-backend fetch origin develop
  git -C picrawler-backend checkout -B develop origin/develop
)
if not exist picrawler-frontend\package.json (
  git submodule update --init picrawler-frontend
  git -C picrawler-frontend fetch origin develop
  git -C picrawler-frontend checkout -B develop origin/develop
)

if not exist .env (
  powershell -NoProfile -Command "$b = New-Object byte[] 32; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); 'API_TOKEN=' + (-join ($b | ForEach-Object { $_.ToString('x2') })) | Set-Content -Encoding ascii .env"
  echo Created .env with a new API token.
)

docker compose up --build -d
if errorlevel 1 (
  echo Start-up failed. Read the error above. Is Docker Desktop running?
  pause
  exit /b 1
)

echo.
echo Application : http://localhost:5173
echo API         : http://localhost:8000/health
echo Token       : see API_TOKEN in the .env file
echo Stop        : stop.bat
start http://localhost:5173
