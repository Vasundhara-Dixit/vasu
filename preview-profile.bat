@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 scripts\preview_profile.py --open
) else (
    python scripts\preview_profile.py --open
)

if errorlevel 1 (
    echo.
    echo Preview could not start. Make sure Python and the project requirements are installed.
    echo If needed, install dependencies with: py -3 -m pip install -r requirements.txt
    pause
)
endlocal
