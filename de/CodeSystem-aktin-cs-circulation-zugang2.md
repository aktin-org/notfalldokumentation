# Circulation Zugang2 (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Circulation Zugang2 (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Circulation Zugang2](ValueSet-aktin-vs-circulation-zugang2.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-circulation-zugang2",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-circulation-zugang2",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.74"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_circulation_zugang2",
  "title" : "Circulation Zugang2 (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Circulation Zugang2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: CirculationZugang2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "-1",
    "display" : "keine Maßnahmen durchgeführt"
  },
  {
    "code" : "01",
    "display" : "PVK vorhanden"
  },
  {
    "code" : "02",
    "display" : "ZVK vorhanden"
  },
  {
    "code" : "03",
    "display" : "IO vorhanden"
  },
  {
    "code" : "04",
    "display" : "Transnasal-Applikator"
  }]
}

```
