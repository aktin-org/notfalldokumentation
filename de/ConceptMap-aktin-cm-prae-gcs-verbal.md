# ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-gcs-verbal",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-verbal",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_gcs_verbal",
  "title" : "ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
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
  "description" : "Ordnet die Codes der Werteliste „GCS beste verbale Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-verbale-reaktion",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-verbale-reaktion",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "00",
      "display" : "keine",
      "target" : [{
        "code" : "LA6557-8",
        "display" : "No verbal response (>2 yrs); no vocal response (<=2 yrs)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "Laute",
      "target" : [{
        "code" : "LA6558-6",
        "display" : "Incomprehensible sounds",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "Wörter",
      "target" : [{
        "code" : "LA6559-4",
        "display" : "Inappropriate words",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "Konversationsfähig verwirrt",
      "target" : [{
        "code" : "LA6560-2",
        "display" : "Confused",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "Konversationsfähig orientiert",
      "target" : [{
        "code" : "LA6561-0",
        "display" : "Oriented",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-verbale-reaktion",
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
