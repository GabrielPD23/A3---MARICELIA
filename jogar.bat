@echo off
setlocal
cd /d "%~dp0"
title Tank Math - Instalando e iniciando

rem Usa o ambiente virtual local (.venv). Se nao existir, cria e instala tudo.
if exist ".venv\Scripts\python.exe" goto run

set "PYV="
for %%V in (3.13 3.12 3.11 3.10) do (
    if not defined PYV (
        py -%%V -c "import sys" >nul 2>&1 && set "PYV=%%V"
    )
)
if not defined PYV (
    echo.
    echo Nao encontrei Python 3.10 a 3.13.
    echo Instale o Python 3.13 em https://www.python.org/downloads/ e marque "Add python.exe to PATH".
    echo O Python 3.14 ainda nao e compativel com o pymunk usado pelo Arcade.
    pause
    exit /b 1
)

echo Criando ambiente com Python %PYV% ^(so na primeira vez^)...
py -%PYV% -m venv .venv || goto fail
".venv\Scripts\python.exe" -m pip install --upgrade pip >nul
".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto fail

:run
title Tank Math
".venv\Scripts\python.exe" tanklab.py
exit /b 0

:fail
echo.
echo Falha na instalacao. Apague a pasta .venv e tente de novo.
if exist ".venv" rmdir /s /q ".venv"
pause
exit /b 1
