@echo off
chcp 65001 >nul
mode 110, 45
title Vault-Tec.exe
color a

:inicio
cls
echo Asistente Vault-Tec iniciado:
echo.
echo -------------------------------------------------
echo -              Bienvenido al menu.
echo -
echo -              1. Abrir Bethesda.net
echo -              2. Abrir PipBoy (Visual Studio)
echo -              3. Abrir Holocintas (YouTube)
echo -              4. Interfaz de comandos del PipBoy (Powershell)
echo -              5. Manual de usuario global (StackOverflow)
echo -              6. Arrancar Holocintas Graficas (Steam)
echo -              7. Limpieza de cache
echo -              8. Salir
echo -
echo -------------------------------------------------
echo.
set /p menu=Opcion: 

:: Validar opción
if "%menu%"=="1" goto op1
if "%menu%"=="2" goto op2
if "%menu%"=="3" goto op3
if "%menu%"=="4" goto op4
if "%menu%"=="5" goto op5
if "%menu%"=="6" goto op6
if "%menu%"=="7" goto limpiar
if "%menu%"=="8" goto salir

:: Si no coincide con nada:
echo.
echo [!] Opción inválida. Intenta de nuevo.
timeout /t 2 >nul
goto inicio

:op1
cls
echo Abriendo Bethesda.net...
start "" "https://fallout.bethesda.net/en"
timeout /t 2 >nul
goto inicio

:op2
cls
echo Iniciando el Pip-Boy...
cd /d "%~dp0"
start "" "Pip-Boy.jpg"

timeout /t 6 >nul
start "" "code"
timeout /t 2 >nul
goto inicio

:op3
cls
echo Abriendo Holocintas...
start "" "https://www.youtube.com/watch?v=Yy9La6YXNqI"
timeout /t 2 >nul
goto inicio

:op4
cls
echo Arrancando interfaz de Pip-Boy...
timeout /t 3 >nul
start "" "powershell"
timeout /t 2 >nul
goto inicio

:op5
cls
echo Abriendo StackOverflow...
start "" "https://stackoverflow.com/questions"
timeout /t 2 >nul
goto inicio

:op6
cls
echo Arrancando Holocintas Graficas de Pip-Boy...
cd /d "%~dp0"
start "" "msedge.exe" "%~dp0juegosfalloutGIF.gif"
timeout /t 6 >nul
start "" "C:\Program Files (x86)\Steam\Steam.exe"
timeout /t 2 >nul
goto inicio


:limpiar
cls
echo Esta opcion eliminara archivos temporales de su "PipBoy" innecesarios.
echo (Los archivos en uso se conservaran automaticamente.)
echo.
set /p confirm=¿Desea continuar? (Y/N): 
if /i "%confirm%"=="Y" goto ejecutarLimpieza
if /i "%confirm%"=="N" goto inicio

:ejecutarLimpieza
echo Limpiando archivos temporales...
timeout /t 1 >nul
del /q /f "%temp%\*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1
echo Limpieza del PipBoy completada con exito.
pause
goto inicio


:salir
cls
echo Cerrando Asistente Vault-Tec...
timeout /t 3 >nul
exit
