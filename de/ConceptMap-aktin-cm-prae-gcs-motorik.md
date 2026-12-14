# ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-gcs-motorik",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-motorik",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_gcs_motorik",
  "title" : "ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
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
  "description" : "Ordnet die Codes der Werteliste „GCS beste motorische Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "00",
      "display" : "keine",
      "target" : [{
        "code" : "LA6562-8",
        "display" : "No motor response",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "Streckt",
      "target" : [{
        "code" : "LA6563-6",
        "display" : "Extension to pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "Beugt abnormal",
      "target" : [{
        "code" : "LA6564-4",
        "display" : "Flexion to pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "Beugt normal",
      "target" : [{
        "code" : "LA6565-1",
        "display" : "Withdrawal from pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "lokalisiert",
      "target" : [{
        "code" : "LA6566-9",
        "display" : "Localizing pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "folgt Aufforderung",
      "target" : [{
        "code" : "LA6567-7",
        "display" : "Obeys commands",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion",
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
