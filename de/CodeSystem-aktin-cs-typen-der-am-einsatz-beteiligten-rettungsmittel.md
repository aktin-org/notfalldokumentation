# Typen der am Einsatz beteiligten Rettungsmittel (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Typen der am Einsatz beteiligten Rettungsmittel (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Typen der am Einsatz beteiligten Rettungsmittel](ValueSet-aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.14"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_typen_der_am_einsatz_beteiligten_rettungsmittel",
  "title" : "Typen der am Einsatz beteiligten Rettungsmittel (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Typen der am Einsatz beteiligten Rettungsmittel“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: BeteilRM.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 22,
  "concept" : [{
    "code" : "01",
    "display" : "NEF"
  },
  {
    "code" : "02",
    "display" : "RTW"
  },
  {
    "code" : "03",
    "display" : "KTW"
  },
  {
    "code" : "04",
    "display" : "NAW"
  },
  {
    "code" : "05",
    "display" : "RTH"
  },
  {
    "code" : "06",
    "display" : "ITH"
  },
  {
    "code" : "07",
    "display" : "ITW"
  },
  {
    "code" : "08",
    "display" : "Langstreckenflugzeug"
  },
  {
    "code" : "09",
    "display" : "Ambulanzflugzeug"
  },
  {
    "code" : "10",
    "display" : "First Responder"
  },
  {
    "code" : "11",
    "display" : "Bergrettung"
  },
  {
    "code" : "12",
    "display" : "Wasserrettung"
  },
  {
    "code" : "13",
    "display" : "Selbstfahrender NA"
  },
  {
    "code" : "14",
    "display" : "Telenotarzt"
  },
  {
    "code" : "15",
    "display" : "Single Responder (Gemeinde-NotSan, REF, AEF,...)"
  },
  {
    "code" : "16",
    "display" : "LNA"
  },
  {
    "code" : "17",
    "display" : "OrgL"
  },
  {
    "code" : "18",
    "display" : "N-KTW"
  },
  {
    "code" : "19",
    "display" : "MIC"
  },
  {
    "code" : "20",
    "display" : "S-RTW (Schwerlast)"
  },
  {
    "code" : "21",
    "display" : "Ersthelfer-App"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
