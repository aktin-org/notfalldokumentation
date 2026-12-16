# Hautbefunde (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Hautbefunde (SNOMED CT) 

 **References** 

* [Hautbefund (Präklinik)](StructureDefinition-aktin-pr-prae-hautbefund.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-hautbefund-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-hautbefund-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_hautbefund_sct",
  "title" : "Hautbefunde (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Hautbefunde in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-hautbefund.",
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
        "code" : "225544001",
        "display" : "Skin appearance normal",
        "designation" : [{
          "language" : "de-DE",
          "value" : "unauffällig"
        }]
      },
      {
        "code" : "102598000",
        "display" : "Clammy skin"
      },
      {
        "code" : "425244000",
        "display" : "Decreased skin turgor",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Stehende Hautfalten"
        }]
      },
      {
        "code" : "267038008",
        "display" : "Edema",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Ödeme"
        }]
      },
      {
        "code" : "398979000",
        "display" : "Pale complexion",
        "designation" : [{
          "language" : "de-DE",
          "value" : "blass/fahl"
        }]
      },
      {
        "code" : "1163215007",
        "display" : "Pressure injury",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Dekubitus"
        }]
      },
      {
        "code" : "271807003",
        "display" : "Eruption"
      },
      {
        "code" : "406128001",
        "display" : "Mottling of skin",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Marmorierung"
        }]
      },
      {
        "code" : "18165001",
        "display" : "Jaundice",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Ikterus"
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
