# Extremität mit Seitenangabe - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Extremität mit Seitenangabe 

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
  "id" : "aktin-vs-prae-extremitaet",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-extremitaet",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_extremitaet",
  "title" : "Extremität mit Seitenangabe",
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
  "description" : "Die vier Extremitäten mit Seitenangabe für die Kraft der Extremitätenbewegung",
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
        "code" : "6921000",
        "display" : "Structure of right upper limb"
      },
      {
        "code" : "80768000",
        "display" : "Structure of left upper limb"
      },
      {
        "code" : "62175007",
        "display" : "Structure of right lower limb"
      },
      {
        "code" : "32153003",
        "display" : "Structure of left lower limb"
      }]
    }]
  }
}

```
