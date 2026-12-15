@echo off
cd /d "%~dp0"
py "opti_manager.py" 2>nul
if errorlevel 1 (
    python "opti_manager.py" 2>nul
    if errorlevel 1 (
        echo Python n'est pas installe.
        echo Telecharge-le sur : https://www.python.org/downloads/
        echo Coche "Add Python to PATH" pendant l'installation.
        pause
    )
)
