# Patientenbegleitung - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Patientenbegleitung 

 **References** 

* [Medizinische Begleitung (AKTIN)](StructureDefinition-aktin-pr-medizinische-begleitung.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-patient-escort",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T11:23:51+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-patient-escort",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.2"
  }],
  "version" : "2.0.0",
  "name" : "Patient_escort",
  "title" : "Patientenbegleitung",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-19T14:47:36+00:00",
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
  "description" : "Patientenbegleitung",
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
        "code" : "715933006",
        "display" : "Provision of medical patient escort (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "ärztlich begleitet"
        }]
      },
      {
        "code" : "1156336002",
        "display" : "Escorting subject of care (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "nicht-ärztlich begleitet"
        }]
      }]
    }]
  }
}

```
