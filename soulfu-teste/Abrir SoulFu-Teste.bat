@echo off
rem Abre a versao de testes. Os jogos salvos ficam em SoulFu-Teste\saves,
rem separados dos jogos salvos do SoulFu normal.
if not exist "%~dp0saves" mkdir "%~dp0saves"
if not exist "%~dp0saves\.soulfu" mkdir "%~dp0saves\.soulfu"
set "SOULFU_HOME=%~dp0saves"
cd /d "%~dp0jogo"
start "" soulfu.exe
