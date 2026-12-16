# Pupillenreaktion (AKTIN) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Pupillenreaktion (AKTIN) (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Pupillenreaktion](ValueSet-aktin-vs-pupillenreaktion.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-pupillenreaktion",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.50"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_pupillenreaktion",
  "title" : "Pupillenreaktion (AKTIN) (Code System)",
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
  "description" : "Lokale Codes für die Pupillenreaktion im Datensatz Notfalldokumentation",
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
    "code" : "B",
    "display" : "prompt"
  },
  {
    "code" : "D",
    "display" : "träge"
  },
  {
    "code" : "A",
    "display" : "keine"
  }]
}

```
