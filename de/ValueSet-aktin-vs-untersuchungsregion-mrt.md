# Untersuchungsregion MRT (Entwurf) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Untersuchungsregion MRT (Entwurf) (Experimentell) 

 **References** 

* [Magnetresonanztomographie (AKTIN)](StructureDefinition-aktin-pr-mrt.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-untersuchungsregion-mrt",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-untersuchungsregion-mrt",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_untersuchungsregion_mrt",
  "title" : "Untersuchungsregion MRT (Entwurf)",
  "status" : "draft",
  "experimental" : true,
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
  "description" : "Untersuchungsregion der Magnetresonanztomographie nach der Konzeptliste des Datenelements 20726",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion",
      "concept" : [{
        "code" : "abdomen",
        "display" : "Abdomen"
      },
      {
        "code" : "knochen",
        "display" : "Knochen"
      },
      {
        "code" : "brust",
        "display" : "Brust"
      },
      {
        "code" : "hws",
        "display" : "Halswirbelsäule"
      },
      {
        "code" : "thorax",
        "display" : "Thorax"
      },
      {
        "code" : "gesicht",
        "display" : "Gesicht"
      },
      {
        "code" : "kopf",
        "display" : "Kopf"
      },
      {
        "code" : "untere-extremitaet",
        "display" : "Untere Extremität"
      },
      {
        "code" : "lws",
        "display" : "Lumbale Wirbelsäule"
      },
      {
        "code" : "hals",
        "display" : "Hals"
      },
      {
        "code" : "becken",
        "display" : "Becken"
      },
      {
        "code" : "wirbelsaeule",
        "display" : "Wirbelsäule"
      },
      {
        "code" : "bws",
        "display" : "Thorakale Wirbelsäule"
      },
      {
        "code" : "ganzkoerper",
        "display" : "Ganzkörper"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige Entlassung"
        }]
      }]
    }]
  }
}

```
