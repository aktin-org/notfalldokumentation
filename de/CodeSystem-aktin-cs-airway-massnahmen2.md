# Airway Maßnahmen2 (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Airway Maßnahmen2 (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Airway Maßnahmen2](ValueSet-aktin-vs-airway-massnahmen2.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-airway-massnahmen2",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-airway-massnahmen2",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.73"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_airway_massnahmen2",
  "title" : "Airway Maßnahmen2 (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Airway Maßnahmen2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Airway2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 11,
  "concept" : [{
    "code" : "-1",
    "display" : "keine Maßnahmen durchgeführt"
  },
  {
    "code" : "01",
    "display" : "mechanisches Freimachen/Freihalten der Atemwege"
  },
  {
    "code" : "02",
    "display" : "Absaugen"
  },
  {
    "code" : "03",
    "display" : "Präoxygenieren"
  },
  {
    "code" : "04",
    "display" : "Wendl-Tubus"
  },
  {
    "code" : "05",
    "display" : "Guedel-Tubus"
  },
  {
    "code" : "06",
    "display" : "Larynxmaske"
  },
  {
    "code" : "07",
    "display" : "Larynxtubus"
  },
  {
    "code" : "08",
    "display" : "Endotracheale Intubation oral"
  },
  {
    "code" : "09",
    "display" : "Endotracheale Intubation nasal"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
