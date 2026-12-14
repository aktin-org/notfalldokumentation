# ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-atmung",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-atmung",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_atmung",
  "title" : "ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Klinische Befunde Atmung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-klinische-befunde-atmung",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "unauffällige Spontanatmung",
      "target" : [{
        "code" : "276888009",
        "display" : "Normal spontaneous respiration",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "Dyspnoe",
      "target" : [{
        "code" : "267036007",
        "display" : "Dyspnea",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "Zyanose",
      "target" : [{
        "code" : "3415004",
        "display" : "Cyanosis",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "Spastik",
      "target" : [{
        "code" : "4386001",
        "display" : "Bronchospasm",
        "equivalence" : "inexact",
        "comment" : "Gemeint ist die Spastik als Auskultationsbefund, der Zielcode bezeichnet den Bronchospasmus."
      }]
    },
    {
      "code" : "04",
      "display" : "Rasselgeräusche",
      "target" : [{
        "code" : "48409008",
        "display" : "Respiratory crackles",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "Stridor",
      "target" : [{
        "code" : "70407001",
        "display" : "Stridor",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "06",
      "display" : "Atemwegsverlegung",
      "target" : [{
        "code" : "79688008",
        "display" : "Respiratory obstruction",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "07",
      "display" : "Schnappatmung",
      "target" : [{
        "code" : "430546009",
        "display" : "Agonal respiration",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "08",
      "display" : "Apnoe",
      "target" : [{
        "code" : "1023001",
        "display" : "Apnea",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "09",
      "display" : "Beatmung",
      "target" : [{
        "code" : "40617009",
        "display" : "Artificial ventilation",
        "equivalence" : "relatedto",
        "comment" : "Der Zielcode ist eine Prozedur und kein Befund. Ein Befundcode für den beatmeten Zustand ist noch zu bestimmen."
      }]
    },
    {
      "code" : "10",
      "display" : "Hyperventilation",
      "target" : [{
        "code" : "68978004",
        "display" : "Hyperventilation",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "98",
      "display" : "Sonstige",
      "target" : [{
        "code" : "74964007",
        "display" : "Other",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-klinische-befunde-atmung",
    "target" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
    "element" : [{
      "code" : "-1",
      "display" : "nicht untersucht",
      "target" : [{
        "code" : "not-performed",
        "display" : "Not Performed",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "99",
      "display" : "nicht beurteilbar",
      "target" : [{
        "code" : "unknown",
        "display" : "Unknown",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
