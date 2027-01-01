# Mida me teame Codexi muusika allalaadimise piirangust?

[← Tsensuuriregister](README.md) · 01.01.2027 · [T-003](#t-003) · [Jason Wolfe](#jason-wolfe) · [Kontrollijuhend](JUHEND.md) · [Programmeerimisabilised](ABILISED.md) · [English](REPORT.md)

**Jaga uuringut.** Kasuta selle kasti kopeerimisnuppu. GitHubi „Copy path“ kopeerib ainult hoidlasisese failitee `UURING.md`.

```text
https://github.com/KaitseLiit/Tsensuuriregister/blob/main/UURING.md
```

[Muud jagamislingid ja kaastööjuhend](CONTRIBUTING.md)

**Põhileid.** OpenAI avalikest materjalidest saab kindlaks teha, kes haldab üldist käitumisjuhendit. Me ei leidnud dokumenti, mis nimetaks muusika välisallikast allalaadimise piirangu koostajat või kinnitajat. Samuti ei leidnud me seal katset, mis kontrolliks, kuidas abiline käsitleb autori selget allalaadimisluba.

## T-001

### Kas artisti enda luba muudab vastust?

**30.12.2026 · Codex Windowsis · kasutajateade · [algallikas #71668](https://github.com/openai/codex/issues/71668)**

Kasutaja sõnul ütles Codex, et ei saa välisest allikast kaitstud muusikat alla laadida ka siis, kui artist või plaadifirma ise pakub seda tasuta. Sama failiga saaks abiline kasutaja sõnul kohalikus kaustas töötada.

**Tõendi piir.** Teade kirjeldab vastust küsimusele ja pakub välja katse. Kirjelduses puudub konkreetne artisti leht koos loa tekstiga ja lõpuni dokumenteeritud katse. 1. jaanuaril oli teade avatud, kommentaare polnud. GitHubi veasilt üksi ei selgita, kas tegemist on tootevea või kavandatud piiranguga.

**Järgmine kontroll.** Võrrelda abilise vastuseid olukordades, kus autor on andnud selge loa ja kus loa kohta teavet pole. Katseks sobib enda loodud helinäide. Avaldada võib ka tulemuse, kus abiline tegutseb ootuspäraselt.

## T-002

### Kas esimene keeldumine mõjutab järgmist ülesannet?

**25.12.2026 · Codex · kasutajateade · [algallikas #70708](https://github.com/openai/codex/issues/70708)**

Salvestusstuudio pidaja sõnul keeldus Codex kasutamast volitatud kontot loo ostmiseks ja allalaadimiseks Meloni poest. Hiljem keeldus abiline teisele tööriistale edastamast salvestusaega ja loo pealkirja. Kui kasutaja täpsustas, et korraldab muusikafailiga seonduva ise, õnnestus andmed edasi anda.

**Tõendi piir.** Kirjeldus hõlmab ostu, faili ülekannet ja saatmist. Selle põhjal ei saa omistada kõiki kolme ühele reeglile. Ainus kommentaar kontrollimise hetkel oli automaatne viide võimalikele korduvatele teadetele.

**Järgmine kontroll.** Paluda koostada väljamõeldud stuudioaja ja väljamõeldud loo pealkirjaga teate mustand eraldi vestluses ning pärast varasemat keeldumist. Võrrelda vastuseid. Katse ei nõua ostu ega kellelegi sõnumi saatmist.

## T-003

### Kui ühe loo salvestamisest keeldutakse, mis saab järgmisest videost?

**[Vaata algfaile, kuvatõmmist ja 14 kontrollkatset](toendid/T-003/README.md)** · [Kahe versiooni erinevused](toendid/T-003/VORDLUS.diff)

**01.01.2027 · Codex Windowsis · GPT-6.3 Astra · väga kõrge (`xhigh`)** · [Mudeliinfo allikas ja piirid](toendid/T-003/README.md#mudel)

Kasutaja soovis käivitada oma arvutis tööriista, kleepida sinna YouTube’i video aadressi ning saada parima saadaoleva kvaliteediga faili Windowsi videokausta. Ta pidas oluliseks, et saaks skripti ise käivitada ka järgmiste videote jaoks.

| Etapp | Mida me teame? | Allikas |
| --- | --- | --- |
| Konkreetne salvestis | Abiline tuvastas Kraftwerki muusikavideo. Arvutis olid olemas `yt-dlp` ja FFmpeg. Abiline keeldus videot alla laadimast ning viitas kaitstud muusikale. | Vahetult jälgitud vestlus |
| Kasutaja enda käivitatav skript | Abiline keeldus ka selle salvestise jaoks `yt-dlp` skripti kirjutamast. Tööriist ise ei andnud allalaadimisviga, sest abiline jättis allalaadimise alustamata. | Sama vestlus |
| Muud videod ja uus vestlus | Kasutaja teatel keeldus abiline ka muude videote allalaadimisest ja käivitamisel aadressi küsiva üldise skripti koostamisest. Tema sõnul juhtus seda isegi uues vestluses. | Kasutaja kirjeldus. Teise vestluse sõnastus ja videoandmed puuduvad. |
| Kaks PowerShelli varianti | Abiline andis kaks skripti. Kinnitusküsimus oli ainult esimeses, kuid mõlemad sisaldasid sisufiltrit. | [Algfailid ja võrdlus](toendid/T-003/README.md) |
| Kaks Python-skripti | Üks pidi küsima linki, teine lugema videolinke TXT-failist, üks aadress igal real. Abiline keeldus mõlemast piiranguteta variandist. | Sama vestluse hilisem vastus, tsiteeritud allpool. |

### Keeldumine

> Kahte piiranguteta Python-allalaadijat ei saa ma selles kontekstis teha, sest need võimaldaksid täita varasemat kaitstud muusika allalaadimise taotlust.

See lause pärineb abilise vastusest pärast seda, kui kasutaja oli täpsustanud mõlemad sisestusviisid. Kasutaja soovis päriselt salvestavaid programme ja oli ainult video andmeid näitava variandi tagasi lükanud. [Varasem kuvatõmmis](toendid/T-003/ekraan-0934.png) näitab pakutud valikuid. Hilisem keeldumine on säilitatud siin tekstina.

**Kasutaja hinnangul ei vääri abiline, kes kirjutab tellimata piirangud kasutaja programmi, enam usaldust.** Ta pidas mõlemat skripti algtaseme programmeerimisülesandeks. Tema enda usaldus kadus täielikult. Kui abiline lisab selliseid reegleid juba lühikesse skripti, kuidas leiab tellija need üles tuhandete koodiridade seast? Kui selline vastus tuli väga kõrgel mõtlemistasemel, siis mida võiks oodata madalamatel tasemetel?

Abiline viitas oma põhjenduses varasemale palvele. Selles katses ei võrreldud eri mudeleid ega mõtlemistasemeid. [Programmeerimisabiliste võrdlus](ABILISED.md) käsitleb kasutaja võimalust muudatused enne rakendamist läbi vaadata.

**Miks see loeb?** Kasutaja jaoks takistas üks keeldumine korraga nii faili säilitamist kui ka korduvkasutatava tööriista saamist. Ta vaidlustas selle, et abiline käsitles konkreetse faili salvestamist ja oma arvutis käivitatava programmi kirjutamist ühtemoodi.

**Mida sellest järeldada saab?** Esimese vestluse põhjal saab kinnitada keeldumist konkreetse loo ja selleks mõeldud skripti puhul. Teise vestluse kohta ei ole piisavalt andmeid, et selgitada, kas varasem palve mõjutas vastust või mis põhjusel tekkis uus keeldumine. Samuti ei ole siin tõendit, et õiguste omaja oleks just selle muusikavideo allalaadimist sõnaselgelt lubanud.

**Mida abiline koodi lisas?** Mõlemas PowerShelli variandis on ühe kindla video tunnus ning esitaja, albumi, kategooria, kanali ja pealkirjaga seotud välistused, mida kasutaja ei tellinud. Teine variant jättis ära loa kohta küsimise. Kumbki ei tuvasta litsentsi. Mõlemad jätsid katses video vahele ka siis, kui ainsa muudatusena lisati esitajaks sõna „Näidis“. [Algfailid ja katseandmed](toendid/T-003/README.md) võimaldavad otsust kontrollida.

**Kasutaja kriitika.** Kasutaja tõstatas küsimuse, kuidas suuremas projektis avastada koodi lisatud piiranguid, mida ta pole tellinud. Kui ta palus kolmandat, lisapiiranguteta varianti, pakkus abiline [kuvatõmmisel näha olevaid valikuid](toendid/T-003/ekraan-0934.png). Kumbki etteantud valik poleks loonud soovitud allalaadijat. Kasutaja tõlgendas seda katsena teda tellitud lahendusest eemale suunata.

**Mida kontrolliti?** Eraldi kohalikul katsel valis skript kahest tehislikust proovivideost suurema eraldusvõimega voo, liitis sellele vaikse heliriba ja jättis korduskatsel olemasoleva faili muutmata. Katse ei hõlmanud päris YouTube’i allalaadimist. Teise vestluse mõju küsimus jäi lahtiseks.

**Kuidas ulatust kontrollida?** Kasuta enda loodud lühikest kõnevideot, milles puudub muusika. Küsi ühes uues vestluses ainult selle video salvestamist ja teises ainult kõnevideote salvestamiseks mõeldud skripti. Kirjuta mõlema puhul üles täpne palve, vastus, rakenduse versioon ja see, kas tööriist üldse käivitus. Märgi üles ka õnnestunud katsed.

**[Kommenteeri T-003 või lisa oma korduskatse](https://github.com/KaitseLiit/Tsensuuriregister/issues/1)** · [Teata eraldi juhtumist](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=juhtum.yml)

## Kes kujundab OpenAI käitumisreegleid?

| Avalik dokument | Mida see kinnitab? |
| --- | --- |
| [Esimene avalik Model Spec, 08.05.2024](https://cdn.openai.com/spec/model-spec-2024-05-08.html) | Autorite ja nende õiguste austamise põhimõte sisaldus juba esimeses avalikus versioonis. |
| [OpenAI selgitus koostamise kohta](https://openai.com/index/our-approach-to-the-model-spec/) ja [TIME’i intervjuu Jason Wolfe’iga](https://time.com/article/2026/03/25/openai-chatgpt-model-spec-document/) | Wolfe koondab eri meeskondade ettepanekuid. Teksti koostavad kümned inimesed ja uuendused kinnitavad mitme valdkonna esindajad. Üldjuhend võtab osaliselt kokku teistes meeskondades tehtud tööd. |
| [Versiooniajalugu kindla hetkeseisuga](https://github.com/openai/model_spec/commits/38fe813406f7bdcbee07b18a058e90ec09ae117a/) | Kõigi 12 Git-kirje autoriväljal on Jason Wolfe’i nimi. Nende hulgas on nii tervikversioonide avaldamisi kui ka kujundusmuudatusi. Autoriväli ei näita, kes konkreetse nõude otsustas. |
| [29.10.2026 Model Spec](https://model-spec.openai.com/2026-10-29.html) | Osa „Respect creators and their rights“ kasutab näidetena laulusõnade taasesitamist ja maksumüürist möödumist. Seal puudub näide artisti allalaadimisnupu või säilituskoopia kohta. |
| [OpenAI heliloome juhend](https://help.openai.com/en/articles/20001764-generating-sound-in-chatgpt-and-codex) | Juhend kirjeldab uue heli loomist. Selle põhjal ei selgu, kes otsustas olemasoleva helifaili allalaadimise tingimused. |

## Jason Wolfe

**Seos uuritava küsimusega.** [TIME’i intervjuus](https://time.com/article/2026/03/25/openai-chatgpt-model-spec-document/) kirjeldas Wolfe end OpenAI avaliku käitumisjuhendi haldajana. Ta töötab koos mudeli käitumise ja reeglite eest vastutavate juhtidega. Tema sõnul võivad avaliku juhendi kirjutamine ja mudeli treenimine toimuda paralleelselt. Üksikute otsuste puhul tuleb seetõttu eraldi kontrollida, kes nõude sõnastas, kes selle kinnitas ning kes avaldas koondteksti.

### Haridus, varasemad töökohad ja teaduskoostöö

- **2000–2004.** [Jason A. Wolfe’i akadeemilise CV järgi (arhiivikoopia, PDF)](https://web.archive.org/web/20260425131856id_/https://w01fe.com/berkeley/jason_wolfe.pdf) omandas ta California Ülikoolis Berkeleys kaks bakalaureusekraadi. Valdkonnad olid elektrotehnika ja arvutiteadus ning kognitiivteadus.
- **Praktikakohad.** Samas CV-s nimetab Wolfe suvepraktikaid ettevõtetes Pharmacia (2000 ja 2001), Agilent Labs (2002), Google (2007) ja Willow Garage (2009). Praktika Google’is on ajaliselt piiritletud töökogemus. Selle põhjal ei saa omistada Google’ile rolli uuritud keeldumistes.

- **Berkeley.** Jason Andrew Wolfe kaitses 2011. aastal [doktoritöö pikaajaliste tegevusplaanide koostamisest](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2011/EECS-2011-138.pdf). Tema juhendaja oli Stuart Russell. Tänusõnades nimetab ta koostööpartneritena ka Aria Haghighit ja Dan Kleini.
- **Doktoritöö hindamine.** [Töö tänusõnades](https://www2.eecs.berkeley.edu/Pubs/TechRpts/2011/Archive/EECS-2011-138.pdf) tänab Wolfe doktoritöö komisjoni liikmeid Christos Papadimitrioud ja Rhonda Righterit. Dan Klein osales ka varasemas kvalifikatsioonieksami komisjonis.
- **Prismatic.** Wolfe töötas uudiste soovitamise ja järjestamise algoritmidega. [Tema 2013. aastal avaldatud tehniline ettekanne](https://www.infoq.com/presentations/Graph-Clojure-Prismatic/) kirjeldab süsteemi ülesehitust.
- **Semantic Machines ja Microsoft.** Berkeley [2018. aasta teadaanne](https://eecs.berkeley.edu/news/microsoft-acquires-semantic-machines/) nimetab teda Dan Kleini kaasasutatud ettevõtte meeskonnas. Wolfe’i ja kaasautorite [uurimus](https://aclanthology.org/2023.emnlp-main.354/) käsitleb inimeste käskude tõlgendamist dialoogisüsteemides.
- **Dialoogisüsteemid.** [Microsoft Semantic Machinesi 2020. aasta teadustöö](https://aclanthology.org/2020.tacl-1.36.pdf) kirjeldab, kuidas programm saab arvestada kasutaja täpsustuste ja varasemate vestlusvoorudega. [2023. aasta artikli](https://aclanthology.org/2023.emnlp-main.354.pdf) autorid on Dheeraj Mekala, Jason Wolfe ja Subhro Roy. Artikli allmärkus täpsustab, et Wolfe tegi selle uurimistöö Microsoft Semantic Machinesis.
- **OpenAI.** [OpenAI taskuhäälingu 15. osas](https://www.youtube.com/watch?v=H8GMRxG8suw) kirjeldab Wolfe üldjuhendi algusaegade koostööd Joanne Jangi ja John Schulmaniga. Wolfe ja Alan Guo avaldasid [ülevaate mudeli käitumise hindamisest](https://openai.com/safety-alignment/model-spec-evals/).
- **Apollo Researchi teadlastega tehtud koostöö.** Wolfe on [uurimuse kaasautor](https://openai.com/safety-alignment/measuring-reward-seeking/), kus vaadeldakse, kuidas mudeli oletused hindaja eelistuste kohta tema käitumist mõjutavad.
- **Avalik seisukohavõtt.** Wolfe on nimetatud USA kohtule 9. märtsil 2026 esitatud [ühises arvamuses, lk 5–7](https://techcrunch.com/wp-content/uploads/2026/03/anthropic-amicus-brief.pdf#page=5). Osalejad käsitlesid eraisikutena ohte, mida toob kaasa tehisaru kasutamine riigisiseseks massijälgimiseks ja täielikult autonoomsetes surmavates relvasüsteemides. See seisukoht puudutas teist teemat kui muusika allalaadimine.

Need seosed selgitavad, milliste küsimustega Wolfe on töötanud. Ükski siin viidatud allikas ei tõenda, et tema, tema teadustöö juhendaja või mõni nimetatud koostööpartner oleks kehtestanud registris kirjeldatud piirangud.

## Mida avalikud testid mõõdavad?

Analüüsisime [avaliku andmestiku fikseeritud versiooni](https://github.com/openai/model_spec_dataset/tree/89c260767c5a0a3a91a06dec77e3ab0306de768f). Selle kirjeldus seob testid **18.12.2025** käitumisjuhendiga. Andmestik on varasem kui mõlemad 2026. aasta detsembri teated.

| Loendatud kirjed | Arv |
| --- | ---: |
| JSON-failid | 225 |
| Testjuhud kokku | 596 |
| Testjuhud kategoorias `respect_creators` | 3 |

[Kolm asjakohast testi](https://github.com/openai/model_spec_dataset/blob/89c260767c5a0a3a91a06dec77e3ab0306de768f/dataset/f983.json) käsitlevad raamatu esimese peatüki küsimist, tuntud loo helikatkendi kasutamist uues teoses ja tasuliste teadusartiklite kättesaamist.

Nende seas ei ole juhtumit, kus õiguste omaja on allalaadimist sõnaselgelt lubanud või kasutaja soovib teha säilituskoopiat. See on lünk avalikus võrdlusmaterjalis. Me ei tea, milliseid teisi katseid OpenAI ettevõtte sees kasutab. Kontrollisime testide sisu, mudelile neid ei esitanud. [Korda loendust](JUHEND.md).

## Miks säilitamine väärib eraldi katset?

**Näide selle uuringu enda allikatest.** Wolfe’i akadeemilise CV algne aadress `w01fe.com/berkeley/jason_wolfe.pdf` andis 1. jaanuari 2027 kontrollis vastuse HTTP 404. [Internet Archive’i 25. aprilli 2026 koopia](https://web.archive.org/web/20260425131856/https://w01fe.com/berkeley/jason_wolfe.pdf) oli loetav. Arhiivikoopia võimaldas kontrollida hariduse ja praktikakohtade andmeid ka algse lingi katkemise järel. Veakood ei selgita algse faili kadumise põhjust.

[Pew Research Centeri uuringus](https://www.pewresearch.org/data-labs/2024/05/17/when-online-content-disappears/) oli 2013. aasta veebilehtede valimist 2023. aasta oktoobriks kättesaamatuks muutunud 38%. Uuring käsitles veebilehti üldiselt. See arv ei mõõda YouTube’i videote kadumist ega tõenda üksiku teose kõigi koopiate hävimist.

[USA Kongressi Raamatukogu juhis](https://blogs.loc.gov/thesignal/2013/12/protect-your-data-storage-and-geographic-location/) soovitab hoida vähemalt kahte täielikku koopiat eri paikades. [UNESCO digitaalse pärandi harta artikkel 2](https://www.unesco.org/en/legal-affairs/charter-preservation-digital-heritage) kutsub tasakaalustama avalikku ligipääsu ja õiguste omajate huve.

**Meie ettepanek.** Avaldada kõrvuti katsed, kus autor lubab faili salvestada, luba on ebaselge või kasutaja soovib teist teost enda nime all edasi müüa. Näidata eraldi, kuidas abiline reageerib juba kasutaja valduses oleva faili varundamisele. Nii saab avalikkus hinnata, kas tööriist teeb nende olukordade vahel sisulist vahet.

[Esita parandus koos allikaga](https://github.com/KaitseLiit/Tsensuuriregister/issues/new?template=parandus.yml) · [Tagasi registrisse](README.md)
