# Einsatzart (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Einsatzart (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Einsatzart](ValueSet-aktin-vs-einsatzart.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-einsatzart",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-einsatzart",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.4"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_einsatzart",
  "title" : "Einsatzart (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Einsatzart“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EinsatzArt.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 12,
  "concept" : [{
    "code" : "01",
    "display" : "Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA"
  },
  {
    "code" : "02",
    "display" : "Notfallrettung - Primäreinsatz nur mit TNA"
  },
  {
    "code" : "03",
    "display" : "Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA"
  },
  {
    "code" : "04",
    "display" : "Notfallrettung - Primäreinsatz ohne NA"
  },
  {
    "code" : "05",
    "display" : "Notfallrettung - Verlegung nur mit (physisch anwesendem) NA"
  },
  {
    "code" : "06",
    "display" : "Notfallrettung - Verlegung nur mit TNA"
  },
  {
    "code" : "07",
    "display" : "Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA"
  },
  {
    "code" : "08",
    "display" : "Notfallrettung - Verlegung ohne NA"
  },
  {
    "code" : "09",
    "display" : "Intensivtransport"
  },
  {
    "code" : "10",
    "display" : "Krankentransport"
  },
  {
    "code" : "11",
    "display" : "Dienstfahrt"
  },
  {
    "code" : "12",
    "display" : "Pause"
  }]
}

```
