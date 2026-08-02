@echo off
setlocal

if "%~1"=="" (
    echo Drag one or more JPG or JPEG files onto this BAT file.
    echo.
    pause
    exit /b 1
)

where py >nul 2>nul
if %errorlevel% equ 0 (
    py -3 -c "import PIL" >nul 2>nul || py -3 -m pip install Pillow
    py -3 "%~dp0convert.py" %*
    goto :done
)

where python >nul 2>nul
if %errorlevel% equ 0 (
    python -c "import PIL" >nul 2>nul || python -m pip install Pillow
    python "%~dp0convert.py" %*
    goto :done
)

echo Python 3 was not found.
echo Install it from https://www.python.org/downloads/

:done
echo.
timeout /t 8 >nul
endlocal
