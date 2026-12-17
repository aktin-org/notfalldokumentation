# Unfallursache (Notaufnahme) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Unfallursache (Notaufnahme) 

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
  "title" : "Unfallursache (Notaufnahme)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16",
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
  "description" : "Unfallursache als Absicht hinter der Verletzung. Seit der Version vom 16.12.2026 mit den Antwortcodes von LOINC 11375-3 „Injury intent“. Die Id enthält aus historischen Gründen „snomed“.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "copyright" : "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO).",
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA14094-9",
        "display" : "Unintentional",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Unfall"
        }]
      },
      {
        "code" : "LA14096-4",
        "display" : "Intentional self-inflicted suspected",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verdacht auf Suizid"
        }]
      },
      {
        "code" : "LA14098-0",
        "display" : "Assault suspected",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verdacht auf Gewaltverbrechen"
        }]
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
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
