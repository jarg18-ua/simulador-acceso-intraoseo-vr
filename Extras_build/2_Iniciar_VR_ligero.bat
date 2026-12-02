@echo off
rem Igual que 1_Iniciar_VR pero con graficos mas ligeros. Usalo si va a tirones o marea.
start "" "%~dp0vrprueba.exe" -vr -ExecCmds="scalability 1,vr.PixelDensity 0.8"
