# Klinische Befunde Atmung (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Klinische Befunde Atmung (SNOMED CT) 

 **References** 

* [Atmung (klinisch) (Präklinik)](StructureDefinition-aktin-pr-prae-atmung.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-atmung-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-atmung-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_atmung_sct",
  "title" : "Klinische Befunde Atmung (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Klinische Befunde Atmung in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-atmung.",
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
        "code" : "276888009",
        "display" : "Normal spontaneous respiration",
        "designation" : [{
          "language" : "de-DE",
          "value" : "unauffällige Spontanatmung"
        }]
      },
      {
        "code" : "267036007",
        "display" : "Dyspnea",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Dyspnoe"
        }]
      },
      {
        "code" : "3415004",
        "display" : "Cyanosis",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Zyanose"
        }]
      },
      {
        "code" : "4386001",
        "display" : "Bronchospasm"
      },
      {
        "code" : "48409008",
        "display" : "Respiratory crackles",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Rasselgeräusche"
        }]
      },
      {
        "code" : "70407001",
        "display" : "Stridor",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Stridor"
        }]
      },
      {
        "code" : "79688008",
        "display" : "Respiratory obstruction",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Atemwegsverlegung"
        }]
      },
      {
        "code" : "430546009",
        "display" : "Agonal respiration",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schnappatmung"
        }]
      },
      {
        "code" : "1023001",
        "display" : "Apnea",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Apnoe"
        }]
      },
      {
        "code" : "40617009",
        "display" : "Artificial ventilation"
      },
      {
        "code" : "68978004",
        "display" : "Hyperventilation",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Hyperventilation"
        }]
      },
      {
        "code" : "74964007",
        "display" : "Other",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige"
        }]
      }]
    }]
  }
}

```
