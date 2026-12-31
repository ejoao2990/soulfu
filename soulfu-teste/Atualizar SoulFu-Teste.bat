@echo off
rem Gera o SoulFu-Teste de novo com as novidades do projeto.
rem Feche o SoulFu-Teste antes. Precisa do MSYS2 em C:\msys64 (veja o LEIA-ME.txt).
set MSYSTEM=UCRT64
set CHERE_INVOKING=1
cd /d "%~dp0"
C:\msys64\usr\bin\bash.exe -l ./gerar.sh
echo.
pause
