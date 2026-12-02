@echo off
rem ================================================================
rem  Empaqueta el simulador (Windows, Development) en C:\UE\Empaquetados
rem  Cada vez crea una carpeta NUEVA con fecha y hora, para que nunca
rem  se mezcle con builds antiguas.
rem  ANTES: guarda todo en Unreal (Archivo > Guardar todo) y CIERRA Unreal.
rem ================================================================
setlocal
set "UAT=C:\Program Files\Epic Games\UE_5.8\Engine\Build\BatchFiles\RunUAT.bat"
set "EXE=C:\Program Files\Epic Games\UE_5.8\Engine\Binaries\Win64\UnrealEditor-Cmd.exe"
set "PROY=%~dp0vrprueba.uproject"

tasklist /FI "IMAGENAME eq UnrealEditor.exe" 2>nul | find /I "UnrealEditor.exe" >nul
if %ERRORLEVEL%==0 (
  echo.
  echo Unreal Editor esta abierto. Guarda todo, cierralo y vuelve a ejecutar este archivo.
  echo ^(Si no, la build puede salir sin los ultimos cambios.^)
  pause
  exit /b 1
)

for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm"') do set "STAMP=%%i"
for %%A in ("%~dp0..\..") do set "PNAME=%%~nxA"
set "DEST=C:\UE\Empaquetados\%PNAME%_%STAMP%"
set "LOG=%DEST%\empaquetado_log.txt"
mkdir "%DEST%" 2>nul

echo Inicio %DATE% %TIME% > "%LOG%"
echo Proyecto: %PROY% >> "%LOG%"
echo Destino: %DEST% >> "%LOG%"
echo.
echo Proyecto: %PROY%
echo Destino : %DEST%\Windows
echo Empaquetando... puede tardar entre 20 y 60 minutos. No cierres esta ventana.

call "%UAT%" BuildCookRun "-project=%PROY%" -noP4 -utf8output -platform=Win64 -clientconfig=Development -installed -nocompile -nocompileuat -nocompileeditor -skipbuildeditor -build -cook -stage -package -pak -iostore -compressed -prereqs "-stagingdirectory=%DEST%" "-unrealexe=%EXE%" -unattended >> "%LOG%" 2>&1

echo Codigo de salida: %ERRORLEVEL% >> "%LOG%"
findstr /C:"BUILD SUCCESSFUL" "%LOG%" >nul
if %ERRORLEVEL%==0 (
  xcopy /Y /Q /I "%~dp0Extras_build\*" "%DEST%\Windows" >nul
  > "%DEST%\Windows\VERSION.txt" echo Build creada el %DATE% %TIME% desde %PROY%
  echo.
  echo LISTO: el juego esta en %DEST%\Windows
  explorer "%DEST%\Windows"
) else (
  echo.
  echo HA FALLADO. Revisa %LOG%
)
pause
