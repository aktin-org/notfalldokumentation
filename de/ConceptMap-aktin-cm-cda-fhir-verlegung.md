# ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-cda-fhir-verlegung",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-verlegung",
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.24.9"
  },
  "version" : "2.0.0",
  "name" : "AKTIN_CM_cda_fhir_verlegung",
  "title" : "ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR",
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
  "description" : "Ordnet die Codes der Werteliste „Referral actions“ (1.2.276.0.76.11.53) in der Version vom 2015-11-17 den Codes der Werteliste „Typ Verlegung“ (1.2.276.0.76.3.1.195.11.26) zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Wertelisten zu (NOTD-58, NOTD-63). Die internen Verlegungen 1, 3 und 5 sind in beiden gleich und stehen nicht in der ConceptMap.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "2",
      "display" : "extern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)",
      "target" : [{
        "code" : "429202003",
        "display" : "Transfer of care to hospital (procedure)",
        "equivalence" : "wider",
        "comment" : "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
      }]
    },
    {
      "code" : "4",
      "display" : "extern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)",
      "target" : [{
        "code" : "429202003",
        "display" : "Transfer of care to hospital (procedure)",
        "equivalence" : "wider",
        "comment" : "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
      }]
    },
    {
      "code" : "6",
      "display" : "extern: Normalstation",
      "target" : [{
        "code" : "429202003",
        "display" : "Transfer of care to hospital (procedure)",
        "equivalence" : "wider",
        "comment" : "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
      }]
    }]
  }]
}

```
