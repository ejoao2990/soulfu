#!/usr/bin/env bash
# Gera o SoulFu-Teste (o jogo com o menu de testes) sem mudar o jogo normal.
#   gerar.sh [pasta de saida]     sem a pasta, o jogo fica em soulfu-teste/jogo
set -eu
aqui="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
projeto="$(dirname "$aqui")"
teste="$aqui"
[ $# -eq 0 ] || teste="$(cd "$1" && pwd)"
obra="$projeto/build/teste"
registro="$teste/ultima-geracao.txt"
cd "$projeto"

echo "1/3  Gerando o jogo..."
[ -f build/release/build.ninja ] || cmake --preset release > "$registro" 2>&1 || {
    tail -30 "$registro"; echo "ERRO: falta algum programa. Veja o LEIA-ME.txt."; exit 1; }
cmake --build --preset release --parallel > "$registro" 2>&1 || {
    tail -30 "$registro"; echo "ERRO: o jogo nao foi gerado."; exit 1; }

echo "2/3  Colocando o menu de testes em uma copia..."
rm -rf "$obra"
mkdir -p "$obra"
cp -r datadir "$obra/datadir"
bash "$aqui/aplicar_menu.sh" "$obra/datadir"
ferramenta() { cygpath -m "$(find build/release -name "$1.exe" -type f | head -1 | xargs realpath)"; }
w="$(cygpath -m "$obra")"
cmake "-DSSC=$(ferramenta ssc)" "-DSDP=$(ferramenta sdp)" "-DSLC=$(ferramenta slc)" \
    "-DDATADIR=$w/datadir" "-DLANGDIR=$(cygpath -m "$projeto")/language" \
    "-DSTAGE=$w/data" "-DOUTPUT=$w/datafile.sdf" -P cmake/PackData.cmake >> "$registro" 2>&1 || {
    tail -30 "$registro"; echo "ERRO: o menu de testes nao foi compilado."; exit 1; }

echo "3/3  Montando a pasta jogo..."
mkdir -p "$teste/jogo" "$teste/saves"
cp build/release/soulfu.exe "$obra/datafile.sdf" "$teste/jogo/" || {
    echo "ERRO: feche o SoulFu-Teste e tente de novo."; exit 1; }
# As DLLs do MSYS2 que o jogo usa (a SDL3 so existe quando a SDL2 e a sdl2-compat)
for dll in SDL2 libiconv-2 libjpeg-8 libogg-0 libvorbis-0; do cp "/ucrt64/bin/$dll.dll" "$teste/jogo/"; done
[ ! -f /ucrt64/bin/SDL3.dll ] || cp /ucrt64/bin/SDL3.dll "$teste/jogo/"
rm -rf "$obra"
echo "Pronto! Abra pelo arquivo 'Abrir SoulFu-Teste.bat'."
