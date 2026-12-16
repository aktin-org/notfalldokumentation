# Zeitliche Dringlichkeit (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Zeitliche Dringlichkeit (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Zeitliche Dringlichkeit](ValueSet-aktin-vs-zeitliche-dringlichkeit.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-zeitliche-dringlichkeit",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zeitliche-dringlichkeit",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.51"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_zeitliche_dringlichkeit",
  "title" : "Zeitliche Dringlichkeit (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zeitliche Dringlichkeit“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZDringlichkeit.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "01",
    "display" : "Notfall - schnellstmöglich, vitale Indikation"
  },
  {
    "code" : "02",
    "display" : "dringlich - zeitnah, keine vitale Indikation"
  },
  {
    "code" : "03",
    "display" : "planbar - Stunden oder Tage, nicht dringlich"
  }]
}

```
