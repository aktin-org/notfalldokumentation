# Unfallursache (SNOMED) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Unfallursache (SNOMED) 

 **References** 

* [Unfallursache (AKTIN)](StructureDefinition-aktin-pr-unfallursache.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-accident-reason-snomed",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T13:19:28+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-accident-reason-snomed",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.6"
  }],
  "version" : "2.0.0",
  "name" : "Accident_reason_snomed",
  "title" : "Unfallursache (SNOMED)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2025-05-26T16:20:16+02:00",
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
  "description" : "Unfallursache (SNOMED)",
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
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
      "concept" : [{
        "code" : "SCTPOCC-52684005",
        "display" : "Verdacht auf Gewaltverbrechen"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "418019003",
        "display" : "Accidental event (event)"
      },
      {
        "code" : "68023007",
        "display" : "Undetermined manner of death, suicide suspected (event)\t\n"
      },
      {
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "andere"
        }]
      }]
    }]
  }
}

```
