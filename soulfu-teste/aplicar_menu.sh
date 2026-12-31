#!/usr/bin/env bash
# Coloca o menu de testes em uma COPIA da pasta datadir do jogo.
#   aplicar_menu.sh <copia do datadir>
set -eu
export LC_ALL=C      # Mesma ordem e mesmos bytes em qualquer computador
aqui="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dados="$1"
cp "$aqui/WTESTE.SRC" "$dados/WTESTE.SRC"

# NOMESALA.SRC: o nome de cada sala do mapa, tirado do MAPGEN.SRC
{
    printf 'int Nome(int srf)\n'
    grep -v '^ *//' "$dados/MAPGEN.SRC" | grep -o '"FILE:[A-Z0-9]*\.SRF"' | sort -u | while IFS= read -r sala; do
        nome="${sala#\"FILE:}"; nome="${nome%.SRF\"}"
        printf '  if(srf == %s)\n    return "%s"\n' "$sala" "$nome"
    done
    printf '  return "Sala"\n\n//----\n'
} > "$dados/NOMESALA.SRC"

# Duas linhas a mais no painel de mensagens, que fica aberto durante o jogo todo
awk '
    { print }
    /^  SystemSet\(SYS_MESSAGESIZE, 0, 0, sizex\)/ { print "  WTESTE.Gancho()"; a++ }
    /^    WindowString\(WHITE, 0\.0, 0\.1, StringLanguage\(LANG_MESSAGE\)\)/ { print "    WTESTE.Botao(titlesize)"; b++ }
    END { if(a != 1 || b != 1) exit 1 }
' "$dados/WMESSAGE.SRC" > "$dados/WMESSAGE.NEW" || {
    echo "ERRO: o WMESSAGE.SRC mudou e o menu de testes nao encaixa mais nele."; exit 1; }
mv "$dados/WMESSAGE.NEW" "$dados/WMESSAGE.SRC"
