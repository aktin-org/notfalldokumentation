# ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-ekg-befund",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-ekg-befund",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_ekg_befund",
  "title" : "ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „EKG-Befund“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "01",
      "display" : "Sinusrhythmus",
      "target" : [{
        "code" : "64730000",
        "display" : "Normal sinus rhythm",
        "equivalence" : "inexact",
        "comment" : "Der Zielcode bezeichnet den normalen Sinusrhythmus, der Quellcode jeden Sinusrhythmus."
      }]
    },
    {
      "code" : "02",
      "display" : "absolute Arrhythmie",
      "target" : [{
        "code" : "49436004",
        "display" : "Atrial fibrillation",
        "equivalence" : "inexact",
        "comment" : "Die absolute Arrhythmie ist als Vorhofflimmern abgebildet."
      }]
    },
    {
      "code" : "03",
      "display" : "AV-Block II",
      "target" : [{
        "code" : "195042002",
        "display" : "Second degree atrioventricular block",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "AV-Block III",
      "target" : [{
        "code" : "27885002",
        "display" : "Complete atrioventricular block",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "schmale QRS-Tachykardie",
      "target" : [{
        "code" : "6456007",
        "display" : "Supraventricular tachycardia",
        "equivalence" : "inexact",
        "comment" : "SNOMED CT kennt keinen Code für die Schmalkomplextachykardie als EKG-Beschreibung."
      }]
    },
    {
      "code" : "06",
      "display" : "breite QRS-Tachykardie",
      "target" : [{
        "code" : "1220643007",
        "display" : "Regular wide QRS complex tachycardia",
        "equivalence" : "narrower",
        "comment" : "Der Zielcode deckt nur die regelmäßige Breitkomplextachykardie ab."
      }]
    },
    {
      "code" : "07",
      "display" : "Kammerflimmern",
      "target" : [{
        "code" : "71908006",
        "display" : "Ventricular fibrillation",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "08",
      "display" : "pulslose elektrische Aktivität",
      "target" : [{
        "code" : "234172002",
        "display" : "Pulseless electrical activity",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "09",
      "display" : "Asystolie",
      "target" : [{
        "code" : "397829000",
        "display" : "Asystole",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "10",
      "display" : "Schrittmacherrhythmus",
      "target" : [{
        "code" : "10370003",
        "display" : "Rhythm from artificial pacing",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "11",
      "display" : "signifikante ST-Hebungen",
      "target" : [{
        "code" : "76388001",
        "display" : "ST segment elevation",
        "equivalence" : "wider",
        "comment" : "Die Einschränkung auf signifikante Hebungen ist im Zielcode nicht enthalten."
      }]
    },
    {
      "code" : "12",
      "display" : "Schenkelblock",
      "target" : [{
        "code" : "6374002",
        "display" : "Bundle branch block",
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
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund",
    "target" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
    "element" : [{
      "code" : "-1",
      "display" : "kein EKG durchgeführt",
      "target" : [{
        "code" : "not-performed",
        "display" : "Not Performed",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "99",
      "display" : "nicht durchführbar/nicht beurteilbar",
      "target" : [{
        "code" : "unknown",
        "display" : "Unknown",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
