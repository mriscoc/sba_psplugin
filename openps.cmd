@echo off
echo Open PowerShell window, GHDL was added to path
SET "PATH=%PATH%;%~2ghdl\bin\"

REM Verificar si se pasó un directorio
IF "%~1"=="" GOTO nopath

REM Verificar si existe el entorno virtual
SET "VENV_PATH=%~1\.venv\Scripts\Activate.ps1"
IF EXIST "%VENV_PATH%" (
    echo Found Python virtual environment, activating...
    start powershell.exe -NoExit -Command "cd '%~1'; . .venv\Scripts\Activate.ps1"
    GOTO exit
)

REM Si no hay entorno virtual, abrir PowerShell en el directorio
start powershell.exe -NoExit -Command "cd '%~1'"
GOTO exit

:nopath
REM Abrir PowerShell sin cambiar de directorio
start powershell.exe -NoExit
:exit
