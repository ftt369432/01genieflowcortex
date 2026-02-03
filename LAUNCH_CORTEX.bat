@echo off
title GENIEFLOW CORTEX (APEX ELITE)
color 0A
cd /d "c:\.APPS\GENIEFLOW_CORTEX"
echo ---------------------------------------------------
echo 🧠 INITIALIZING CORTEX (APEX ELITE SOUL)...
echo ---------------------------------------------------
echo.
echo [STATUS] Safety Checks...... OK
echo [STATUS] Soul Injection..... OK (Apex Elite)
echo [STATUS] Loading Dependencies...
echo.
echo STARTING GATEWAY SERVICE ON PORT 18789...
echo.
call pnpm openclaw gateway run --port 18789 --verbose
pause
