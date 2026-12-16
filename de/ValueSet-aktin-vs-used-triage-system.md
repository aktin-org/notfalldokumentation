# Used Triage System - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Used Triage System 

 **References** 

* [Ergebnis der Ersteinschätzung (AKTIN)](StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.md)
* [AKTIN Registermeldung als Questionnaire: Ersteinschätzung](Questionnaire-aktin-qq-ersteinschatzung.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-used-triage-system",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-07-22T15:20:32+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-used-triage-system",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.12"
  }],
  "version" : "2.0.0",
  "name" : "Used_triage_system",
  "title" : "Used Triage System",
  "status" : "draft",
  "experimental" : false,
  "date" : "2024-07-22T15:20:32Z",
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
  "description" : "Used Triage System",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "713009001",
        "display" : "Manchester Triage System (assessment scale)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "MTS"
        }]
      },
      {
        "code" : "713010006",
        "display" : "Emergency Severity Index (assessment scale)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "ESI"
        }]
      },
      {
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "sonstige"
        }]
      },
      {
        "code" : "260413007",
        "display" : "None (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "keines"
        }]
      }]
    },
    {
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-other-triage-systems",
      "concept" : [{
        "code" : "smed",
        "display" : "SmED"
      }]
    }]
  }
}

```
