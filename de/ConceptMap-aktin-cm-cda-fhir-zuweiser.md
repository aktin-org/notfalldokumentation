# ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-zuweiser",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-zuweiser",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.5"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_zuweiser",
  "title" : "ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-18",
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
  "description" : "Ordnet die Codes der Werteliste „Zuweiser“ (1.2.276.0.76.11.42) in der Version vom 2015-09-18, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Version. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "VAP",
      "display" : "Vertragsarzt/Praxis",
      "target" : [{
        "code" : "305931005",
        "display" : "Referral by general practitioner (procedure)",
        "equivalence" : "equivalent",
        "comment" : "Der Vertragsarzt umfasst auch Fachärztinnen und Fachärzte, das Ziel nennt die Allgemeinmedizin."
      }]
    },
    {
      "code" : "RD",
      "display" : "Rettungsdienst",
      "target" : [{
        "code" : "397721007",
        "display" : "Referral by Accident and Emergency (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "NA",
      "display" : "Notarzt",
      "target" : [{
        "code" : "305925007",
        "display" : "Referral by Accident and Emergency doctor (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "KLINV",
      "display" : "Klinik/Verlegung",
      "target" : [{
        "code" : "107724000",
        "display" : "Patient transfer (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "NPHYS",
      "display" : "Zuweisung nicht durch Arzt",
      "target" : [{
        "code" : "183877003",
        "display" : "Private referral (procedure)",
        "equivalence" : "inexact",
        "comment" : "Die neue Version bezeichnet den Wert als „ohne“."
      }]
    }]
  },
  {
    "source" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "OTH",
      "display" : "other",
      "target" : [{
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
