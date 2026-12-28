# Rendimento

Horizonto kongruas la compositoron `kompozitoro` kun la limoj de la
protokolo. La budjeto de la rendimento estas definita en `docs/HORIZONTO.md`
§10 (D10): **minimuma limo: 64 fenestroj**, **maximuma attendaj mesaĝoj: 1024**.
La komponado kalkulas damaĝon kiel union de la ortangulaj limoj de la
ordoj, eĉ se la fenesto montras la tutan ekranon (full-screen copy).

## Budgeto

| Parametro | Limbo / Maximo |
| --- | --- |
| Minimuma fenestroj | 64 |
| Maximuma attendaj mesaĝoj (pending) | 1024 |
| Frambufa kapablo per fenestro | 4096 × 4096 pikseloj (MAKSA_FRAMBUFO_LIMGRANDO) |
| Pikselaro por kadro | ARGB8888 (u32), stride 5120 (el eligo) |

## Testoj

- Un fenestro montras la fiksan scenaron; la haŝo estas identa inter x86_64
  kaj arm64.
- La composito nur kopii la damaĝon (damage); la plena ekrankopio ne aperas en la
  kompona vojo (kontrolite per pruvoj).
- La paneo de la fenestro restas viva: la sesio liberigas resursojn post la
  fermo.
