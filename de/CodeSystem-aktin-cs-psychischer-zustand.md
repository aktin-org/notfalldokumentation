# Psychischer Zustand (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Psychischer Zustand (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Psychischer Zustand](ValueSet-aktin-vs-psychischer-zustand.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-psychischer-zustand",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-psychischer-zustand",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.40"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_psychischer_zustand",
  "title" : "Psychischer Zustand (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Psychischer Zustand“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Psyche1, Psyche2.",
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
    "display" : "unauffällig"
  },
  {
    "code" : "01",
    "display" : "aggressiv"
  },
  {
    "code" : "02",
    "display" : "depressiv"
  },
  {
    "code" : "03",
    "display" : "wahnhaft"
  },
  {
    "code" : "04",
    "display" : "verwirrt"
  },
  {
    "code" : "05",
    "display" : "verlangsamt"
  },
  {
    "code" : "06",
    "display" : "manisch"
  },
  {
    "code" : "07",
    "display" : "erregt"
  },
  {
    "code" : "08",
    "display" : "ängstlich"
  },
  {
    "code" : "09",
    "display" : "suizidal"
  },
  {
    "code" : "10",
    "display" : "motorisch unruhig"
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
