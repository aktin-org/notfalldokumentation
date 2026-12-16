# Transportmethode - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Transportmethode 

 **References** 

* [Transportmittel (AKTIN)](StructureDefinition-aktin-pr-transportmittel.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-transportmethod",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T09:42:48+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-transportmethod",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.41"
  }],
  "version" : "2.0.0",
  "name" : "Transportmethod",
  "title" : "Transportmethode",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16T11:33:40+00:00",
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
  "description" : "Transportmethode",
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
        "code" : "73957001",
        "display" : "Air transport ambulance, device (physical object)"
      },
      {
        "code" : "44613004",
        "display" : "Ground transport ambulance (physical object)"
      },
      {
        "code" : "260413007",
        "display" : "None (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "keines"
        }]
      },
      {
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "sonstige"
        }]
      }]
    }]
  }
}

```
