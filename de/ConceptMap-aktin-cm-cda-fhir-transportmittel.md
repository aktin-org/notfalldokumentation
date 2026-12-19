# ConceptMap Notaufnahme: Transportmittel, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Transportmittel, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-transportmittel",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-transportmittel",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.4"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_transportmittel",
  "title" : "ConceptMap Notaufnahme: Transportmittel, CDA-Transitionsversion nach FHIR",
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
  "description" : "Ordnet die Codes der Werteliste „Transportmethode“ (1.2.276.0.76.11.41) in der Version vom 2015-11-17 den SNOMED-CT-Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Versionen zu (NOTD-59, NOTD-62). Die Unterscheidung der Fahrzeugtypen geht bei der Zuordnung verloren. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "urn:oid:1.2.276.0.76.3.1.195.5.41",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "1",
      "display" : "KTW",
      "target" : [{
        "code" : "44613004",
        "display" : "Ground transport ambulance (physical object)",
        "equivalence" : "wider",
        "comment" : "Der Fahrzeugtyp ist im Ziel nicht ausgedrückt."
      }]
    },
    {
      "code" : "2",
      "display" : "RTW",
      "target" : [{
        "code" : "44613004",
        "display" : "Ground transport ambulance (physical object)",
        "equivalence" : "wider",
        "comment" : "Der Fahrzeugtyp ist im Ziel nicht ausgedrückt."
      }]
    },
    {
      "code" : "3",
      "display" : "NAW/NEF/ITW",
      "target" : [{
        "code" : "44613004",
        "display" : "Ground transport ambulance (physical object)",
        "equivalence" : "wider",
        "comment" : "Der Fahrzeugtyp ist im Ziel nicht ausgedrückt."
      }]
    },
    {
      "code" : "4",
      "display" : "RTH/ITH",
      "target" : [{
        "code" : "73957001",
        "display" : "Air transport ambulance, device (physical object)",
        "equivalence" : "wider",
        "comment" : "Der Fahrzeugtyp ist im Ziel nicht ausgedrückt."
      }]
    }]
  },
  {
    "source" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "NA",
      "display" : "not applicable",
      "target" : [{
        "code" : "260413007",
        "display" : "None (qualifier value)",
        "equivalence" : "equivalent",
        "comment" : "„Ohne“ Transportmittel des Gesundheitswesens."
      }]
    },
    {
      "code" : "OTH",
      "display" : "other",
      "target" : [{
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
