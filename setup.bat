@echo off
setlocal
title NovaShell dependency setup

echo Installing NovaShell dependencies...
echo.

where py >nul 2>&1
if not errorlevel 1 (
    set "PYTHON=py -3"
    goto INSTALL
)

where python >nul 2>&1
if not errorlevel 1 (
    set "PYTHON=python"
    goto INSTALL
)

echo [ERROR] Python 3 was not found. Install Python 3 and add it to PATH, then run this script again.
pause
exit /b 1

:INSTALL
%PYTHON% -m ensurepip --upgrade
if errorlevel 1 (
    echo [ERROR] Could not enable pip for the selected Python interpreter.
    pause
    exit /b 1
)

%PYTHON% -m pip install --upgrade PyQt6 pygame-ce psutil comtypes pycaw screen-brightness-control numba
if errorlevel 1 (
    echo.
    echo [ERROR] Dependency installation failed. Check the message above and try again.
    pause
    exit /b 1
)

echo.
echo [OK] NovaShell dependencies are installed.
pause
exit /b 0