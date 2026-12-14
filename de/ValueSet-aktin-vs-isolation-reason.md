# Isolationsgrund - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Isolationsgrund 

 **References** 

* [Isolation (AKTIN)](StructureDefinition-aktin-pr-isolation.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-isolation-reason",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-isolation-reason",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.25"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_isolation_reason",
  "title" : "Isolationsgrund",
  "status" : "draft",
  "experimental" : false,
  "date" : "2025-05-26T15:59:54+02:00",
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
  "description" : "Isolationsgrund",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "32811000119109",
        "display" : "Infection caused by multi antimicrobial drug resistant bacteria (disorder)"
      },
      {
        "code" : "25374005",
        "display" : "Inflammation of stomach and intestine (disorder)"
      },
      {
        "code" : "56717001",
        "display" : "Tuberculosis (disorder)"
      },
      {
        "code" : "7180009",
        "display" : "Meningitis (disorder)"
      },
      {
        "code" : "6142004",
        "display" : "Influenza (disorder)"
      },
      {
        "code" : "840539006",
        "display" : "Disease caused by severe acute respiratory syndrome coronavirus 2 (disorder)"
      },
      {
        "code" : "303011007",
        "display" : "Neutropenic disorder (disorder)"
      },
      {
        "code" : "409522005",
        "display" : "Standard precautions (procedure)"
      },
      {
        "code" : "6415009",
        "display" : "Human respiratory syncytial virus (organism)"
      },
      {
        "code" : "74964007",
        "display" : "Other (qualifier value)"
      }]
    }]
  }
}

```
