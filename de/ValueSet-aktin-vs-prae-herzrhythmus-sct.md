# Regelmäßigkeit des Herzrhythmus (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Regelmäßigkeit des Herzrhythmus (SNOMED CT) 

 **References** 

* [Herzaktion rhythmisch (Präklinik)](StructureDefinition-aktin-pr-prae-herzrhythmus.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-herzrhythmus-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-herzrhythmus-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_herzrhythmus_sct",
  "title" : "Regelmäßigkeit des Herzrhythmus (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Regelmäßigkeit des Herzrhythmus in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-herzrhythmus.",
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
        "code" : "4251000202104",
        "display" : "Regular heart rhythm",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Ja"
        }]
      },
      {
        "code" : "361137007",
        "display" : "Irregular heart beat",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Nein"
        }]
      }]
    }]
  }
}

```
