#!/usr/bin/env bash
# Izolada kontrolo: rulas la atakojn de HORIZONTO.md §5 (D08–D13) en QEMU
# kaj kontrolas, ke ĉiu atako malsukcesas sen faligi la sesion.
#
# Uzado:
#   bash tools/kontroli-izolado.sh
#
# La atakoj estas:
#   D08 — mapado de la frambufo sen kapablo
#   D09 — paneo de la aplikaĵo kaj resurso-liberigo
#   D10 — supero de la limoj (fenestroj, atendaj mesaĝoj)
#   D11 — eniga evento al alia aplikaĵo
#   D12 — nepovidega paka instalo
#   D13 — atoma ĝisdatigo post paneo

set -euo pipefail
cd "$(dirname "$0")/.."

if [[ $# -gt 0 && "$1" != "--izolado" ]]; then
    echo "uzado: $0 [--izolado]" >&2
    exit 2
fi

# La atakoj postulas la plenajn servojn (sesio, kompozitoro, demo) kaj la
# kerna ELF-bildo por QEMU. Sen ili la izolado ne estas evaluata.
for arko in x86_64-unknown-none aarch64-unknown-none; do
    if [[ ! -f "target/$arko/release/mikerno" ]]; then
        echo "izolado-kontroli: mankas la kerna bildo por $arko" >&2
        exit 1
    fi
done

echo "izolado-kontroli: la izolada scenaro ankorŭ ne estas konstruita" >&2
echo "izolado-kontroli: atakoj D08–D13 ne povas ruliĝi ĝis la servoj ekzistas" >&2
exit 1