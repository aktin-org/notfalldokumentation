# ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach LOINC - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach LOINC 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-lichtreaktion",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_lichtreaktion",
  "title" : "ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach LOINC",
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
  "description" : "Ordnet die Codes der Werteliste „Lichtreaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion",
    "target" : "http://loinc.org",
    "element" : [{
      "code" : "00",
      "display" : "beidseits prompt",
      "target" : [{
        "code" : "LA25441-9",
        "display" : "Reactive to light",
        "equivalence" : "wider",
        "comment" : "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine. Ziel wie in aktin-cm-prae-lichtreaktion-seite."
      }]
    },
    {
      "code" : "01",
      "display" : "beidseits träge",
      "target" : [{
        "code" : "LA24899-9",
        "display" : "Sluggishly reactive to light",
        "equivalence" : "wider",
        "comment" : "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine. Ziel wie in aktin-cm-prae-lichtreaktion-seite."
      }]
    },
    {
      "code" : "02",
      "display" : "beidseits keine",
      "target" : [{
        "code" : "LA25442-7",
        "display" : "Not reactive to light",
        "equivalence" : "wider",
        "comment" : "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine."
      }]
    },
    {
      "code" : "03",
      "display" : "Seitendifferenz",
      "target" : [{
        "equivalence" : "unmatched",
        "comment" : "Die Angabe lässt sich nicht je Auge mit einem Wert ausdrücken, und die MII führt dafür kein Profil. Kein Ziel. Die Transformation meldet den Wert."
      }]
    },
    {
      "code" : "98",
      "display" : "Sonstige",
      "target" : [{
        "equivalence" : "unmatched",
        "comment" : "Kein Ziel. Die Transformation meldet den Wert."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion",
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
