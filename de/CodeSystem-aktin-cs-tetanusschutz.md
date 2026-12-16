# Tetanusschutz (AKTIN, Entwurf) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Tetanusschutz (AKTIN, Entwurf) (Code System) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Tetanusschutz (Entwurf)](ValueSet-aktin-vs-tetanusschutz.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-tetanusschutz",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-tetanusschutz",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_tetanusschutz",
  "title" : "Tetanusschutz (AKTIN, Entwurf) (Code System)",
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
  "description" : "Vorläufige Codes für den Tetanusschutz. Die Konzeptliste des Datenelements 6 hat in ART-DECOR noch keine Codes.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "1",
    "display" : "Patient hat Tetanusschutz"
  },
  {
    "code" : "0",
    "display" : "Patient hat keinen Tetanusschutz"
  }]
}

```
