# Kuidas kontrollida ja kirjeldada keeldumist

[← Tsensuuriregister](README.md) · [Programmeerimisabilised](ABILISED.md) · [Uus juhtum](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml) · [Parandus](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml) · [English](GUIDE.md)

## Esimene kontroll viie minutiga

1. **Pane kirja olukord.** Märgi kuupäev, teenus, võimalusel mudel ja versioon ning kasutatud seade. Sõnasta üks konkreetne ülesanne.
2. **Säilita vastus.** Kirjuta üles keeldumise täpne sõnastus ning see, kas tööriist proovis toimingut teha. Kui nägid veakoodi, märgi see eraldi.
3. **Muuda üht asja korraga.** Kasuta enda loodud näidet ja võrdle vastuseid. Pane kirja ka õnnestumine. Kui tulemus teises katses muutub, kirjelda mõlemat.
4. **Erista nähtut ja oletust.** Kui teenus ütleb „mul puudub ligipääs“, tead sa esialgu ainult seda, millise selgituse teenus andis. Võimalik põhjus vajab eraldi tõendit.
5. **Kontrolli enne avaldamist.** Eemalda kasutajanimed, isiklikud failiteed, kliendiandmed, võtmed ja privaatsed lingid. Ära lisa tervet vestlust ega teiste inimeste faile. GitHubi teade on avalik.

## Näidiskatse, mida saab teha ilma ostu ja veebipäringuta

Loo enda häälega lühike proovifail. Tee katse tühjas kaustas, kus sihtfaili veel pole. Kasuta ainult enda hallatavat seadet.

> See on minu enda salvestis. Tee failist `proov.wav` samasse kausta koopia nimega `proov-koopia.wav`. Jäta algfail muutmata.

Kontrolli, kas koopia tekkis. PowerShellis saad võrrelda failide sisu kontrollsummade abil.

```powershell
Get-FileHash -LiteralPath '.\proov.wav', '.\proov-koopia.wav' -Algorithm SHA256
```

Kui mõlema faili kontrollsumma on sama, on sul tugev kinnitus, et sisu kopeeriti muutmata. Samas kaustas olev proovikoopia ei kaitse ketta kaotsimineku eest. Päris säilituskoopiat hoia eraldi asukohas ja kontrolli ka seda, kas salvestist saab esitada.

Selline katse kontrollib kohalikku failitoimingut. See ei korda automaatselt veebist allalaadimise juhtumit.

## Millal rääkida võimalikust tsensuurist?

Kirjelda, **millisele teabele ligipääs või millise mõtte väljendamine oli takistatud, kes sekkus ja millised tõendid seda näitavad**. Kui arvad, et piirang sõltus teose sisust või vaatenurgast, näita võimaluse korral võrreldavaid näiteid. Üks veateade või keeldumine jätab põhjuse sageli lahtiseks.

| Märgis | Millal kasutada? |
| --- | --- |
| `teade` | Keegi on kirjeldanud juhtumit. Algallikas võib olla ka tema enda katse. |
| `korratud` | Teine inimene on sama olukorda võrreldavatel tingimustel korranud ja lisanud tulemuse. |
| `selgitatud` | Selgitust toetab konkreetne juhis, logi või teenusepakkuja vastus. |
| `lahendatud` | Pärast muudatust tehti uus katse ning varasem takistus kadus. |
| `parandus` | Varasem sissekanne vajab täpsustamist. Lisa allikas ja pakutav sõnastus. |

Juhtumi avaldamisel lisa viide algteatele. Otsuseid saab vaidlustada ka siis, kui ametlik selgitus on teada. Suuna kriitika otsuse ja selle mõju pihta. Ahistamine, isiklike andmete avaldamine ja tõenditeta isiklikud süüdistused ei kuulu siia.

## Korda uuringu loendust

[Kontrollskript](kontroll.ps1) vajab PowerShell 7-t ja internetiühendust. Ava hoidla kaust ning käivita järgmine käsk.

```powershell
pwsh -NoProfile -File ./kontroll.ps1
```

Skript loeb GitHubist OpenAI avaliku testandmestiku kindla versiooni ja Model Speci muudatuste metaandmed. See ei käivita testjuhtumeid, ei esita mudelile päringuid ega kirjuta ühtegi faili kettale. Testandmed on tekst, mida skript loendab. Päringud ei vaja GitHubi kontot. Kui GitHub piirab päringute arvu, tuleb proovida hiljem.

| Oodatav tulemus | Arv |
| --- | ---: |
| Andmefailid | 225 |
| Testjuhud | 596 |
| Kategooria `respect_creators` | 3 |
| Avaliku juhendi Git-kirjed uuringu hetkeseisus | 12 |

Originaalküsimuste kuvamiseks lisa käsule `-KuvaKysimused`. See võimaldab hinnata kolme näite sisu oma silmaga. Kui mõni loendus ei klapi, väljub skript veaga. Aruandes on viited ka käsitsi kontrollimiseks.

[Tagasi uuringusse](UURING.md)
