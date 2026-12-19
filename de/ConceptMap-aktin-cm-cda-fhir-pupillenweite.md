# ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-pupillenweite",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-pupillenweite",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.7"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_pupillenweite",
  "title" : "ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR",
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
  "description" : "Ordnet den Ausnahmewert der Werteliste „Pupillenweite (quantitativ)“ (1.2.276.0.76.11.49) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes eng, mittel und weit gelten in FHIR unverändert, die Werteliste führt zusätzlich SNOMED CT. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "group" : [{
    "source" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
    "target" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
    "element" : [{
      "code" : "UNK",
      "display" : "unknown",
      "target" : [{
        "code" : "unknown",
        "display" : "Unknown",
        "equivalence" : "equivalent",
        "comment" : "Als Observation.dataAbsentReason, nicht als Wert."
      }]
    }]
  }]
}

```
