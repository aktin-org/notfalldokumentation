# Medikamente (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Medikamente (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Medikamente](ValueSet-aktin-vs-medikamente.md)
* [Medikamente und Infusionen (DIVI/MIND 7.1)](ValueSet-aktin-vs-prae-medikamente-infusionen.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-medikamente",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.83"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_medikamente",
  "title" : "Medikamente (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14",
  "publisher" : "AKTIN e.V.",
  "contact" : [{
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org"
    }]
  },
  {
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org/"
    }]
  }],
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Medikamente“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Medikamentengabe.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 446,
  "concept" : [{
    "code" : "1001iv",
    "display" : "Fentanyl i.v."
  },
  {
    "code" : "1001io",
    "display" : "Fentanyl i.o."
  },
  {
    "code" : "1001im",
    "display" : "Fentanyl i.m."
  },
  {
    "code" : "1001sc",
    "display" : "Fentanyl s.c."
  },
  {
    "code" : "1001nl",
    "display" : "Fentanyl nasal"
  },
  {
    "code" : "1001sl",
    "display" : "Fentanyl sublingual/bukkal"
  },
  {
    "code" : "1001td",
    "display" : "Fentanyl transdermal"
  },
  {
    "code" : "1002iv",
    "display" : "Morphin i.v."
  },
  {
    "code" : "1002io",
    "display" : "Morphin i.o."
  },
  {
    "code" : "1002im",
    "display" : "Morphin i.m."
  },
  {
    "code" : "1002sc",
    "display" : "Morphin s.c."
  },
  {
    "code" : "1002nl",
    "display" : "Morphin nasal"
  },
  {
    "code" : "1002po",
    "display" : "Morphin oral"
  },
  {
    "code" : "1002td",
    "display" : "Morphin transdermal"
  },
  {
    "code" : "1003iv",
    "display" : "Piritramid i.v."
  },
  {
    "code" : "1003io",
    "display" : "Piritramid i.o."
  },
  {
    "code" : "1003im",
    "display" : "Piritramid i.m."
  },
  {
    "code" : "1003sc",
    "display" : "Piritramid s.c."
  },
  {
    "code" : "1004iv",
    "display" : "Sufentanil i.v."
  },
  {
    "code" : "1004io",
    "display" : "Sufentanil i.o."
  },
  {
    "code" : "1004nl",
    "display" : "Sufentanil nasal"
  },
  {
    "code" : "1004sl",
    "display" : "Sufentanil sublingual/bukkal"
  },
  {
    "code" : "1005iv",
    "display" : "anderes Opioid i.v."
  },
  {
    "code" : "1005io",
    "display" : "anderes Opioid i.o."
  },
  {
    "code" : "1005im",
    "display" : "anderes Opioid i.m."
  },
  {
    "code" : "1005sc",
    "display" : "anderes Opioid s.c."
  },
  {
    "code" : "1005nl",
    "display" : "anderes Opioid nasal"
  },
  {
    "code" : "1005po",
    "display" : "anderes Opioid oral"
  },
  {
    "code" : "1005sl",
    "display" : "anderes Opioid sublingual/bukkal"
  },
  {
    "code" : "1005rl",
    "display" : "anderes Opioid rektal"
  },
  {
    "code" : "1005td",
    "display" : "anderes Opioid transdermal"
  },
  {
    "code" : "1006iv",
    "display" : "Metamizol i.v."
  },
  {
    "code" : "1006io",
    "display" : "Metamizol i.o."
  },
  {
    "code" : "1006po",
    "display" : "Metamizol oral"
  },
  {
    "code" : "1007iv",
    "display" : "Paracetamol i.v."
  },
  {
    "code" : "1007io",
    "display" : "Paracetamol i.o."
  },
  {
    "code" : "1007po",
    "display" : "Paracetamol oral"
  },
  {
    "code" : "1007rl",
    "display" : "Paracetamol rektal"
  },
  {
    "code" : "1008iv",
    "display" : "Oxycodon i.v."
  },
  {
    "code" : "1008io",
    "display" : "Oxycodon i.o."
  },
  {
    "code" : "1008sc",
    "display" : "Oxycodon s.c."
  },
  {
    "code" : "1008po",
    "display" : "Oxycodon oral"
  },
  {
    "code" : "1008sl",
    "display" : "Oxycodon sublingual/bukkal"
  },
  {
    "code" : "1009iv",
    "display" : "Ketamin/Esketamin i.v."
  },
  {
    "code" : "1009io",
    "display" : "Ketamin/Esketamin i.o."
  },
  {
    "code" : "1009im",
    "display" : "Ketamin/Esketamin i.m."
  },
  {
    "code" : "1009sc",
    "display" : "Ketamin/Esketamin s.c."
  },
  {
    "code" : "1009nl",
    "display" : "Ketamin/Esketamin nasal"
  },
  {
    "code" : "1009ih",
    "display" : "Ketamin/Esketamin inhalativ"
  },
  {
    "code" : "1009rl",
    "display" : "Ketamin/Esketamin rektal"
  },
  {
    "code" : "1010iv",
    "display" : "NSAID (z.B. Ibuprofen, Diclofenac) i.v."
  },
  {
    "code" : "1010io",
    "display" : "NSAID (z.B. Ibuprofen, Diclofenac) i.o."
  },
  {
    "code" : "1010po",
    "display" : "NSAID (z.B. Ibuprofen, Diclofenac) oral"
  },
  {
    "code" : "1010rl",
    "display" : "NSAID (z.B. Ibuprofen, Diclofenac) rektal"
  },
  {
    "code" : "1011sc",
    "display" : "Lokalanästhetikum (z.B. Lidocain) s.c."
  },
  {
    "code" : "1011td",
    "display" : "Lokalanästhetikum (z.B. Lidocain) transdermal"
  },
  {
    "code" : "1097xx",
    "display" : "vorbehandelt mit Analgetika (sämtliche Applikationsformen)"
  },
  {
    "code" : "1098iv",
    "display" : "sonstiges Analgetikum i.v."
  },
  {
    "code" : "1098io",
    "display" : "sonstiges Analgetikum i.o."
  },
  {
    "code" : "1098im",
    "display" : "sonstiges Analgetikum i.m."
  },
  {
    "code" : "1098sc",
    "display" : "sonstiges Analgetikum s.c."
  },
  {
    "code" : "1098nl",
    "display" : "sonstiges Analgetikum nasal"
  },
  {
    "code" : "1098ih",
    "display" : "sonstiges Analgetikum inhalativ"
  },
  {
    "code" : "1098po",
    "display" : "sonstiges Analgetikum oral"
  },
  {
    "code" : "1098sl",
    "display" : "sonstiges Analgetikum sublingual/bukkal"
  },
  {
    "code" : "1098rl",
    "display" : "sonstiges Analgetikum rektal"
  },
  {
    "code" : "1098td",
    "display" : "sonstiges Analgetikum transdermal"
  },
  {
    "code" : "1101iv",
    "display" : "Betablocker i.v."
  },
  {
    "code" : "1101io",
    "display" : "Betablocker i.o."
  },
  {
    "code" : "1101po",
    "display" : "Betablocker oral"
  },
  {
    "code" : "1102iv",
    "display" : "Amiodaron i.v."
  },
  {
    "code" : "1102io",
    "display" : "Amiodaron i.o."
  },
  {
    "code" : "1102po",
    "display" : "Amiodaron oral"
  },
  {
    "code" : "1103iv",
    "display" : "Adenosin i.v."
  },
  {
    "code" : "1103io",
    "display" : "Adenosin i.o."
  },
  {
    "code" : "1104iv",
    "display" : "Atropin i.v."
  },
  {
    "code" : "1104io",
    "display" : "Atropin i.o."
  },
  {
    "code" : "1105iv",
    "display" : "Verapamil i.v."
  },
  {
    "code" : "1105io",
    "display" : "Verapamil i.o."
  },
  {
    "code" : "1105po",
    "display" : "Verapamil oral"
  },
  {
    "code" : "1106iv",
    "display" : "Ajmalin i.v."
  },
  {
    "code" : "1106io",
    "display" : "Ajmalin i.o."
  },
  {
    "code" : "1107iv",
    "display" : "Digitalisglykosid i.v."
  },
  {
    "code" : "1107io",
    "display" : "Digitalisglykosid i.o."
  },
  {
    "code" : "1108iv",
    "display" : "Lidocain i.v."
  },
  {
    "code" : "1108io",
    "display" : "Lidocain i.o."
  },
  {
    "code" : "1197xx",
    "display" : "vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen)"
  },
  {
    "code" : "1198iv",
    "display" : "sonstiges Antiarrhythmikum i.v."
  },
  {
    "code" : "1198io",
    "display" : "sonstiges Antiarrhythmikum i.o."
  },
  {
    "code" : "1198im",
    "display" : "sonstiges Antiarrhythmikum i.m."
  },
  {
    "code" : "1198sc",
    "display" : "sonstiges Antiarrhythmikum s.c."
  },
  {
    "code" : "1198nl",
    "display" : "sonstiges Antiarrhythmikum nasal"
  },
  {
    "code" : "1198ih",
    "display" : "sonstiges Antiarrhythmikum inhalativ"
  },
  {
    "code" : "1198po",
    "display" : "sonstiges Antiarrhythmikum oral"
  },
  {
    "code" : "1198sl",
    "display" : "sonstiges Antiarrhythmikum sublingual/bukkal"
  },
  {
    "code" : "1198rl",
    "display" : "sonstiges Antiarrhythmikum rektal"
  },
  {
    "code" : "1198td",
    "display" : "sonstiges Antiarrhythmikum transdermal"
  },
  {
    "code" : "1201iv",
    "display" : "Flumazenil i.v."
  },
  {
    "code" : "1201io",
    "display" : "Flumazenil i.o."
  },
  {
    "code" : "1201nl",
    "display" : "Flumazenil nasal"
  },
  {
    "code" : "1202po",
    "display" : "Carbo medicinalis (Kohle) oral"
  },
  {
    "code" : "1203iv",
    "display" : "Naloxon i.v."
  },
  {
    "code" : "1203io",
    "display" : "Naloxon i.o."
  },
  {
    "code" : "1203im",
    "display" : "Naloxon i.m."
  },
  {
    "code" : "1203sc",
    "display" : "Naloxon s.c."
  },
  {
    "code" : "1203nl",
    "display" : "Naloxon nasal"
  },
  {
    "code" : "1204iv",
    "display" : "Physostigmin i.v."
  },
  {
    "code" : "1204io",
    "display" : "Physostigmin i.o."
  },
  {
    "code" : "1205iv",
    "display" : "Atropin (als Antidot) i.v."
  },
  {
    "code" : "1205io",
    "display" : "Atropin (als Antidot) i.o."
  },
  {
    "code" : "1206iv",
    "display" : "Obidoxim i.v."
  },
  {
    "code" : "1206io",
    "display" : "Obidoxim i.o."
  },
  {
    "code" : "1207iv",
    "display" : "Hydroxocobalamin i.v."
  },
  {
    "code" : "1207io",
    "display" : "Hydroxocobalamin i.o."
  },
  {
    "code" : "1208iv",
    "display" : "Natriumthiosulfat i.v."
  },
  {
    "code" : "1208io",
    "display" : "Natriumthiosulfat i.o."
  },
  {
    "code" : "1209iv",
    "display" : "4-Dimethylaminophenol (4-DMAP) i.v."
  },
  {
    "code" : "1209io",
    "display" : "4-Dimethylaminophenol (4-DMAP) i.o."
  },
  {
    "code" : "1210iv",
    "display" : "Toloniumchlorid (Toluidinblau) i.v."
  },
  {
    "code" : "1210io",
    "display" : "Toloniumchlorid (Toluidinblau) i.o."
  },
  {
    "code" : "1211iv",
    "display" : "Methylthioniniumchlorid (Methylenblau) i.v."
  },
  {
    "code" : "1211io",
    "display" : "Methylthioniniumchlorid (Methylenblau) i.o."
  },
  {
    "code" : "1297xx",
    "display" : "vorbehandelt mit Antidota (sämtliche Applikationsformen)"
  },
  {
    "code" : "1298iv",
    "display" : "sonstiges Antidot i.v."
  },
  {
    "code" : "1298io",
    "display" : "sonstiges Antidot i.o."
  },
  {
    "code" : "1298im",
    "display" : "sonstiges Antidot i.m."
  },
  {
    "code" : "1298sc",
    "display" : "sonstiges Antidot s.c."
  },
  {
    "code" : "1298nl",
    "display" : "sonstiges Antidot nasal"
  },
  {
    "code" : "1298ih",
    "display" : "sonstiges Antidot inhalativ"
  },
  {
    "code" : "1298po",
    "display" : "sonstiges Antidot oral"
  },
  {
    "code" : "1298sl",
    "display" : "sonstiges Antidot sublingual/bukkal"
  },
  {
    "code" : "1298rl",
    "display" : "sonstiges Antidot rektal"
  },
  {
    "code" : "1298td",
    "display" : "sonstiges Antidot transdermal"
  },
  {
    "code" : "1301iv",
    "display" : "Dimenhydrinat i.v."
  },
  {
    "code" : "1301io",
    "display" : "Dimenhydrinat i.o."
  },
  {
    "code" : "1301po",
    "display" : "Dimenhydrinat oral"
  },
  {
    "code" : "1301rl",
    "display" : "Dimenhydrinat rektal"
  },
  {
    "code" : "1302iv",
    "display" : "Metoclopramid i.v."
  },
  {
    "code" : "1302io",
    "display" : "Metoclopramid i.o."
  },
  {
    "code" : "1302po",
    "display" : "Metoclopramid oral"
  },
  {
    "code" : "1303iv",
    "display" : "5HT3 Antagonist (z. B. Ondansetron) i.v."
  },
  {
    "code" : "1303io",
    "display" : "5HT3 Antagonist (z. B. Ondansetron) i.o."
  },
  {
    "code" : "1303po",
    "display" : "5HT3 Antagonist (z. B. Ondansetron) oral"
  },
  {
    "code" : "1303rl",
    "display" : "5HT3 Antagonist (z. B. Ondansetron) rektal"
  },
  {
    "code" : "1397xx",
    "display" : "vorbehandelt mit Antiemetika (sämtliche Applikationsformen)"
  },
  {
    "code" : "1398iv",
    "display" : "sonstiges Antiemetikum i.v."
  },
  {
    "code" : "1398io",
    "display" : "sonstiges Antiemetikum i.o."
  },
  {
    "code" : "1398im",
    "display" : "sonstiges Antiemetikum i.m."
  },
  {
    "code" : "1398sc",
    "display" : "sonstiges Antiemetikum s.c."
  },
  {
    "code" : "1398nl",
    "display" : "sonstiges Antiemetikum nasal"
  },
  {
    "code" : "1398ih",
    "display" : "sonstiges Antiemetikum inhalativ"
  },
  {
    "code" : "1398po",
    "display" : "sonstiges Antiemetikum oral"
  },
  {
    "code" : "1398sl",
    "display" : "sonstiges Antiemetikum sublingual/bukkal"
  },
  {
    "code" : "1398rl",
    "display" : "sonstiges Antiemetikum rektal"
  },
  {
    "code" : "1398td",
    "display" : "sonstiges Antiemetikum transdermal"
  },
  {
    "code" : "1401iv",
    "display" : "Clonazepam i.v."
  },
  {
    "code" : "1401io",
    "display" : "Clonazepam i.o."
  },
  {
    "code" : "1402iv",
    "display" : "Diazepam i.v."
  },
  {
    "code" : "1402io",
    "display" : "Diazepam i.o."
  },
  {
    "code" : "1402im",
    "display" : "Diazepam i.m."
  },
  {
    "code" : "1402sc",
    "display" : "Diazepam s.c."
  },
  {
    "code" : "1402po",
    "display" : "Diazepam oral"
  },
  {
    "code" : "1402sl",
    "display" : "Diazepam sublingual/bukkal"
  },
  {
    "code" : "1402nl",
    "display" : "Diazepam nasal"
  },
  {
    "code" : "1402rl",
    "display" : "Diazepam rektal"
  },
  {
    "code" : "1403iv",
    "display" : "Lorazepam i.v."
  },
  {
    "code" : "1403io",
    "display" : "Lorazepam i.o."
  },
  {
    "code" : "1403im",
    "display" : "Lorazepam i.m."
  },
  {
    "code" : "1403sc",
    "display" : "Lorazepam s.c."
  },
  {
    "code" : "1403po",
    "display" : "Lorazepam oral"
  },
  {
    "code" : "1403sl",
    "display" : "Lorazepam sublingual/bukkal"
  },
  {
    "code" : "1403nl",
    "display" : "Lorazepam nasal"
  },
  {
    "code" : "1403rl",
    "display" : "Lorazepam rektal"
  },
  {
    "code" : "1404iv",
    "display" : "Midazolam i.v."
  },
  {
    "code" : "1404io",
    "display" : "Midazolam i.o."
  },
  {
    "code" : "1404im",
    "display" : "Midazolam i.m."
  },
  {
    "code" : "1404sc",
    "display" : "Midazolam s.c."
  },
  {
    "code" : "1404po",
    "display" : "Midazolam oral"
  },
  {
    "code" : "1404sl",
    "display" : "Midazolam sublingual/bukkal"
  },
  {
    "code" : "1404nl",
    "display" : "Midazolam nasal"
  },
  {
    "code" : "1404rl",
    "display" : "Midazolam rektal"
  },
  {
    "code" : "1405iv",
    "display" : "Phenytoin i.v."
  },
  {
    "code" : "1405io",
    "display" : "Phenytoin i.o."
  },
  {
    "code" : "1406iv",
    "display" : "Levetiracetam i.v."
  },
  {
    "code" : "1406io",
    "display" : "Levetiracetam i.o."
  },
  {
    "code" : "1497xx",
    "display" : "vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen)"
  },
  {
    "code" : "1498iv",
    "display" : "sonstiges Sedativum/Antiepileptikum i.v."
  },
  {
    "code" : "1498io",
    "display" : "sonstiges Sedativum/Antiepileptikum i.o."
  },
  {
    "code" : "1498im",
    "display" : "sonstiges Sedativum/Antiepileptikum i.m."
  },
  {
    "code" : "1498sc",
    "display" : "sonstiges Sedativum/Antiepileptikum s.c."
  },
  {
    "code" : "1498nl",
    "display" : "sonstiges Sedativum/Antiepileptikum nasal"
  },
  {
    "code" : "1498ih",
    "display" : "sonstiges Sedativum/Antiepileptikum inhalativ"
  },
  {
    "code" : "1498po",
    "display" : "sonstiges Sedativum/Antiepileptikum oral"
  },
  {
    "code" : "1498sl",
    "display" : "sonstiges Sedativum/Antiepileptikum sublingual/bukkal"
  },
  {
    "code" : "1498rl",
    "display" : "sonstiges Sedativum/Antiepileptikum rektal"
  },
  {
    "code" : "1498td",
    "display" : "sonstiges Sedativum/Antiepileptikum transdermal"
  },
  {
    "code" : "1501iv",
    "display" : "Urapidil i.v."
  },
  {
    "code" : "1501io",
    "display" : "Urapidil i.o."
  },
  {
    "code" : "1502iv",
    "display" : "Glyceroltrinitrat i.v."
  },
  {
    "code" : "1502io",
    "display" : "Glyceroltrinitrat i.o."
  },
  {
    "code" : "1502sl",
    "display" : "Glyceroltrinitrat sublingual/bukkal"
  },
  {
    "code" : "1503iv",
    "display" : "Clonidin i.v."
  },
  {
    "code" : "1503io",
    "display" : "Clonidin i.o."
  },
  {
    "code" : "1503po",
    "display" : "Clonidin oral"
  },
  {
    "code" : "1597xx",
    "display" : "vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen)"
  },
  {
    "code" : "1598iv",
    "display" : "sonstiges Antihypertensivum/Vasodilatans i.v."
  },
  {
    "code" : "1598io",
    "display" : "sonstiges Antihypertensivum/Vasodilatans i.o."
  },
  {
    "code" : "1598im",
    "display" : "sonstiges Antihypertensivum/Vasodilatans i.m."
  },
  {
    "code" : "1598sc",
    "display" : "sonstiges Antihypertensivum/Vasodilatans s.c."
  },
  {
    "code" : "1598nl",
    "display" : "sonstiges Antihypertensivum/Vasodilatans nasal"
  },
  {
    "code" : "1598ih",
    "display" : "sonstiges Antihypertensivum/Vasodilatans inhalativ"
  },
  {
    "code" : "1598po",
    "display" : "sonstiges Antihypertensivum/Vasodilatans oral"
  },
  {
    "code" : "1598sl",
    "display" : "sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal"
  },
  {
    "code" : "1598rl",
    "display" : "sonstiges Antihypertensivum/Vasodilatans rektal"
  },
  {
    "code" : "1598td",
    "display" : "sonstiges Antihypertensivum/Vasodilatans transdermal"
  },
  {
    "code" : "1601iv",
    "display" : "Salbutamol i.v."
  },
  {
    "code" : "1601io",
    "display" : "Salbutamol i.o."
  },
  {
    "code" : "1601ih",
    "display" : "Salbutamol inhalativ"
  },
  {
    "code" : "1602iv",
    "display" : "Reproterol i.v."
  },
  {
    "code" : "1602io",
    "display" : "Reproterol i.o."
  },
  {
    "code" : "1602ih",
    "display" : "Reproterol inhalativ"
  },
  {
    "code" : "1603iv",
    "display" : "Ipratropiumbromid i.v."
  },
  {
    "code" : "1603io",
    "display" : "Ipratropiumbromid i.o."
  },
  {
    "code" : "1603im",
    "display" : "Ipratropiumbromid i.m."
  },
  {
    "code" : "1603sc",
    "display" : "Ipratropiumbromid s.c."
  },
  {
    "code" : "1603ih",
    "display" : "Ipratropiumbromid inhalativ"
  },
  {
    "code" : "1604iv",
    "display" : "Theophyllin i.v."
  },
  {
    "code" : "1604io",
    "display" : "Theophyllin i.o."
  },
  {
    "code" : "1604po",
    "display" : "Theophyllin oral"
  },
  {
    "code" : "1697xx",
    "display" : "vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen)"
  },
  {
    "code" : "1698iv",
    "display" : "sonstiges Bronchodilatans i.v."
  },
  {
    "code" : "1698io",
    "display" : "sonstiges Bronchodilatans i.o."
  },
  {
    "code" : "1698im",
    "display" : "sonstiges Bronchodilatans i.m."
  },
  {
    "code" : "1698sc",
    "display" : "sonstiges Bronchodilatans s.c."
  },
  {
    "code" : "1698nl",
    "display" : "sonstiges Bronchodilatans nasal"
  },
  {
    "code" : "1698ih",
    "display" : "sonstiges Bronchodilatans inhalativ"
  },
  {
    "code" : "1698po",
    "display" : "sonstiges Bronchodilatans oral"
  },
  {
    "code" : "1698sl",
    "display" : "sonstiges Bronchodilatans sublingual/bukkal"
  },
  {
    "code" : "1698rl",
    "display" : "sonstiges Bronchodilatans rektal"
  },
  {
    "code" : "1698td",
    "display" : "sonstiges Bronchodilatans transdermal"
  },
  {
    "code" : "1701iv",
    "display" : "Furosemid i.v."
  },
  {
    "code" : "1701io",
    "display" : "Furosemid i.o."
  },
  {
    "code" : "1797xx",
    "display" : "vorbehandelt mit Diuretika (sämtliche Applikationsformen)"
  },
  {
    "code" : "1798iv",
    "display" : "sonstiges Diuretikum i.v."
  },
  {
    "code" : "1798io",
    "display" : "sonstiges Diuretikum i.o."
  },
  {
    "code" : "1798im",
    "display" : "sonstiges Diuretikum i.m."
  },
  {
    "code" : "1798sc",
    "display" : "sonstiges Diuretikum s.c."
  },
  {
    "code" : "1798nl",
    "display" : "sonstiges Diuretikum nasal"
  },
  {
    "code" : "1798ih",
    "display" : "sonstiges Diuretikum inhalativ"
  },
  {
    "code" : "1798po",
    "display" : "sonstiges Diuretikum oral"
  },
  {
    "code" : "1798sl",
    "display" : "sonstiges Diuretikum sublingual/bukkal"
  },
  {
    "code" : "1798rl",
    "display" : "sonstiges Diuretikum rektal"
  },
  {
    "code" : "1798td",
    "display" : "sonstiges Diuretikum transdermal"
  },
  {
    "code" : "1801iv",
    "display" : "Epinephrin i.v."
  },
  {
    "code" : "1801io",
    "display" : "Epinephrin i.o."
  },
  {
    "code" : "1801im",
    "display" : "Epinephrin i.m."
  },
  {
    "code" : "1801sc",
    "display" : "Epinephrin s.c."
  },
  {
    "code" : "1801nl",
    "display" : "Epinephrin nasal"
  },
  {
    "code" : "1801ih",
    "display" : "Epinephrin inhalativ"
  },
  {
    "code" : "1802iv",
    "display" : "Norepinephrin i.v."
  },
  {
    "code" : "1802io",
    "display" : "Norepinephrin i.o."
  },
  {
    "code" : "1803iv",
    "display" : "Cafedrin/Theoadrenalin i.v."
  },
  {
    "code" : "1803io",
    "display" : "Cafedrin/Theoadrenalin i.o."
  },
  {
    "code" : "1804iv",
    "display" : "Dobutamin i.v."
  },
  {
    "code" : "1804io",
    "display" : "Dobutamin i.o."
  },
  {
    "code" : "1805iv",
    "display" : "Vasopressin i.v."
  },
  {
    "code" : "1805io",
    "display" : "Vasopressin i.o."
  },
  {
    "code" : "1897xx",
    "display" : "vorbehandelt mit Katecholaminen (sämtliche Applikationsformen)"
  },
  {
    "code" : "1898iv",
    "display" : "sonstige Katecholamine i.v."
  },
  {
    "code" : "1898io",
    "display" : "sonstige Katecholamine i.o."
  },
  {
    "code" : "1898im",
    "display" : "sonstige Katecholamine i.m."
  },
  {
    "code" : "1898sc",
    "display" : "sonstige Katecholamine s.c."
  },
  {
    "code" : "1898nl",
    "display" : "sonstige Katecholamine nasal"
  },
  {
    "code" : "1898ih",
    "display" : "sonstige Katecholamine inhalativ"
  },
  {
    "code" : "1898po",
    "display" : "sonstige Katecholamine oral"
  },
  {
    "code" : "1898sl",
    "display" : "sonstige Katecholamine sublingual/bukkal"
  },
  {
    "code" : "1898rl",
    "display" : "sonstige Katecholamine rektal"
  },
  {
    "code" : "1898td",
    "display" : "sonstige Katecholamine transdermal"
  },
  {
    "code" : "1901iv",
    "display" : "Dexametason i.v."
  },
  {
    "code" : "1901io",
    "display" : "Dexametason i.o."
  },
  {
    "code" : "1901ih",
    "display" : "Dexametason inhalativ"
  },
  {
    "code" : "1902iv",
    "display" : "Methyl-/Prednisolon i.v."
  },
  {
    "code" : "1902io",
    "display" : "Methyl-/Prednisolon i.o."
  },
  {
    "code" : "1902ih",
    "display" : "Methyl-/Prednisolon inhalativ"
  },
  {
    "code" : "1902rl",
    "display" : "Methyl-/Prednisolon rektal"
  },
  {
    "code" : "1997xx",
    "display" : "vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen)"
  },
  {
    "code" : "1998iv",
    "display" : "sonstiges Corticoid i.v."
  },
  {
    "code" : "1998io",
    "display" : "sonstiges Corticoid i.o."
  },
  {
    "code" : "1998im",
    "display" : "sonstiges Corticoid i.m."
  },
  {
    "code" : "1998sc",
    "display" : "sonstiges Corticoid s.c."
  },
  {
    "code" : "1998nl",
    "display" : "sonstiges Corticoid nasal"
  },
  {
    "code" : "1998ih",
    "display" : "sonstiges Corticoid inhalativ"
  },
  {
    "code" : "1998po",
    "display" : "sonstiges Corticoid oral"
  },
  {
    "code" : "1998sl",
    "display" : "sonstiges Corticoid sublingual/bukkal"
  },
  {
    "code" : "1998rl",
    "display" : "sonstiges Corticoid rektal"
  },
  {
    "code" : "1998td",
    "display" : "sonstiges Corticoid transdermal"
  },
  {
    "code" : "2001iv",
    "display" : "Suxamethonium i.v."
  },
  {
    "code" : "2001io",
    "display" : "Suxamethonium i.o."
  },
  {
    "code" : "2001im",
    "display" : "Suxamethonium i.m."
  },
  {
    "code" : "2002iv",
    "display" : "Rocuronium i.v."
  },
  {
    "code" : "2002io",
    "display" : "Rocuronium i.o."
  },
  {
    "code" : "2097xx",
    "display" : "vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen)"
  },
  {
    "code" : "2098iv",
    "display" : "sonstiges Muskelrelaxans i.v."
  },
  {
    "code" : "2098io",
    "display" : "sonstiges Muskelrelaxans i.o."
  },
  {
    "code" : "2098im",
    "display" : "sonstiges Muskelrelaxans i.m."
  },
  {
    "code" : "2098sc",
    "display" : "sonstiges Muskelrelaxans s.c."
  },
  {
    "code" : "2098nl",
    "display" : "sonstiges Muskelrelaxans nasal"
  },
  {
    "code" : "2098ih",
    "display" : "sonstiges Muskelrelaxans inhalativ"
  },
  {
    "code" : "2098po",
    "display" : "sonstiges Muskelrelaxans oral"
  },
  {
    "code" : "2098sl",
    "display" : "sonstiges Muskelrelaxans sublingual/bukkal"
  },
  {
    "code" : "2098rl",
    "display" : "sonstiges Muskelrelaxans rektal"
  },
  {
    "code" : "2098td",
    "display" : "sonstiges Muskelrelaxans transdermal"
  },
  {
    "code" : "2101iv",
    "display" : "Etomidat i.v."
  },
  {
    "code" : "2101io",
    "display" : "Etomidat i.o."
  },
  {
    "code" : "2102iv",
    "display" : "Propofol i.v."
  },
  {
    "code" : "2102io",
    "display" : "Propofol i.o."
  },
  {
    "code" : "2103iv",
    "display" : "Thiopental i.v."
  },
  {
    "code" : "2103io",
    "display" : "Thiopental i.o."
  },
  {
    "code" : "2197xx",
    "display" : "vorbehandelt mit Narkotika (sämtliche Applikationsformen)"
  },
  {
    "code" : "2198iv",
    "display" : "sonstiges Narkotikum i.v."
  },
  {
    "code" : "2198io",
    "display" : "sonstiges Narkotikum i.o."
  },
  {
    "code" : "2198im",
    "display" : "sonstiges Narkotikum i.m."
  },
  {
    "code" : "2198sc",
    "display" : "sonstiges Narkotikum s.c."
  },
  {
    "code" : "2198nl",
    "display" : "sonstiges Narkotikum nasal"
  },
  {
    "code" : "2198ih",
    "display" : "sonstiges Narkotikum inhalativ"
  },
  {
    "code" : "2198po",
    "display" : "sonstiges Narkotikum oral"
  },
  {
    "code" : "2198sl",
    "display" : "sonstiges Narkotikum sublingual/bukkal"
  },
  {
    "code" : "2198rl",
    "display" : "sonstiges Narkotikum rektal"
  },
  {
    "code" : "2198td",
    "display" : "sonstiges Narkotikum transdermal"
  },
  {
    "code" : "2201iv",
    "display" : "Haloperidol i.v."
  },
  {
    "code" : "2201io",
    "display" : "Haloperidol i.o."
  },
  {
    "code" : "2201im",
    "display" : "Haloperidol i.m."
  },
  {
    "code" : "2202iv",
    "display" : "Promethazin i.v."
  },
  {
    "code" : "2202io",
    "display" : "Promethazin i.o."
  },
  {
    "code" : "2202im",
    "display" : "Promethazin i.m."
  },
  {
    "code" : "2297xx",
    "display" : "vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen)"
  },
  {
    "code" : "2298iv",
    "display" : "sonstige Psychopharmaka i.v."
  },
  {
    "code" : "2298io",
    "display" : "sonstige Psychopharmaka i.o."
  },
  {
    "code" : "2298im",
    "display" : "sonstige Psychopharmaka i.m."
  },
  {
    "code" : "2298sc",
    "display" : "sonstige Psychopharmaka s.c."
  },
  {
    "code" : "2298nl",
    "display" : "sonstige Psychopharmaka nasal"
  },
  {
    "code" : "2298ih",
    "display" : "sonstige Psychopharmaka inhalativ"
  },
  {
    "code" : "2298po",
    "display" : "sonstige Psychopharmaka oral"
  },
  {
    "code" : "2298sl",
    "display" : "sonstige Psychopharmaka sublingual/bukkal"
  },
  {
    "code" : "2298rl",
    "display" : "sonstige Psychopharmaka rektal"
  },
  {
    "code" : "2298td",
    "display" : "sonstige Psychopharmaka transdermal"
  },
  {
    "code" : "2301iv",
    "display" : "UF Heparin i.v."
  },
  {
    "code" : "2301io",
    "display" : "UF Heparin i.o."
  },
  {
    "code" : "2301sc",
    "display" : "UF Heparin s.c."
  },
  {
    "code" : "2302sc",
    "display" : "NM Heparin s.c."
  },
  {
    "code" : "2397xx",
    "display" : "vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen)"
  },
  {
    "code" : "2398iv",
    "display" : "sonstige Antikoagulanzien i.v."
  },
  {
    "code" : "2398io",
    "display" : "sonstige Antikoagulanzien i.o."
  },
  {
    "code" : "2398im",
    "display" : "sonstige Antikoagulanzien i.m."
  },
  {
    "code" : "2398sc",
    "display" : "sonstige Antikoagulanzien s.c."
  },
  {
    "code" : "2398po",
    "display" : "sonstige Antikoagulanzien oral"
  },
  {
    "code" : "2401iv",
    "display" : "Acetylsalicylsäure i.v."
  },
  {
    "code" : "2401io",
    "display" : "Acetylsalicylsäure i.o."
  },
  {
    "code" : "2401po",
    "display" : "Acetylsalicylsäure oral"
  },
  {
    "code" : "2402iv",
    "display" : "Clopidogrel o.a. i.v."
  },
  {
    "code" : "2402io",
    "display" : "Clopidogrel o.a. i.o."
  },
  {
    "code" : "2402po",
    "display" : "Clopidogrel o.a. oral"
  },
  {
    "code" : "2497xx",
    "display" : "vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen)"
  },
  {
    "code" : "2498iv",
    "display" : "sonstige TZ-Aggregationshemmer i.v."
  },
  {
    "code" : "2498io",
    "display" : "sonstige TZ-Aggregationshemmer i.o."
  },
  {
    "code" : "2498im",
    "display" : "sonstige TZ-Aggregationshemmer i.m."
  },
  {
    "code" : "2498sc",
    "display" : "sonstige TZ-Aggregationshemmer s.c."
  },
  {
    "code" : "2498po",
    "display" : "sonstige TZ-Aggregationshemmer oral"
  },
  {
    "code" : "2498sl",
    "display" : "sonstige TZ-Aggregationshemmer sublingual/bukkal"
  },
  {
    "code" : "2601iv",
    "display" : "Tenecteplase i.v."
  },
  {
    "code" : "2601io",
    "display" : "Tenecteplase i.o."
  },
  {
    "code" : "2602iv",
    "display" : "Alteplase i.v."
  },
  {
    "code" : "2602io",
    "display" : "Alteplase i.o."
  },
  {
    "code" : "2603iv",
    "display" : "Reteplase i.v."
  },
  {
    "code" : "2603io",
    "display" : "Reteplase i.o."
  },
  {
    "code" : "2697xx",
    "display" : "vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen)"
  },
  {
    "code" : "2698iv",
    "display" : "sonstiges Thrombolytikum i.v."
  },
  {
    "code" : "2698io",
    "display" : "sonstiges Thrombolytikum i.o."
  },
  {
    "code" : "2698im",
    "display" : "sonstiges Thrombolytikum i.m."
  },
  {
    "code" : "2698sc",
    "display" : "sonstiges Thrombolytikum s.c."
  },
  {
    "code" : "2501iv",
    "display" : "Glukose i.v."
  },
  {
    "code" : "2501io",
    "display" : "Glukose i.o."
  },
  {
    "code" : "2501po",
    "display" : "Glukose oral"
  },
  {
    "code" : "2502iv",
    "display" : "H1 Blocker (z.B. Dimetinden) i.v."
  },
  {
    "code" : "2502io",
    "display" : "H1 Blocker (z.B. Dimetinden) i.o."
  },
  {
    "code" : "2502po",
    "display" : "H1 Blocker (z.B. Dimetinden) oral"
  },
  {
    "code" : "2503iv",
    "display" : "H2 Blocker (z.B. Ranitidin) i.v."
  },
  {
    "code" : "2503io",
    "display" : "H2 Blocker (z.B. Ranitidin) i.o."
  },
  {
    "code" : "2503po",
    "display" : "H2 Blocker (z.B. Ranitidin) oral"
  },
  {
    "code" : "2504iv",
    "display" : "Butylscopolamin i.v."
  },
  {
    "code" : "2504io",
    "display" : "Butylscopolamin i.o."
  },
  {
    "code" : "2504po",
    "display" : "Butylscopolamin oral"
  },
  {
    "code" : "2505iv",
    "display" : "Antibiotikum (z. B. Ceftriaxon) i.v."
  },
  {
    "code" : "2505io",
    "display" : "Antibiotikum (z. B. Ceftriaxon) i.o."
  },
  {
    "code" : "2505po",
    "display" : "Antibiotikum (z. B. Ceftriaxon) oral"
  },
  {
    "code" : "2506iv",
    "display" : "Biperiden i.v."
  },
  {
    "code" : "2506io",
    "display" : "Biperiden i.o."
  },
  {
    "code" : "2506po",
    "display" : "Biperiden oral"
  },
  {
    "code" : "2507iv",
    "display" : "Oxytocin i.v."
  },
  {
    "code" : "2507io",
    "display" : "Oxytocin i.o."
  },
  {
    "code" : "2507nl",
    "display" : "Oxytocin nasal"
  },
  {
    "code" : "2508iv",
    "display" : "Fenoterol (als Tokolytikum) i.v."
  },
  {
    "code" : "2508io",
    "display" : "Fenoterol (als Tokolytikum) i.o."
  },
  {
    "code" : "2508ih",
    "display" : "Fenoterol (als Tokolytikum) inhalativ"
  },
  {
    "code" : "2509iv",
    "display" : "Kaliumchlorid i.v."
  },
  {
    "code" : "2509io",
    "display" : "Kaliumchlorid i.o."
  },
  {
    "code" : "2509po",
    "display" : "Kaliumchlorid oral"
  },
  {
    "code" : "2510iv",
    "display" : "Calciumgluconat i.v."
  },
  {
    "code" : "2510io",
    "display" : "Calciumgluconat i.o."
  },
  {
    "code" : "2510td",
    "display" : "Calciumgluconat transdermal"
  },
  {
    "code" : "2511iv",
    "display" : "Magnesiumsulfat i.v."
  },
  {
    "code" : "2511io",
    "display" : "Magnesiumsulfat i.o."
  },
  {
    "code" : "2512iv",
    "display" : "Insulin i.v."
  },
  {
    "code" : "2512io",
    "display" : "Insulin i.o."
  },
  {
    "code" : "2512sc",
    "display" : "Insulin s.c."
  },
  {
    "code" : "2513iv",
    "display" : "Tranexamsäure i.v."
  },
  {
    "code" : "2513io",
    "display" : "Tranexamsäure i.o."
  },
  {
    "code" : "2513nl",
    "display" : "Tranexamsäure nasal"
  },
  {
    "code" : "2514iv",
    "display" : "Natriumhydrogencarbonat i.v."
  },
  {
    "code" : "2514io",
    "display" : "Natriumhydrogencarbonat i.o."
  },
  {
    "code" : "2515iv",
    "display" : "Erythrozytenkonzentrat i.v."
  },
  {
    "code" : "2515io",
    "display" : "Erythrozytenkonzentrat i.o."
  },
  {
    "code" : "2516iv",
    "display" : "FFP i.v."
  },
  {
    "code" : "2516io",
    "display" : "FFP i.o."
  },
  {
    "code" : "2517iv",
    "display" : "PPSB i.v."
  },
  {
    "code" : "2517io",
    "display" : "PPSB i.o."
  },
  {
    "code" : "2518iv",
    "display" : "Fibronogen i.v."
  },
  {
    "code" : "2518io",
    "display" : "Fibronogen i.o."
  },
  {
    "code" : "2519iv",
    "display" : "Lyoplasma i.v."
  },
  {
    "code" : "2519io",
    "display" : "Lyoplasma i.o."
  },
  {
    "code" : "2520iv",
    "display" : "Thiamin i.v."
  },
  {
    "code" : "2520io",
    "display" : "Thiamin i.o."
  },
  {
    "code" : "2521po",
    "display" : "Simethicon oral"
  },
  {
    "code" : "2522nl",
    "display" : "abschwellende Nasentropfen (z.B. Xylometazolin) nasal"
  },
  {
    "code" : "2597xx",
    "display" : "vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen)"
  },
  {
    "code" : "2598iv",
    "display" : "sonstige Medikamente i.v."
  },
  {
    "code" : "2598io",
    "display" : "sonstige Medikamente i.o."
  },
  {
    "code" : "2598im",
    "display" : "sonstige Medikamente i.m."
  },
  {
    "code" : "2598sc",
    "display" : "sonstige Medikamente s.c."
  },
  {
    "code" : "2598nl",
    "display" : "sonstige Medikamente nasal"
  },
  {
    "code" : "2598ih",
    "display" : "sonstige Medikamente inhalativ"
  },
  {
    "code" : "2598po",
    "display" : "sonstige Medikamente oral"
  },
  {
    "code" : "2598sl",
    "display" : "sonstige Medikamente sublingual/bukkal"
  },
  {
    "code" : "2598rl",
    "display" : "sonstige Medikamente rektal"
  },
  {
    "code" : "2598td",
    "display" : "sonstige Medikamente transdermal"
  },
  {
    "code" : "999999",
    "display" : "kein Medikament"
  }]
}

```
