# Pupillenweite (AKTIN) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Pupillenweite (AKTIN) (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Pupillenweite](ValueSet-aktin-vs-pupillenweite.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-pupillenweite",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.49"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_pupillenweite",
  "title" : "Pupillenweite (AKTIN) (Code System)",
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
  "description" : "Lokale Codes für die Pupillenweite im Datensatz Notfalldokumentation",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "D",
    "display" : "weit"
  },
  {
    "code" : "M",
    "display" : "mittel"
  },
  {
    "code" : "C",
    "display" : "eng"
  }]
}

```
