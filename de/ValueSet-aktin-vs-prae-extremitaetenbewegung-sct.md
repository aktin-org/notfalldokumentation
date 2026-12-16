# Extremitätenbewegung (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Extremitätenbewegung (SNOMED CT) 

 **References** 

* [Kraft der Extremität (Präklinik)](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-extremitaetenbewegung-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-extremitaetenbewegung-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_extremitaetenbewegung_sct",
  "title" : "Extremitätenbewegung (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Extremitätenbewegung in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-extremitaetenbewegung.",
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
        "code" : "249949001",
        "display" : "No active muscle contraction"
      },
      {
        "code" : "26544005",
        "display" : "Muscle weakness",
        "designation" : [{
          "language" : "de-DE",
          "value" : "kein Anheben"
        }]
      },
      {
        "code" : "428334004",
        "display" : "Pronator drift"
      }]
    }]
  }
}

```
