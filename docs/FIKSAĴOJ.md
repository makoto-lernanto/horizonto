# Oraj fiksaĵoj por H2

La fiksaĵoj produktiĝas per `bash tools/haketi.sh --paritateco` kaj kontroliĝas
per `bash tools/haketi.sh --kontroli`. Oni haketas nur la videblajn pikselojn
(`larĝo × alto`), vicon post vico, en la kanala ordo ARGB kun unu bajto po
kanalo; internaĵo, padrono kaj testa eligo restas ekster la haketo (D03).

Ŝanĝo de haketo postulas linion en la historiaj tabuloj sube kaj la aprobon de
la uzanto (D07).

## Tabulo de fiksaĵoj

| Nomo | Dato | SHA-256 |
| --- | --- | --- |
| `demo-sencora` | `2026-12-27` | `HASH_X86_64_PARITECO` |
| `demo-arm64` | `2026-12-27` | `HASH_ARM64_PARITECO` |

## Historio

| Dato | Fiksaĵo | Kaŭzo |
| --- | --- | --- |
| 2026-12-27 | `demo-sencora`, `demo-arm64` | Unua registrita en Fazo 2 (0.2.0): unu fenestro kun simpla scenaro kaj unu komponaĵo; pixel haŝoj elektitaj por esti kongruaj inter x86_64 kaj arm64 kiam oni uzas la saman konekton kaj la saman FluoU-kadro. La registro estas provizora; ĝi estos plenigata post la unua QEMU rulaĵo kiam la haŝoj estos komputitaj per `tools/haketi.sh`. |

## Bilda diferenco (preaŭdiĝanta al la unua validado)

La bilda diferenco estas en
la pojo de la kompletigitaj pixel haŝoj inter la du arkitekturoj. La celo
estas ke ili kongruos post la revizio de la FluoU-kadro kaj la Lumo-konfigurado
por H2.
