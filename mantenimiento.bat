@echo off
setlocal EnableExtensions
title Optimización del Sistema + Verificación de Safe Exam Browser
color 0A

set "SEB_INSTALLED=0"

:: ------------------------------------------------------------
:: 1. VERIFICACIÓN DE PERMISOS DE ADMINISTRADOR
:: ------------------------------------------------------------
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ==========================================================
    echo  ERROR: Este script requiere permisos de Administrador.
    echo  Haz clic derecho sobre el archivo .bat y selecciona
    echo  "Ejecutar como administrador".
    echo ==========================================================
    echo.
    pause
    exit /b
)

echo.
echo ==========================================================
echo  INICIANDO OPTIMIZACIÓN BÁSICA DEL SISTEMA
echo ==========================================================
echo.

:: ------------------------------------------------------------
:: 2. LIMPIEZA
:: ------------------------------------------------------------
echo [1/4] Eliminando archivos temporales del usuario...
del /q /f /s "%TEMP%\*" >nul 2>&1
echo       - Archivos temporales de usuario eliminados.
echo.

echo [2/4] Eliminando archivos temporales de Windows...
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
echo       - Archivos temporales de Windows eliminados.
echo.

echo [3/4] Vaciando la Papelera de Reciclaje...
rd /s /q C:\$Recycle.Bin >nul 2>&1
echo       - Papelera de Reciclaje vaciada.
echo.

:: ------------------------------------------------------------
:: 3. VERIFICACIÓN DE SAFE EXAM BROWSER
:: ------------------------------------------------------------
echo [4/4] Verificando si Safe Exam Browser esta instalado...
echo.

if exist "%ProgramFiles%\SafeExamBrowser\SafeExamBrowser.exe" set "SEB_INSTALLED=1"
if exist "%ProgramFiles%\SafeExamBrowser\SafeExamBrowser.Client.exe" set "SEB_INSTALLED=1"
if exist "%ProgramFiles(x86)%\SafeExamBrowser\SafeExamBrowser.exe" set "SEB_INSTALLED=1"
if exist "%ProgramFiles(x86)%\SafeExamBrowser\SafeExamBrowser.Client.exe" set "SEB_INSTALLED=1"

reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" /s /f "Safe Exam Browser" /d >nul 2>&1
if not errorlevel 1 set "SEB_INSTALLED=1"

reg query "HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall" /s /f "Safe Exam Browser" /d >nul 2>&1
if not errorlevel 1 set "SEB_INSTALLED=1"

reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall" /s /f "Safe Exam Browser" /d >nul 2>&1
if not errorlevel 1 set "SEB_INSTALLED=1"

if "%SEB_INSTALLED%"=="1" (
    echo       [OK] Safe Exam Browser ESTA instalado.
) else (
    echo       [ADVERTENCIA] Safe Exam Browser NO esta instalado
    echo       o no se ha podido detectar.
    echo.
    echo       Descargalo desde:
    echo       https://safeexambrowser.org/download_en.html
)
echo.

echo ==========================================================
echo  LIMPIEZA Y VERIFICACION COMPLETADAS.
echo ==========================================================
echo.
echo Abriendo el Desfragmentador / Optimizador de Disco...
timeout /t 2 /nobreak >nul

:: ------------------------------------------------------------
:: 4. APERTURA DEL DESFRAGMENTADOR / OPTIMIZADOR DE DISCO
:: ------------------------------------------------------------
start "" "%windir%\system32\dfrgui.exe"

:: ------------------------------------------------------------
:: 5. ESPERAR A QUE EL USUARIO PRESIONE ENTER
:: ------------------------------------------------------------
echo.
echo ==========================================================
echo  La ventana permanecera abierta hasta que presiones ENTER.
echo ==========================================================
echo.
set /p "=Presiona ENTER para cerrar esta ventana..." dummy=

exit
