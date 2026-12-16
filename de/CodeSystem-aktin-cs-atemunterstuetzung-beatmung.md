# Atemunterstützung - Beatmung (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Atemunterstützung - Beatmung (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Atemunterstützung - Beatmung](ValueSet-aktin-vs-atemunterstuetzung-beatmung.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-atemunterstuetzung-beatmung",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-atemunterstuetzung-beatmung",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.66"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_atemunterstuetzung_beatmung",
  "title" : "Atemunterstützung - Beatmung (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Atemunterstützung - Beatmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atemunterst.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "-1",
    "display" : "keine Atemunterstützung durchgeführt"
  },
  {
    "code" : "01",
    "display" : "Sauerstoffgabe (Sonde/Maske)"
  },
  {
    "code" : "02",
    "display" : "manuell unterstützte Spontanatmung (Maske/Beutel)"
  },
  {
    "code" : "03",
    "display" : "manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel)"
  },
  {
    "code" : "04",
    "display" : "maschinell unterstützte Maskenbeatmung (NIV)"
  },
  {
    "code" : "05",
    "display" : "maschinelle invasive Beatmung (unterstützt oder kontrolliert)"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
