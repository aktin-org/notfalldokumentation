# ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-pupillenweite-seite",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_pupillenweite_seite",
  "title" : "ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Pupillenweite je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "00",
      "display" : "keine",
      "target" : [{
        "equivalence" : "unmatched",
        "comment" : "Kein passender Code im Zielsystem gefunden. Der Quellcode bleibt als zusätzliches Coding erhalten."
      }]
    },
    {
      "code" : "01",
      "display" : "eng",
      "target" : [{
        "code" : "301939004",
        "display" : "Constricted pupil",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "mittel",
      "target" : [{
        "code" : "420335002",
        "display" : "Medium size pupil",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "weit",
      "target" : [{
        "code" : "37125009",
        "display" : "Dilated pupil",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "entrundet",
      "target" : [{
        "code" : "271732006",
        "display" : "Pupil irregular",
        "equivalence" : "relatedto",
        "comment" : "Die Entrundung ist keine Weite. Der Zielcode ist im Value Set aktin-vs-pupillenweite nicht enthalten."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts",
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
