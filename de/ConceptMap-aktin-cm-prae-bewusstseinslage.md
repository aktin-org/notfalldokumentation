# ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-bewusstseinslage",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_bewusstseinslage",
  "title" : "ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT",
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
  "description" : "Ordnet die Codes der Werteliste „Bewusstseinslage“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "01",
      "display" : "analgosediert/Narkose",
      "target" : [{
        "code" : "17971005",
        "display" : "Sedated",
        "equivalence" : "inexact",
        "comment" : "SNOMED CT benennt die Sedierung, die Narkose ist nicht eigens ausgedrückt."
      }]
    },
    {
      "code" : "02",
      "display" : "wach",
      "target" : [{
        "code" : "248234008",
        "display" : "Mentally alert",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "reagiert auf Ansprache",
      "target" : [{
        "code" : "300202002",
        "display" : "Responds to voice",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "04",
      "display" : "reagiert auf Schmerzreiz",
      "target" : [{
        "code" : "450847001",
        "display" : "Responds to pain",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "05",
      "display" : "bewusstlos",
      "target" : [{
        "code" : "418107008",
        "display" : "Unconscious",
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
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage",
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
