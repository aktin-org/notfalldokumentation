# ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-extremitaetenbewegung",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-extremitaetenbewegung",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_extremitaetenbewegung",
  "title" : "ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Extremitätenbewegung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-extremitaetenbewegung",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "keine Bewegung",
      "target" : [{
        "code" : "249949001",
        "display" : "No active muscle contraction",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode bezeichnet die fehlende Muskelkontraktion, der Quellcode die fehlende Bewegung der Extremität."
      }]
    },
    {
      "code" : "01",
      "display" : "kein Anheben",
      "target" : [{
        "code" : "26544005",
        "display" : "Muscle weakness",
        "equivalence" : "wider",
        "comment" : "SNOMED CT kennt keinen Code für das fehlende Anheben gegen die Schwerkraft."
      }]
    },
    {
      "code" : "02",
      "display" : "einseitiges Absinken",
      "target" : [{
        "code" : "428334004",
        "display" : "Pronator drift",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode beschreibt das Absinken des Arms. Für das Bein ist kein eigener Code gefunden."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-extremitaetenbewegung",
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
