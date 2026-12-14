# ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-herzrhythmus",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-herzrhythmus",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_herzrhythmus",
  "title" : "ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14",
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
  "description" : "Ordnet die Codes der Werteliste „Herzaktion rhythmisch“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "01",
      "display" : "Ja",
      "target" : [{
        "code" : "4251000202104",
        "display" : "Regular heart rhythm",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "Nein",
      "target" : [{
        "code" : "361137007",
        "display" : "Irregular heart beat",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
