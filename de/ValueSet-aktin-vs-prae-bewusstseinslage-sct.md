# Bewusstseinslage (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Bewusstseinslage (SNOMED CT) 

 **References** 

* [Bewusstseinslage (Präklinik)](StructureDefinition-aktin-pr-prae-bewusstseinslage.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-bewusstseinslage-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-bewusstseinslage-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_bewusstseinslage_sct",
  "title" : "Bewusstseinslage (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Bewusstseinslage in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-bewusstseinslage.",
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
        "code" : "17971005",
        "display" : "Sedated"
      },
      {
        "code" : "248234008",
        "display" : "Mentally alert",
        "designation" : [{
          "language" : "de-DE",
          "value" : "wach"
        }]
      },
      {
        "code" : "300202002",
        "display" : "Responds to voice",
        "designation" : [{
          "language" : "de-DE",
          "value" : "reagiert auf Ansprache"
        }]
      },
      {
        "code" : "450847001",
        "display" : "Responds to pain",
        "designation" : [{
          "language" : "de-DE",
          "value" : "reagiert auf Schmerzreiz"
        }]
      },
      {
        "code" : "418107008",
        "display" : "Unconscious",
        "designation" : [{
          "language" : "de-DE",
          "value" : "bewusstlos"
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
