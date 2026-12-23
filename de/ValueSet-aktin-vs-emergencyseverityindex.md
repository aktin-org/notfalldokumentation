# Emergency Severity Index - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Emergency Severity Index 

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
  "id" : "aktin-vs-emergencyseverityindex",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-08-16T17:47:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-emergencyseverityindex",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.45"
  }],
  "version" : "2.0.0",
  "name" : "Emergencyseverityindex",
  "title" : "Emergency Severity Index",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-23T13:59:39+00:00",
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
  "description" : "Emergency Severity Index",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-emergencyseverityindex"
    }]
  }
}

```
