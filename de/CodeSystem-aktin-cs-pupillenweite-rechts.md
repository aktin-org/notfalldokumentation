# Pupillenweite rechts (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Pupillenweite rechts (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Pupillenweite rechts](ValueSet-aktin-vs-pupillenweite-rechts.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-pupillenweite-rechts",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.47"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_pupillenweite_rechts",
  "title" : "Pupillenweite rechts (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Pupillenweite rechts“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: PupillenweiteRechts1, PupillenweiteLinks1, PupillenweiteRechts2, PupillenweiteLinks2.",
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
    "display" : "nicht untersucht"
  },
  {
    "code" : "00",
    "display" : "keine"
  },
  {
    "code" : "01",
    "display" : "eng"
  },
  {
    "code" : "02",
    "display" : "mittel"
  },
  {
    "code" : "03",
    "display" : "weit"
  },
  {
    "code" : "04",
    "display" : "entrundet"
  },
  {
    "code" : "99",
    "display" : "nicht beurteilbar"
  }]
}

```
