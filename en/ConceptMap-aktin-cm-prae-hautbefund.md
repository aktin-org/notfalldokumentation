# ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-hautbefund",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-hautbefund",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_hautbefund",
  "title" : "ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Hautbefunde“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-hautbefunde",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-hautbefunde",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "unauffällig",
      "target" : [{
        "code" : "225544001",
        "display" : "Skin appearance normal",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "Kalt-Schweissigkeit",
      "target" : [{
        "code" : "102598000",
        "display" : "Clammy skin",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode bezeichnet die feucht-kühle Haut."
      }]
    },
    {
      "code" : "02",
      "display" : "Stehende Hautfalten",
      "target" : [{
        "code" : "425244000",
        "display" : "Decreased skin turgor",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "Ödeme",
      "target" : [{
        "code" : "267038008",
        "display" : "Edema",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "blass/fahl",
      "target" : [{
        "code" : "398979000",
        "display" : "Pale complexion",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "Dekubitus",
      "target" : [{
        "code" : "1163215007",
        "display" : "Pressure injury",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "06",
      "display" : "Exanthem/Erythem",
      "target" : [{
        "code" : "271807003",
        "display" : "Eruption",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode deckt das Exanthem ab. Das Erythem allein wäre 247441003 Erythema."
      }]
    },
    {
      "code" : "07",
      "display" : "Marmorierung",
      "target" : [{
        "code" : "406128001",
        "display" : "Mottling of skin",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "08",
      "display" : "Ikterus",
      "target" : [{
        "code" : "18165001",
        "display" : "Jaundice",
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
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-hautbefunde",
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
