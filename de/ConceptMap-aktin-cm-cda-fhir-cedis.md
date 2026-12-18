# ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-cedis",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-cedis",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.3"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_cedis",
  "title" : "ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR",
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
  "description" : "Ordnet die Ausnahmewerte der Werteliste „CEDIS Presenting Complaint List 3.0“ (1.2.276.0.76.11.61) in der Version vom 2016-02-21, an die das CDA-Template der Transitionsversion bindet, der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. „Sonstiges“ wird zu SNOMED CT 74964007. „Unbekannt“ ist in diesem Leitfaden kein Code, sondern eine fehlende Angabe mit der Erweiterung data-absent-reason. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "OTH",
      "display" : "other",
      "target" : [{
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
    "target" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
    "element" : [{
      "code" : "UNK",
      "display" : "unknown",
      "target" : [{
        "code" : "unknown",
        "display" : "Unknown",
        "equivalence" : "equivalent",
        "comment" : "Im Profil Beschwerden nach CEDIS als Erweiterung data-absent-reason am Element code, nicht als Coding."
      }]
    }]
  }]
}

```
