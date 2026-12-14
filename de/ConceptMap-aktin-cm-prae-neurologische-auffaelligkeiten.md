# ConceptMap Präklinik: Akute neurologische Auffälligkeiten (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Akute neurologische Auffälligkeiten (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-neurologische-auffaelligkeiten",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-neurologische-auffaelligkeiten",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_neurologische_auffaelligkeiten",
  "title" : "ConceptMap Präklinik: Akute neurologische Auffälligkeiten (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Akute neurologische Auffälligkeiten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "keine",
      "target" : [{
        "code" : "281900007",
        "display" : "No abnormality detected",
        "equivalence" : "wider",
        "comment" : "Der Zielcode ist nicht auf den neurologischen Befund eingeschränkt, der Bezug ergibt sich aus Observation.code."
      }]
    },
    {
      "code" : "01",
      "display" : "Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F",
      "target" : [{
        "code" : "280816001",
        "display" : "Facial palsy",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A",
      "target" : [{
        "code" : "713512009",
        "display" : "Muscle weakness of upper limb",
        "equivalence" : "inexact",
        "comment" : "Der Quellcode fasst Absinken, fehlendes Anheben und fehlende Bewegung zusammen."
      }]
    },
    {
      "code" : "03",
      "display" : "Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung)",
      "target" : [{
        "code" : "1137412000",
        "display" : "Weakness of muscle of lower limb",
        "equivalence" : "inexact",
        "comment" : "Der Quellcode fasst Absinken, fehlendes Anheben und fehlende Bewegung zusammen."
      }]
    },
    {
      "code" : "04",
      "display" : "Sehstörung/Doppelbilder",
      "target" : [{
        "code" : "63102001",
        "display" : "Visual disturbance",
        "equivalence" : "wider",
        "comment" : "Doppelbilder allein wären 24982008 Diplopia."
      }]
    },
    {
      "code" : "05",
      "display" : "Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S",
      "target" : [{
        "code" : "29164008",
        "display" : "Disturbance in speech",
        "equivalence" : "wider",
        "comment" : "Aphasie allein wäre 87486003, Dysarthrie allein 8011004."
      }]
    },
    {
      "code" : "06",
      "display" : "Schluckstörung",
      "target" : [{
        "code" : "40739000",
        "display" : "Dysphagia",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "07",
      "display" : "Sensibilitätsstörung",
      "target" : [{
        "code" : "85972008",
        "display" : "Sensory disorder",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode ist als Störung modelliert, der Quellcode als Befund."
      }]
    },
    {
      "code" : "08",
      "display" : "Gangunsicherheit/Schwindel",
      "target" : [{
        "code" : "404640003",
        "display" : "Dizziness",
        "equivalence" : "narrower",
        "comment" : "Der Zielcode deckt nur den Schwindel ab. Gangunsicherheit allein wäre 22325002 Abnormal gait."
      }]
    },
    {
      "code" : "09",
      "display" : "Herdblick",
      "target" : [{
        "code" : "1231632004",
        "display" : "Sustained horizontal conjugate gaze deviation",
        "equivalence" : "narrower",
        "comment" : "Herdblick als anhaltende horizontale konjugierte Blickabweichung. Der Zielcode legt Richtung und Dauer fest und ist damit enger. Geprüfte Alternative: 1119531008 Visual gaze preference, weiter gefasst."
      }]
    },
    {
      "code" : "10",
      "display" : "Übelkeit/Erbrechen",
      "target" : [{
        "code" : "16932000",
        "display" : "Nausea and vomiting",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "11",
      "display" : "Kopfschmerzen",
      "target" : [{
        "code" : "25064002",
        "display" : "Headache",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "12",
      "display" : "Meningismus",
      "target" : [{
        "code" : "437986008",
        "display" : "Meningism",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "13",
      "display" : "Babinski Zeichen",
      "target" : [{
        "code" : "246586009",
        "display" : "Extensor plantar response",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "14",
      "display" : "Querschnittsymptomatik",
      "target" : [{
        "code" : "60389000",
        "display" : "Paraplegia",
        "equivalence" : "narrower",
        "comment" : "Der Zielcode deckt nur die Paraplegie ab, nicht jede Querschnittsymptomatik."
      }]
    },
    {
      "code" : "97",
      "display" : "vorbestehendes neurolog. Defizit",
      "target" : [{
        "equivalence" : "unmatched",
        "comment" : "Kein Zielcode. 264552009 Neurological deficit trägt den Zeitbezug „vorbestehend“ nicht und stünde in einem Profil für akute Befunde. Der Quellcode bleibt als Coding erhalten."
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
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns",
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
