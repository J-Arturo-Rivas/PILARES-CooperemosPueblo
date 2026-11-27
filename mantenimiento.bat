@echo off
title Optimización del Sistema y Desfragmentador
color 0A

:: ------------------------------------------------------------
:: 1. VERIFICACIÓN DE PERMISOS DE ADMINISTRADOR
:: ------------------------------------------------------------
:: Este bloque comprueba si el script se está ejecutando con privilegios elevados.
:: Si no es así, muestra un mensaje y se cierra.
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ==========================================================
    echo  ERROR: Este script requiere permisos de Administrador.
    echo  Por favor, haz clic derecho sobre el archivo .bat y
    echo  selecciona "Ejecutar como administrador".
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
:: 2. LIMPIEZA DE ARCHIVOS TEMPORALES
:: ------------------------------------------------------------
echo [1/3] Eliminando archivos temporales del usuario...
:: Borra los archivos de la carpeta Temp del usuario actual.
del /q /f /s "%TEMP%\*" >nul 2>&1
echo       - Archivos temporales de usuario eliminados.
echo.

echo [2/3] Eliminando archivos temporales de Windows...
:: Borra los archivos de la carpeta Temp de Windows (requiere admin).
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
echo       - Archivos temporales de Windows eliminados.
echo.

:: ------------------------------------------------------------
:: 3. VACIADO DE LA PAPELERA DE RECICLAJE (OPCIONAL)
:: ------------------------------------------------------------
echo [3/3] Vaciando la Papelera de Reciclaje...
:: El comando "rd" elimina la papelera de reciclaje de la unidad C:.
:: Se usa /s /q para que sea silencioso y no pida confirmación.
rd /s /q C:\$Recycle.Bin >nul 2>&1
echo       - Papelera de Reciclaje vaciada.
echo.

echo ==========================================================
echo  LIMPIEZA COMPLETADA.
echo ==========================================================
echo.
echo Abriendo el Desfragmentador de Disco...
:: Pausa de 2 segundos para que el usuario lea el mensaje.
timeout /t 2 /nobreak >nul

:: ------------------------------------------------------------
:: 4. APERTURA DEL DESFRAGMENTADOR DE DISCO
:: ------------------------------------------------------------
:: "start" lanza la interfaz gráfica del desfragmentador (dfrgui.exe).
:: La ruta completa asegura que se encuentre en cualquier sistema.
start "" "%windir%\system32\dfrgui.exe"

:: El script finaliza aquí. El Desfragmentador quedará abierto
:: para que el usuario seleccione la unidad y realice la
:: desfragmentación u optimización manualmente.
exit
