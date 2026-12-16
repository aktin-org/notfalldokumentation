# Notärztl./Transportärztl.Fachgebiet/Qualifikation (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Notärztl./Transportärztl.Fachgebiet/Qualifikation (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Notärztl./Transportärztl.Fachgebiet/Qualifikation](ValueSet-aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.15"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_notaerztl_transportaerztl_fachgebiet_qualifikati",
  "title" : "Notärztl./Transportärztl.Fachgebiet/Qualifikation (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Notärztl./Transportärztl.Fachgebiet/Qualifikation“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AerztlQualifikation.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 13,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht dokumentiert"
  },
  {
    "code" : "01",
    "display" : "Innere"
  },
  {
    "code" : "02",
    "display" : "Chirurgie"
  },
  {
    "code" : "03",
    "display" : "Anästhesie"
  },
  {
    "code" : "04",
    "display" : "Pädiatrie"
  },
  {
    "code" : "05",
    "display" : "Allgemeinmedizin"
  },
  {
    "code" : "06",
    "display" : "Neurologie"
  },
  {
    "code" : "07",
    "display" : "Zusatzbezeichnung Notfallmedizin"
  },
  {
    "code" : "08",
    "display" : "Zusatzbezeichnung Intensivmedizin"
  },
  {
    "code" : "09",
    "display" : "Zusatzbezeichnung Klinische Akut- und Notfallmedizin"
  },
  {
    "code" : "10",
    "display" : "Ärztin/Arzt in Weiterbildung"
  },
  {
    "code" : "11",
    "display" : "Fachärztin/-arzt"
  },
  {
    "code" : "98",
    "display" : "Andere Fachrichtung"
  }]
}

```
