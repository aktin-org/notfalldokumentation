# Schwangerschaft (AKTIN) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Schwangerschaft (AKTIN) (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Schwangerschaftsstatus](ValueSet-aktin-vs-schwangerschaftsstatus.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-schwangerschaft",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-schwangerschaft",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.46"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_schwangerschaft",
  "title" : "Schwangerschaft (AKTIN) (Code System)",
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
  "description" : "Lokale Codes für den Schwangerschaftsstatus im Datensatz Notfalldokumentation",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "1",
    "display" : "Patient ist schwanger"
  },
  {
    "code" : "0",
    "display" : "Patient ist nicht schwanger"
  }]
}

```
