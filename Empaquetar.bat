@echo off
rem Empaqueta el simulador para Windows (Development). CIERRA UNREAL EDITOR ANTES.
rem Resultado: C:\Users\pcjot\TFG_Empaquetado\Windows   Registro: Saved\empaquetado_log.txt
setlocal
set "UAT=C:\Program Files\Epic Games\UE_5.8\Engine\Build\BatchFiles\RunUAT.bat"
set "PROY=%~dp0vrprueba.uproject"
set "DEST=%USERPROFILE%\TFG_Empaquetado"
set "LOG=%~dp0Saved\empaquetado_log.txt"
echo Inicio %DATE% %TIME% > "%LOG%"
echo UAT=%UAT% >> "%LOG%"
echo PROY=%PROY% >> "%LOG%"
echo Empaquetando... puede tardar entre 20 y 60 minutos la primera vez. No cierres esta ventana.
call "%UAT%" BuildCookRun "-project=%PROY%" -noP4 -utf8output -platform=Win64 -clientconfig=Development -installed -nocompile -nocompileuat -nocompileeditor -skipbuildeditor -build -cook -stage -package -pak -iostore -compressed -prereqs -archive "-archivedirectory=%DEST%" "-unrealexe=C:\Program Files\Epic Games\UE_5.8\Engine\Binaries\Win64\UnrealEditor-Cmd.exe" -unattended >> "%LOG%" 2>&1
set "RES=%ERRORLEVEL%"
echo Codigo de salida: %RES% >> "%LOG%"
findstr /C:"BUILD SUCCESSFUL" "%LOG%" >nul
if %ERRORLEVEL%==0 (xcopy /Y /Q /I "%~dp0Extras_build\*" "%DEST%\Windows" >nul & echo. & echo LISTO: el juego esta en %DEST%\Windows) else (echo. & echo HA FALLADO. Revisa Saved\empaquetado_log.txt)
pause
