#!/usr/bin/env bash
# Gera o datafile.sdf com o menu de testes, no Windows ou no Linux (Android).
#   dados.sh <pasta de build com as ferramentas prontas> <datafile.sdf de saida>
set -eu
aqui="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
projeto="$(dirname "$aqui")"
build="$(cd "$1" && pwd)"
saida="$2"
obra="$projeto/build/teste"

caminho() { if command -v cygpath > /dev/null; then cygpath -m "$1"; else echo "$1"; fi; }
ferramenta() {
    achada="$(find "$build" -type f \( -name "$1" -o -name "$1.exe" \) | head -1)"
    [ -n "$achada" ] || { echo "ERRO: falta a ferramenta $1 em $build" >&2; exit 1; }
    caminho "$achada"
}
ssc="$(ferramenta ssc)"; sdp="$(ferramenta sdp)"; slc="$(ferramenta slc)"

rm -rf "$obra"
mkdir -p "$obra"
cp -r "$projeto/datadir" "$obra/datadir"
bash "$aqui/aplicar_menu.sh" "$obra/datadir"
w="$(caminho "$obra")"
cmake "-DSSC=$ssc" "-DSDP=$sdp" "-DSLC=$slc" \
    "-DDATADIR=$w/datadir" "-DLANGDIR=$(caminho "$projeto")/language" \
    "-DSTAGE=$w/data" "-DOUTPUT=$w/datafile.sdf" -P "$(caminho "$projeto")/cmake/PackData.cmake"
cp "$obra/datafile.sdf" "$saida"
rm -rf "$obra"
