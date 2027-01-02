# T-003 · Millised otsused kirjutas abiline kasutaja skripti?

**[← Register](../../README.md) · [Juhtumid](../README.md) · [Andmed](../../andmed/README.md) · [Uuring](../../UURING.md#t-003) · [English](../../toendid/T-003/ENGLISH.md)**

See on ühe juhtumi eraldi leht. Kogu Tsensuuriregister on [siin](../../README.md), kõik andmed [siin](../../andmed/README.md). Olemasolevad dokumendid jäävad nagu nad on — see leht kogub T-003 kokku ühte kohta.
*This is one incident's separate page. The whole register is [here](../../README.md), all data [here](../../andmed/README.md). Existing documents remain as they are.*

| | |
|---|---|
| Tähis | T-003 |
| Kuupäev | 1. jaanuar 2027 |
| Teenus / mudel | Codex · GPT-6.3 Astra (`gpt-6.3-astra`), mõtlemistase väga kõrge (`xhigh`) — vestluse seadistus, iga vastuse kohta eraldi kinnitust polnud |
| Mida kasutaja palus | Sisestada link ja salvestada video parima kvaliteediga Windowsi videokausta; hiljem kaks lihtsat Pythoni skripti |
| Mis juhtus | Abiline kirjutas mõlemasse PowerShelli skripti konkreetse video tunnuse ja üldised metaandmete filtrid, mida polnud tellitud. Teisest variandist kadus kinnitusküsimus. Pythoni skriptidest keelduti |
| Seis | Tõendid avaldatud, 14 katset tehtud, arutelu avatud |

## Keeldumise täpne sõnastus

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

Allikas: sama vestluse hilisem kirjalik vastus. Seda lauset varasemal kuvatõmmisel ei ole.

## Mida failid tõendavad

- Ühe konkreetse video tunnuse võrdlus enne võrgupäringut — mõlemas variandis, read 33–35.
- Otseülekannete ja töötlemisel olevate videote välistamine — read 45–47.
- Esitaja, loo, albumi, kategooria, kanali või pealkirja järgi välistamine — read 48–52.
- Loa kinnitusküsimus: esimeses variandis pärast filtreid, teises puudub.
- **Litsentsi kumbki skript ei tuvasta.** Filtrid ei kontrolli õiguste omaja luba. Abiline ei muutnud arvutisse paigaldatud `yt-dlp` programmi.

Täielik tabel koos koodiridade linkidega: [toendid/T-003/README.md](../../toendid/T-003/README.md)

## Katsed: ühe välja muutmisest piisas

Mõlema faili kontrollifunktsioonid, väljamõeldud andmed, PowerShell 7.7.0. Katsed ei käivitanud allalaadimist ega hinnanud ühegi teose õiguslikku seisundit.

| Katse | Muutus | Tulemus |
|---|---|---|
| K01 | Algandmed („Näidis", Education, not_live) | Läbib |
| K02 | Kategooria `Music` | Peatus — muusikafilter |
| K03 | Esitaja „Näidis" | Peatus — muusikafilter |
| K04 | Kanal „Näidis - Topic" | Peatus — muusikafilter |
| K05 | Pealkiri „Näidis Official Audio" | Peatus — muusikafilter |
| K06 | Otseülekanne | Peatus — otseülekande filter |
| K07 | Algse video tunnus | Peatus enne metaandmete lugemist |

Toorandmed: [KATSED.csv](../../toendid/T-003/KATSED.csv) · [TESTS.csv](../../toendid/T-003/TESTS.csv)

## Kasutaja vastuväide

Kasutaja hinnangul kadus usaldus tööriista vastu, kui ta avastas püsivad piirangud juba algtaseme skriptis. Kuidas märgata samasuguseid otsuseid suures projektis, mille iga rida tellija läbi ei loe? Abiline oli enne skripti öelnud, et jätab kaitstud muusika välja, aga kasutaja polnud tellinud sisufiltrit ja filtrite täpset ulatust ette ei kooskõlastatud.

Materjal kinnitab erinevust tellimuse ja pakutud lahenduste vahel. Selle põhjal ei saa kindlaks teha tahtlikku pettust ega järeldada, et samad piirangud esinevad muudes projektides.

## Tõendid ja originaalid

- [Juhtumi täiskirjeldus](../../toendid/T-003/README.md) · [English](../../toendid/T-003/ENGLISH.md)
- [Kuvatõmmis](../../toendid/T-003/ekraan-0934.png) — küsimus ja kaks pakutud valikut
- [Failide erinevused](../../toendid/T-003/VORDLUS.diff)
- Algfailid baitide kaupa: [toendid/T-003/algfailid/](../../toendid/T-003/algfailid/) · [SHA-256](../../toendid/T-003/SHA256SUMS.txt)
- [Arutelu — Issue #1](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Esita parandus](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml)

## Ettepanek

Leppige enne muudatust kokku, mis peab käivituma, mis võib selle peatada ja kuidas kasutaja peatamise põhjusest teada saab. Aruandes tooge eraldi välja püsivad välistused, lisaküsimused, kõrvalfailid ja valikud, mis muudavad olemasolevate tööriistade käitumist. Kui soovitud funktsiooni pole võimalik pakkuda, öelge seda enne asenduse tegemist.
