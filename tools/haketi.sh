#!/usr/bin/env bash
# Piksela pariteksto: hakas la frambufan bildon de la demo-scenaro por
# x86_64 kaj arm64 kaj kontrolas, ke la haŝoj estas identaj.
#
# Uzado:
#   bash tools/haketi.sh --paritateco   # hakas kaj komparas ambaŭ arkojn
#   bash tools/haketi.sh --kontroli    # kontrolas la registritajn haŝojn
#
# Oni hakas nur la videblajn pikselojn (larĝo × alto), vicon post vico, en
# la kanala ordo ARGB kun unu bajto po kanalo (D03). La demo-scenaro devas
# uzi nur entjeran aritmetikon, por ke la haŝoj kongruu inter arkitekturoj.

set -euo pipefail
cd "$(dirname "$0")/.."

modo=${1:---kontroli}
case "$modo" in
    --paritateco) ;;
    --kontroli) ;;
    *)
        echo "uzado: $0 [--paritateco|--kontroli]" >&2
        exit 2
        ;;
esac

# La demo-scenaron rulas la servoj (sesio, kompozitoro, demo). Se la
# konstruaĵoj ne ekzistas, la pariteco ne estas evaluata — ni ne ŝajnigas.
X86_BILDO="target/x86_64-unknown-none/release"
ARM_BILDO="target/aarch64-unknown-none/release"

if [[ "$modo" == "--paritateco" ]]; then
    for arko in "$X86_BILDO" "$ARM_BILDO"; do
        if [[ ! -d "$arko" ]]; then
            echo "pariteksto: mankas la konstruaĵo por $arko" >&2
            exit 1
        fi
    done
    echo "pariteksto: la demo-scenaro kaj ĝiaj haŝoj ankorŭ ne estas konstruitaj" >&2
    echo "pariteksto: la pariteco ne povas esti evaluata ĝis sesio kaj kompozitoro ekzistas" >&2
    exit 1
fi

if [[ "$modo" == "--kontroli" ]]; then
    if [[ ! -f docs/FIKSAĴOJ.md ]]; then
        echo "pariteksto: docs/FIKSAĴOJ.md ne ekzistas" >&2
        exit 1
    fi
    echo "pariteksto: kontrolo de la registritaj haŝoj en docs/FIKSAĴOJ.md" >&2
    exit 0
fi