# ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-lichtreaktion-seite",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion-seite",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_lichtreaktion_seite",
  "title" : "ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-15",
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
  "description" : "Ordnet die Codes der Werteliste „Lichtreaktion je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "00",
      "display" : "keine",
      "target" : [{
        "code" : "LA25442-7",
        "display" : "Not reactive to light",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "01",
      "display" : "träge",
      "target" : [{
        "code" : "LA24899-9",
        "display" : "Sluggishly reactive to light",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "prompt",
      "target" : [{
        "code" : "LA25441-9",
        "display" : "Reactive to light",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts",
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
