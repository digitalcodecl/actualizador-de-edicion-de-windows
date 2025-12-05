@echo off
setlocal EnableDelayedExpansion

:: -------------------------------------------------------------
:: ELEVAR PERMISOS A ADMINISTRADOR SI NO LOS TIENE
:: -------------------------------------------------------------
>nul 2>&1 net session
if %errorLevel% NEQ 0 (
    echo Solicitando permisos de administrador...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

:: -------------------------------------------------------------
:: FORZAR EJECUCION EN LA CARPETA DONDE ESTA EL .BAT
:: -------------------------------------------------------------
cd /d "%~dp0"

title Cambiar edicion de Windows (ediciones superiores)
color 0A

:: -------------------------------------------------------------
:: DETECTAR EDICION DE WINDOWS
:: -------------------------------------------------------------
set "WIN_EDITION=Desconocida"

for /f "tokens=2 delims==" %%A in ('wmic os get Caption /value ^| find "="') do (
    set "WIN_EDITION=%%A"
)

:: -------------------------------------------------------------
:: SUGERIR OPCION SEGUN DETECCION
:: -------------------------------------------------------------
set "SUG_OPTION="

:: Si contiene "Home" sugerimos Pro (1)
echo !WIN_EDITION! | find /I "Home" >nul && set "SUG_OPTION=1"

:: Si contiene "Pro Education" sugerimos Pro Education (2)
echo !WIN_EDITION! | find /I "Pro Education" >nul && set "SUG_OPTION=2"

:: Si contiene "Workstation" sugerimos Pro for Workstations (3)
echo !WIN_EDITION! | find /I "Workstation" >nul && set "SUG_OPTION=3"

:: Si contiene "Education" (y no hemos puesto otra sugerencia) sugerimos Education (4)
if not defined SUG_OPTION (
    echo !WIN_EDITION! | find /I "Education" >nul && set "SUG_OPTION=4"
)

:: Si contiene "Enterprise" sugerimos Enterprise (5)
echo !WIN_EDITION! | find /I "Enterprise" >nul && set "SUG_OPTION=5"

:: Si contiene "Pro" y aun no hay sugerencia, sugerimos Pro (1)
if not defined SUG_OPTION (
    echo !WIN_EDITION! | find /I "Pro " >nul && set "SUG_OPTION=1"
)

:menu
cls
echo ============================================
echo        CAMBIAR EDICION DE WINDOWS
echo        (CLAVES GENERICAS - SIN EDICIONES N)
echo ============================================
echo.

if /I "!WIN_EDITION!"=="Desconocida" (
    echo No se pudo detectar la edicion actual.
) else (
    echo Edicion actual detectada:
    echo   !WIN_EDITION!
)

echo.
echo Ediciones de destino disponibles:
echo   1 ^) Windows 10/11 Pro
echo   2 ^) Windows 10/11 Pro Education
echo   3 ^) Windows 10/11 Pro for Workstations
echo   4 ^) Windows 10/11 Education
echo   5 ^) Windows 10/11 Enterprise
echo   6 ^) Salir
echo.

if defined SUG_OPTION (
    echo Sugerencia segun tu sistema: se recomienda la opcion !SUG_OPTION!.
    echo.
)

set /p op=Seleccione una opcion [1-6]: 

if "%op%"=="1" set "KEY=VK7JG-NPHTM-C97JM-9MPGT-3V66T" & goto aplicar
if "%op%"=="2" set "KEY=6TP4R-GNPTD-KYYHQ-7B7DP-J447Y" & goto aplicar
if "%op%"=="3" set "KEY=DXG7C-N36C4-C4HTG-X4T3X-2YV77" & goto aplicar
if "%op%"=="4" set "KEY=YNMGQ-8RYV3-4PGQ3-C8XTP-7CFBY" & goto aplicar
if "%op%"=="5" set "KEY=NPPR9-FWDCX-D2C8J-H872K-2YT43" & goto aplicar
if "%op%"=="6" goto salir

echo.
echo Opcion invalida.
pause
goto menu

:aplicar
cls
echo ============================================
echo   Aplicando clave generica:
echo      %KEY%
echo ============================================
echo.
echo Ejecutando:
echo   changepk.exe /ProductKey %KEY%
echo.

changepk.exe /ProductKey %KEY%

echo.
echo Si no hubo errores, la clave se cambio correctamente.
echo Es posible que Windows pida reiniciar el equipo.
echo.
pause
goto menu

:salir
echo Saliendo...
timeout /t 2 >nul
endlocal
exit /b
