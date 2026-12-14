# Psychischer Zustand (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Psychischer Zustand (SNOMED CT) 

 **References** 

* [Psychischer Zustand (Präklinik)](StructureDefinition-aktin-pr-prae-psychischer-zustand.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-psychischer-zustand-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-psychischer-zustand-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_psychischer_zustand_sct",
  "title" : "Psychischer Zustand (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Psychischer Zustand in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-psychischer-zustand.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "281900007",
        "display" : "No abnormality detected"
      },
      {
        "code" : "61372001",
        "display" : "Aggressive behavior"
      },
      {
        "code" : "366979004",
        "display" : "Depressed mood"
      },
      {
        "code" : "2073000",
        "display" : "Delusion"
      },
      {
        "code" : "286933003",
        "display" : "Confusional state"
      },
      {
        "code" : "398991009",
        "display" : "Motor retardation"
      },
      {
        "code" : "231494001",
        "display" : "Mania"
      },
      {
        "code" : "24199005",
        "display" : "Feeling agitated"
      },
      {
        "code" : "48694002",
        "display" : "Anxiety"
      },
      {
        "code" : "6471006",
        "display" : "Suicidal thoughts"
      },
      {
        "code" : "47295007",
        "display" : "Psychomotor agitation"
      },
      {
        "code" : "74964007",
        "display" : "Other"
      }]
    }]
  }
}

```
