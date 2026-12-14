# Tetanusschutz (Entwurf) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Tetanusschutz (Entwurf) (Experimentell) 

 **References** 

* [Tetanusschutz (AKTIN)](StructureDefinition-aktin-pr-tetanusschutz.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-tetanusschutz",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-tetanusschutz",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_tetanusschutz",
  "title" : "Tetanusschutz (Entwurf)",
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
  "description" : "Tetanusschutz nach der Konzeptliste des Datenelements 6",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-tetanusschutz"
    }]
  }
}

```
