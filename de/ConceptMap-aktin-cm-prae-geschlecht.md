# ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-geschlecht",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-geschlecht",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_geschlecht",
  "title" : "ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht",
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
  "description" : "Ordnet die Codes der Werteliste „Geschlecht des Patienten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes für Patient.gender zu. Der Sonderwert „nicht dokumentiert“ wird auf unknown abgebildet.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-geschlecht-des-patienten",
  "targetUri" : "http://hl7.org/fhir/ValueSet/administrative-gender",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-geschlecht-des-patienten",
    "target" : "http://hl7.org/fhir/administrative-gender",
    "element" : [{
      "code" : "01",
      "display" : "männlich",
      "target" : [{
        "code" : "male",
        "display" : "Male",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "02",
      "display" : "weiblich",
      "target" : [{
        "code" : "female",
        "display" : "Female",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "03",
      "display" : "divers",
      "target" : [{
        "code" : "other",
        "display" : "Other",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "-1",
      "display" : "nicht dokumentiert",
      "target" : [{
        "code" : "unknown",
        "display" : "Unknown",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
