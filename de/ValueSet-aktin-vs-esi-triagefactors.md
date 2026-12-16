# ESI Triage-Faktoren - AKTIN Notfalldokumentation v2.0.0

## ValueSet: ESI Triage-Faktoren 

 **References** 

* [ESI-Triage (AKTIN)](StructureDefinition-aktin-pr-esitriage.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-esi-triagefactors",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-07-22T16:51:10+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-esi-triagefactors",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.20"
  }],
  "version" : "2.0.0",
  "name" : "Esi_triagefactors",
  "title" : "ESI Triage-Faktoren",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16T13:21:33+00:00",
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
  "description" : "ESI Triage-Faktoren",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-esi-triage-factors"
    }]
  }
}

```
