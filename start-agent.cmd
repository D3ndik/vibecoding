@echo off
cd /d "%~dp0"
ollama list >nul || (pause & exit /b 1)
set HOST=127.0.0.1
set PORT=3847
curl.exe -s -o NUL http://127.0.0.1:3847/mcp || start "MCP" node mcp-lab-http/server.mjs
curl.exe -s -o NUL http://127.0.0.1:8765/ || start "Agent" python -m http.server 8765 --bind 127.0.0.1 --directory mcp-html-agent
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:8765/
