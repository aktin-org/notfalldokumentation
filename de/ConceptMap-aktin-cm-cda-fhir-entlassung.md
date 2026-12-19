# ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-entlassung",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-entlassung",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.6"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM__cda_fhir_entlassung",
  "title" : "ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR",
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
  "description" : "Ordnet die Codes der Werteliste „Discharge Disposition Codes“ (1.2.276.0.76.11.56) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion (encompassingEncounter) bindet, den Codes der Werteliste „Typ Entlassung“ (1.2.276.0.76.3.1.195.11.7) zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Werteliste. Der Code 6 „kein Arztkontakt“ ist in beiden gleich.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-andere-entlassungsarten",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "1",
      "display" : "Tod",
      "target" : [{
        "code" : "371828006",
        "display" : "Patient deceased during stay (discharge status = dead) (finding)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "2",
      "display" : "Entlassung gegen ärztlichen Rat",
      "target" : [{
        "code" : "225928004",
        "display" : "Patient self-discharge against medical advice (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "3",
      "display" : "Behandlung durch Pat. abgebrochen",
      "target" : [{
        "code" : "34596002",
        "display" : "Patient discharge, elopement (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "4",
      "display" : "Entlassung nach Hause",
      "target" : [{
        "code" : "306689006",
        "display" : "Discharge to home (procedure)",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "5",
      "display" : "Entlassung zu weiterbehandelnden Arzt",
      "target" : [{
        "code" : "183515008",
        "display" : "Referral to physician (procedure)",
        "equivalence" : "equivalent"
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
