@echo off
rem Stops PiWee. The movement history is kept.
cd /d "%~dp0"
docker compose down
