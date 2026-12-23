# Isolationstypen - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Isolationstypen 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-isolation-procedure-types",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-07-24T21:44:10+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-isolation-procedure-types",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.54"
  }],
  "version" : "2.0.0",
  "name" : "Isolation_procedure_types",
  "title" : "Isolationstypen",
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
  "description" : "Isolationstypen",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "copyright" : "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "170497006",
        "display" : "Isolation because of infection (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Isolation"
        }]
      },
      {
        "code" : "275829005",
        "display" : "Reverse isolation (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Umkehrisolation"
        }]
      }]
    }]
  }
}

```
