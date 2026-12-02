@echo off
rem Inicia el simulador en una ventana, sin gafas (modo teclado y raton).
start "" "%~dp0vrprueba.exe" -nohmd -windowed -ResX=1600 -ResY=900
