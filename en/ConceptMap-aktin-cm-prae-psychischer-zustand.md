# ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-psychischer-zustand",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-psychischer-zustand",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_psychischer_zustand",
  "title" : "ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Psychischer Zustand“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-psychischer-zustand",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "unauffällig",
      "target" : [{
        "code" : "281900007",
        "display" : "No abnormality detected",
        "equivalence" : "wider",
        "comment" : "Der Zielcode ist nicht auf den psychischen Befund eingeschränkt, der Bezug ergibt sich aus Observation.code."
      }]
    },
    {
      "code" : "01",
      "display" : "aggressiv",
      "target" : [{
        "code" : "61372001",
        "display" : "Aggressive behavior",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "depressiv",
      "target" : [{
        "code" : "366979004",
        "display" : "Depressed mood",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "wahnhaft",
      "target" : [{
        "code" : "2073000",
        "display" : "Delusion",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "verwirrt",
      "target" : [{
        "code" : "286933003",
        "display" : "Confusional state",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "verlangsamt",
      "target" : [{
        "code" : "398991009",
        "display" : "Motor retardation",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode bezeichnet die motorische Verlangsamung."
      }]
    },
    {
      "code" : "06",
      "display" : "manisch",
      "target" : [{
        "code" : "231494001",
        "display" : "Mania",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "07",
      "display" : "erregt",
      "target" : [{
        "code" : "24199005",
        "display" : "Feeling agitated",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "08",
      "display" : "ängstlich",
      "target" : [{
        "code" : "48694002",
        "display" : "Anxiety",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "09",
      "display" : "suizidal",
      "target" : [{
        "code" : "6471006",
        "display" : "Suicidal thoughts",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode bezeichnet Suizidgedanken. Ein erhöhtes Suizidrisiko wäre 225444004."
      }]
    },
    {
      "code" : "10",
      "display" : "motorisch unruhig",
      "target" : [{
        "code" : "47295007",
        "display" : "Psychomotor agitation",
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
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-psychischer-zustand",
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
