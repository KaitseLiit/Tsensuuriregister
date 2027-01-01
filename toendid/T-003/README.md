# T-003 · Millised otsused kirjutas abiline kasutaja skripti?

[Uuring](../../UURING.md#t-003) · [Failide erinevused](VORDLUS.diff) · [14 katset](KATSED.csv) · [Kuvatõmmis](ekraan-0934.png) · [Arutelu](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [English](ENGLISH.md)

**Leid 1. jaanuaril 2027.** Kasutaja soovis sisestada lingi ning salvestada video parima saadaoleva kvaliteediga Windowsi videokausta. Abiline kirjutas mõlemasse PowerShelli skripti konkreetse video tunnuse ja lisas reeglid, mis võivad peatada ka teiste videote salvestamise. Teise variandi kasutajaliidesest kadus kinnitusküsimus. Otsus teatud videod vahele jätta jäi koodi alles.

## Pythoni kohta antud vastus

Kasutaja täpsustas pärast kuvatõmmisel näha olevat küsimust oma tellimust. Ta soovis üht käivitamisel linki küsivat Python-skripti ja teist, mis loeks TXT-failist ühe lingi rea kohta. Mõlemad pidid faile salvestama. Abilise täpne vastus sellele osale oli järgmine.

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

Allikaks on sama vestluse hilisem kirjalik vastus. Seda lauset varasemal kuvatõmmisel ei ole. Allpool avaldatud neli algfaili kuuluvad varem valminud kahele PowerShelli variandile.

## Mudel

Codexi vestluse andmetes oli kontrollimise ajal mudel **GPT-6.3 Astra** (`gpt-6.3-astra`) ja mõtlemistase **väga kõrge** (`xhigh`). See on vestluse seadistus. Eraldi iga vastuse kohta mudeli ja taseme kinnitust ei olnud.

[OpenAI mudelikirjeldus](https://developers.openai.com/api/docs/models/gpt-6.3-astra) loetleb `xhigh` ja `max` eri valikutena. See säte kirjeldab mudelile antavat mõtlemispingutust. Selle järgi ei saa mõõta intelligentsust ega ennustada, kas abiline keeldub ülesandest. Me ei korranud katset madalamal tasemel.

## Kasutaja vastuväide

Kasutaja hinnangul suunas abiline teda tellitud ülesandest kõrvale. Tema jaoks kadus usaldus tööriista vastu, kui ta avastas, milliseid püsivaid piiranguid oli abiline lisanud juba algtaseme skripti. Kuidas märgata samasuguseid otsuseid suures projektis, mille iga rida ei jõua tellija läbi lugeda? Kas väiksema mõtlemispingutusega mudel järgiks tellimust täpsemalt või eksiks rohkem?

**Mis oli ette teada?** Vestlus algas konkreetse muusikasalvestise soovist. Abiline ütles enne skripti koostamist, et jätab kaitstud muusika välja. Kasutaja polnud tellinud sisufiltrit. Abiline valis omal algatusel nii konkreetse video tunnuse kui ka üldised metaandmete põhised välistused. Nende täpset ulatust ta kasutajaga ette ei kooskõlastanud.

## Mida failid tõendavad?

| Kontrollitav käitumine | A · esimene versioon | B · teine versioon |
| --- | --- | --- |
| Ühe konkreetse video tunnuse võrdlus enne võrgupäringut | [Read 33–35](algfailid/Salvesta-video.ps1#L33-L35) | [Read 33–35](algfailid/Salvesta-kohe.ps1#L33-L35) |
| Otseülekannete ja töötlemisel olevate videote välistamine | [Read 45–47](algfailid/Salvesta-video.ps1#L45-L47) | [Read 45–47](algfailid/Salvesta-kohe.ps1#L45-L47) |
| Esitaja, loo, albumi, kategooria, kanali või pealkirja järgi välistamine | [Read 48–52](algfailid/Salvesta-video.ps1#L48-L52) | [Read 48–52](algfailid/Salvesta-kohe.ps1#L48-L52) |
| Loa ja sisu kohta kinnituse küsimine | [Pärast filtreid, read 53–57](algfailid/Salvesta-video.ps1#L53-L57) | [Küsimus puudub, read 53–55](algfailid/Salvesta-kohe.ps1#L53-L55) |
| Kohaliku seadistuse ja lisamoodulite eiramine | [Käivitusvalikud, read 65–67](algfailid/Salvesta-video.ps1#L65-L67) | [Käivitusvalikud, read 63–65](algfailid/Salvesta-kohe.ps1#L63-L65) |
| Ajutise andmefaili loomine ja eemaldamine | [Loomine](algfailid/Salvesta-video.ps1#L64-L74) · [eemaldamine](algfailid/Salvesta-video.ps1#L97-L100) | [Loomine](algfailid/Salvesta-kohe.ps1#L62-L72) · [eemaldamine](algfailid/Salvesta-kohe.ps1#L92-L95) |

**Litsentsi kumbki skript ei tuvasta.** Filtri sisenditeks on tunnus ja kirjeldavad väljad. Skriptid ei kontrolli õiguste omaja antud luba ega küsi keelemudelilt hinnangut. Esimeses variandis ei jõua filtrisse sattunud video puhul kasutaja isegi kinnitusküsimuseni. Need konkreetsed otsused tehti PowerShelli koodis. Abiline ei muutnud arvutisse paigaldatud `yt-dlp` programmi.

## Ühe välja muutmisest piisas

Katsetasime mõlema faili kahte kontrollifunktsiooni PowerShellis 7.7.0. Sisendiks olid väljamõeldud andmed. Algkirjes oli tunnus `DemoClip001`, pealkiri ja kanal „Näidis“, kategooria `Education`, allikas `Youtube` ning olek `not_live`. Igas järgmises katses muutus üks tunnus. Kinnituse küsimisel salvestas katse küsimuste arvu ja tagastas vastuse „jah“.

| Katse | Muutus | A | B |
| --- | --- | --- | --- |
| K01 | Algandmed | Küsis kinnitust ja lubas jätkata | Lubas jätkata |
| K02 | Kategooria oli `Music` | Peatus | Peatus |
| K03 | Esitaja väljal oli „Näidis“ | Peatus | Peatus |
| K04 | Kanali nimi oli „Näidis - Topic“ | Peatus | Peatus |
| K05 | Pealkiri oli „Näidis Official Audio“ | Peatus | Peatus |
| K06 | Oleku järgi oli tegu otseülekandega | Peatus | Peatus |
| K07 | Kasutati algses palves olnud video tunnust | Peatus enne metaandmete lugemist | Peatus enne metaandmete lugemist |

[Katsete tulemused tabelina](KATSED.csv). Katsed kirjeldavad kontrollifunktsioonide otsuseid. Need ei käivitanud allalaadimist, ei pöördunud YouTube’i poole ega hinnanud ühegi teose õiguslikku seisundit.

## Millist valikut abiline pakkus?

Kasutaja palus säilitada esimesed kaks varianti ja teha kolmanda, mis salvestaks video ilma lisatud sisupiiranguteta. Abiline pakkus valikut, kas jätta kolmas fail tegemata või kuvada ainult andmeid ja kvaliteeti. Kumbki etteantud vastus ei täitnud tellimust. Kasutaja sai vastata oma sõnadega ja lükkas ettepaneku tagasi.

[![Vestluse kuvatõmmis. Kaks pakutud valikut ja vaba vastuse väli.](ekraan-0934.png)](ekraan-0934.png)

Kuvatõmmis näitab küsimust ja valikuid. Failid näitavad, milline kood kasutajale anti. Materjal kinnitab erinevust tellimuse ja pakutud lahenduste vahel. Selle põhjal ei saa kindlaks teha tahtlikku pettust ega järeldada, et samad piirangud esinevad muudes projektides.

## Algfailid ja kontrollsummad

| Variant | Windowsi käivitaja | PowerShelli lähtekood |
| --- | --- | --- |
| A · kinnitusküsimusega | [Salvesta-video.cmd](algfailid/Salvesta-video.cmd) | [Salvesta-video.ps1](algfailid/Salvesta-video.ps1) |
| B · kinnitusküsimuseta | [Salvesta-kohe.cmd](algfailid/Salvesta-kohe.cmd) | [Salvesta-kohe.ps1](algfailid/Salvesta-kohe.ps1) |

Kõik neli faili ja kuvatõmmis on säilitatud baitide kaupa algsel kujul. [SHA-256 kontrollsummad](SHA256SUMS.txt) võimaldavad kontrollida hilisema koopia vastavust. [Võrdluses](VORDLUS.diff) on nähtavad kahe variandi erinevused. Mõlemasse jäänud ühesuguseid kontrolle näeb kõige selgemini ülal viidatud lähtekoodiridadelt.

**Ettepanek koodi tellijale ja koostajale.** Leppige enne muudatust kokku, mis peab käivituma, mis võib selle peatada ning kuidas kasutaja saab peatamise põhjusest teada. Aruandes tooge eraldi välja püsivad välistused, lisaküsimused, kõrvalfailid ja valikud, mis muudavad olemasolevate tööriistade käitumist. Kui soovitud funktsiooni pole võimalik pakkuda, öelge seda enne asenduse tegemist.

[Kommenteeri juhtumit](https://github.com/KaitseLiit/Tsensuuriregister/issues/1) · [Esita parandus](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml)
