# Klinische Befunde Atmung (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Klinische Befunde Atmung (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Klinische Befunde Atmung](ValueSet-aktin-vs-klinische-befunde-atmung.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-klinische-befunde-atmung",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-klinische-befunde-atmung",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.38"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_klinische_befunde_atmung",
  "title" : "Klinische Befunde Atmung (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Klinische Befunde Atmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atmung1, Atmung2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 14,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht untersucht"
  },
  {
    "code" : "00",
    "display" : "unauffällige Spontanatmung"
  },
  {
    "code" : "01",
    "display" : "Dyspnoe"
  },
  {
    "code" : "02",
    "display" : "Zyanose"
  },
  {
    "code" : "03",
    "display" : "Spastik"
  },
  {
    "code" : "04",
    "display" : "Rasselgeräusche"
  },
  {
    "code" : "05",
    "display" : "Stridor"
  },
  {
    "code" : "06",
    "display" : "Atemwegsverlegung"
  },
  {
    "code" : "07",
    "display" : "Schnappatmung"
  },
  {
    "code" : "08",
    "display" : "Apnoe"
  },
  {
    "code" : "09",
    "display" : "Beatmung"
  },
  {
    "code" : "10",
    "display" : "Hyperventilation"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  },
  {
    "code" : "99",
    "display" : "nicht beurteilbar"
  }]
}

```
