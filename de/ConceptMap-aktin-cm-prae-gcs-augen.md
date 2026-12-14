# ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-gcs-augen",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-augen",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_gcs_augen",
  "title" : "ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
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
  "description" : "Ordnet die Codes der Werteliste „GCS Augenöffnen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-augen-oeffnen",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "00",
      "display" : "nicht vorhanden",
      "target" : [{
        "code" : "LA6553-7",
        "display" : "No eye opening",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "auf Druck",
      "target" : [{
        "code" : "LA6554-5",
        "display" : "Eye opening to pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "auf Geräusch",
      "target" : [{
        "code" : "LA6555-2",
        "display" : "Eye opening to verbal command",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "Spontan",
      "target" : [{
        "code" : "LA6556-0",
        "display" : "Eye opening spontaneously",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen",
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
