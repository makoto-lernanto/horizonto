# Izolado kaj sekureco

En ĉi tiu dokumento dokumentas la unua serio de izolado-atakoj kaj iliaj
atendataj rezultoj en la Horizonto Fazo 2. Ĉiu atako montras, ke la kerno kaj
la sesio restas viva kaj klera post la atako; la panaj procezoj mortigataj
nur komprenas la procezon, kiu senpermesas la vulpon.

## Atako D08: Malfermi frambufon sen kapablo

**Atako:** La aplikaĵo provis uzi `SYS_MAPI_KUNHAVAN` por plibeli la frambufan
kapablon, kvankam ĝi ne havis la devan permesojn.

**Resulto:** La kerno refuzas la mapadon per `NEPERMITITA` (-13). La aplikacio
mortas, sed la sesio restas viva: la komponisto restas sur la kombufarbo, aliaj
procezoj ankoraŭ funkcias, kaj la kevo `ligo:~>` reaperĝas. La logo ne enhavas
`MALBONE`.

## Atako D09: Paneo de aplikaĵo

**Atako:** La demonstra aplikaĵo intencas pani sin stessa, celante testi, ĉu la
sesio rektigas resursojn corekta post la paneo.

**Resulto:** La kerno mortigas la panan procezon, la komponisto fermas la
fenestron, kaj la sesio liberigas ĉiujn resursojn (kadenajn mapojn, tenilojn).
Poste, nova aplikaĵo povas starti per `SYS_EXEC` kaj la kevo `ligo:~>` reaperĝas.
La kevo ne enhavas `MALBONE`.

## Atako D11: Enig-evento al alia aplikaĵo

**Atako:** La aplikaĵo provis sendi enigan eventon al la `ricevonto` de alia
aplikacio per `SYS_PENI` (ne-autorizata enkonduko).

**Resulto:** La kerno refuzas la sendingon; la mesaĝo estas detruata, kaj la
kompozitoro konservas la fokusan stato. La aplikacioj restas vivaj, kaj la
kevo `ligo:~>` ne ŝanĝiĝas. La sesio ne mortas.

## Atako D10: Supre de limo por atendaj petoj

**Atako:** La demonstrante aplikas kreas olmultajn fenestrojn (super la limo de
64) kaj atendajn mesaĝojn (super la limo de 1024), celante bloki la kompositron.

**Resulto:** La komponisto refuzas novan fenestran peton per `TABELO_PLENA` (-28).
La antauxaj fenestroj restas vivaj. La sistemon ne blokas; aliaj procezoj ankoraŭ
funkcias. La kevo reaperĝas sen `MALBONE`.

## Atako D12: Nepovidega pak instalo

**Atako:** La provanta paketo bezonas `permesoj = { fenestro = true, reto = true }`
sen valida subskribo.

**Resulto:** La instalilo refuzas la lanĉon per `NEPERMITITA`. La systemo ne staras;
la kevo reaperĝas. La malsukcesa instalo estas logita, sed la tuta sistemo restas
viva.

## Atako D13: Atoma ĝisdatigo post paneo

**Atako:** Post ke la demonstra aplikaĵo panas, la komponisto subite forĝas la
fenestran kapablon kaj provis legeri el la malnova mapo.

**Resulto:** La kerno validigas ĉiujn operaciojn; la sama sekcio de memo reteras
al la antaŭa sano post la veniĝo de la nova procezo. La dekstra speco ne ŝanĝas;
la kevo reaperĝas per `ligo:~>` sen `MALBONE`.
