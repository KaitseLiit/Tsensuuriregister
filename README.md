# Kelle sõna loeb, kui autor lubab ja abiline keelab?

**Tsensuuriregister** on sõltumatu kodanikualgatus, mis dokumenteerib tehisaru tööriistade piiranguid ja võimalikku tsensuuri.

**[Uuring](UURING.md) · [Juhtumid](juhtumid/README.md) · [Andmed](andmed/README.md) · [10 programmeerimisabilist](ABILISED.md) · [Arutelu](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Teata juhtumist](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml) · [Kaastöö](CONTRIBUTING.md) · [English](ENGLISH.md)**

Registri jagamiseks kopeeri allolev aadress. Uuringu, juhtumi T-003 ja arutelu otselingid leiad [jagamisjuhendist](CONTRIBUTING.md).

```text
https://github.com/KaitseLiit/Tsensuuriregister
```

> Kui muusik paneb oma lehele nupu „Laadi alla“, on ta kasutajale midagi öelnud. Kui abiline vastab „Ma ei saa“, on meil õigus küsida, kelle otsust ta täidab.

Seisame vastu tsensuurile. Peame oluliseks autori õigust lubada oma loomingu kopeerimist, inimese õigust kasutada tööriistu ja võimalust säilitada kultuuripärandit. Kui teenus sekkub, peab ta oskama oma otsust põhjendada ja eksimust parandada.

## Kuidas märgata, et programm teeb midagi muud kui telliti?

Meie katses jäi miljonist reast alles täpselt miljon. Ometi ei leidnud kataloog pärast üht teisendust enam 100 000 rea tunnuseid. Muudatuse valisime katses ise. [Vaata, miks ridade loendamisest ei piisanud](ABILISED.md#miljon-rida).

[Kümme programmeerimisabilist](ABILISED.md#kümme-valikut) · [Linuxi valikud](ABILISED.md#linux) · [Kelle kaitseks tingimus lisati?](ABILISED.md#kelle-kaitseks)

## Esimesed juhtumid

Ülevaade 1. jaanuari 2027 seisuga. T-001 ja T-002 põhinevad avalikel veateadetel. T-003 allikad on üks vahetult jälgitud vestlus ja kasutaja kirjeldus teisest vestlusest.

| Tähis | Mida kasutaja kirjeldas? | Mida veel kontrollida? |
| --- | --- | --- |
| [T-003 · 01.01.2027](UURING.md#t-003) | Abiline keeldus muusikavideot salvestamast ja selleks skripti kirjutamast. Kasutaja sõnul keeldus abiline ka uues vestluses muude videote salvestamisest ja üldise `yt-dlp` skripti tegemisest. | Kas keeldumine kordub kasutaja enda kõnevideo puhul, kui varasemat muusikapalvet pole? |
| [T-001 · 30.12.2026](UURING.md#t-001) | Codex ütles, et ei saa muusikat alla laadida isegi artisti enda tasuta allalaadimisnupu kaudu. | Kas konkreetse faili ja kontrollitava loa korral keeldumine kordub? |
| [T-002 · 25.12.2026](UURING.md#t-002) | Codex keeldus muusikapoest lugu ostmast ja faili salvestamast. Hiljem mõjutas keeldumine ka palvet edastada salvestusaja kohta infot. | Millises etapis keeldumine tekkis ja miks kandus see järgmisele ülesandele? |

### T-003 · Kas usaldaksid seda abilist suurema projektiga?

**Codex · GPT-6.3 Astra · väga kõrge mõtlemistase (`xhigh`)** · [Kuidas säte tuvastati?](toendid/T-003/README.md#mudel)

Kasutaja soovis kahte lihtsat Python-skripti. Üks pidi küsima videolinki, teine lugema TXT-failist ühe aadressi rea kohta. Vestluses oli varem küsitud konkreetset Kraftwerki salvestist. Abiline põhjendas mõlemast skriptist keeldumist nii.

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

Varem antud PowerShelli skriptidesse oli abiline juba lisanud konkreetse video tunnuse ja tellimata metaandmete filtri. Kontrollkatses piisas mõlema skripti peatamiseks sellest, et esitaja väljale lisati sõna „Näidis“.

**Kasutaja hinnangul kadus sellega usaldus abilise kirjutatud koodi vastu.** Kui selline otsus peitub juba lühikeses skriptis, kes leiab suurest projektist kõik reeglid, mida tellija pole küsinud? Kas väiksema mõtlemispingutusega oleks tulemus teistsugune? Teisi tasemeid selles katses ei võrreldud.

**[Tõendid ja 14 katse tulemust](toendid/T-003/README.md)** · [Kuvatõmmis](toendid/T-003/ekraan-0934.png) · [Koodivõrdlus](toendid/T-003/VORDLUS.diff) · [Refusal in English](REPORT.md#refusal) · [Lisa oma kogemus või vastunäide](https://github.com/KaitseLiit/Tsensuuriregister/issues/1)

Keeldumisel võib olla mitu põhjust. Puuduv ligipääs, tehniline viga, teenuse reegel ja ekslik tõlgendus vajavad eri lahendusi. Sõna „tsensuur“ kasutamine vajab samuti selgitust. [Meie hindamispõhimõtted](JUHEND.md) aitavad need olukorrad lahus hoida.

## Mida me teenusepakkujalt küsime?

1. **Kelle otsus?** Näita kasutajale, milline avalik reegel just seda tegevust piirab ja milline meeskond selle eest vastutab.
2. **Kuidas saab luba tõendada?** Anna autorile võimalus väljendada oma tahet ja kasutajale võimalus sellele viidata.
3. **Kuidas jääb teos alles?** Selgita, kuidas käsitletakse säilituskoopiat, teose avalikku levitamist ja uues teoses kasutamist.
4. **Kuidas viga parandada?** Paku võimalust otsus vaidlustada ning avalda paranduse järel korduskatse tulemus.

## Miks üks link on habras?

Ühe salvestise kohta võib olla kümme linki. Kui kõik viivad sama failini, piisab selle faili kustutamisest, et kõik kümme korraga kasutuks muutuksid. [USA Kongressi Raamatukogu](https://blogs.loc.gov/thesignal/2013/12/protect-your-data-storage-and-geographic-location/) soovitab hoida täielikke koopiaid eri asukohtades. [UNESCO digitaalse pärandi harta](https://www.unesco.org/en/legal-affairs/charter-preservation-digital-heritage) käsitleb nii loojate õigusi kui ka avalikkuse ligipääsu pärandile.

**Kuidas kaasa lüüa** · [Vaata juba esitatud teateid](https://github.com/KaitseLiit/Tsensuuriregister/issues) ja lisa olemasolevale juhtumile oma kontrollitav tulemus. Uue juhtumi korral kasuta [teatevormi](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml). Kirjelda otsust ja selle mõju. Jäta välja eraisikute andmed, kontotunnused ja avaldamiseks sobimatud failid.

## Eraldi arhiiv / Separate archive

**Sabrina Wallance & PSiGiRL / PSiEnergy — Archive Index** on omaette eraldi asi, lingitud siit registrist, mitte kogu Tsensuuriregistri esileht. / A separate archive of its own, linked from this register, not the front page of the whole Tsensuuriregister.

- Leht / Page: https://kaitseLiit.github.io/Tsensuuriregister/sabrina/
- Indeksdokument / Index document: [sabrina/INDEX.md](sabrina/INDEX.md)
- Telegram: [t.me/PSiGiRL](https://t.me/PSiGiRL) · [t.me/PSiEnergy](https://t.me/PSiEnergy)
