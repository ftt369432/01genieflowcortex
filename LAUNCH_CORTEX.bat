@echo off
title GENIEFLOW CORTEX LAUNCHER
color 0B
cd /d "c:\.APPS\GENIEFLOW_CORTEX"

echo ---------------------------------------------------
echo 🧠 GENIEFLOW CORTEX (Unified Launch)
echo ---------------------------------------------------
echo.
echo [1/2] Launching UI Server (Vite)...
start "Cortex UI" cmd /c "pnpm ui:dev"

echo [2/2] Launching Gateway Brain (Apex Elite)...
echo       (Keep this window open for logs)
echo.

call pnpm openclaw gateway run --port 18789 --verbose
pause
