# ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-unfallursache",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-unfallursache",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.1"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_unfallursache",
  "title" : "ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-18",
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
  "description" : "Ordnet die Codes der Werteliste „Unfallursache“ (1.2.276.0.76.3.1.195.11.6) in der Version vom 2024-02-14, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die neue Version nutzt die Antwortcodes von LOINC 11375-3 „Injury intent“. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "http://snomed.info/sct",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "418019003",
      "display" : "Accidental event (event)",
      "target" : [{
        "code" : "LA14094-9",
        "display" : "Unintentional",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "68023007",
      "display" : "Undetermined manner of death, suicide suspected (event)",
      "target" : [{
        "code" : "LA14096-4",
        "display" : "Intentional self-inflicted suspected",
        "equivalence" : "inexact",
        "comment" : "Der bisherige Code bezeichnet eine Todesart. Gemeint war der Verdacht auf Suizid beziehungsweise Suizidversuch."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "SCTPOCC-52684005",
      "display" : "Verdacht auf Gewaltverbrechen",
      "target" : [{
        "code" : "LA14098-0",
        "display" : "Assault suspected",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
