# Modified Rankin Scale (AKTIN, Entwurf) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Modified Rankin Scale (AKTIN, Entwurf) (Code System) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Modified Rankin Scale (Entwurf)](ValueSet-aktin-vs-modified-rankin-scale.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-modified-rankin-scale",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-modified-rankin-scale",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_modified_rankin_scale",
  "title" : "Modified Rankin Scale (AKTIN, Entwurf) (Code System)",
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
  "description" : "Vorläufige Codes für die Stufen 0 bis 6 der modifizierten Rankin-Skala. Die Konzeptliste des Datenelements 114 hat in ART-DECOR noch keine Codes.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "0",
    "display" : "keine Symptome"
  },
  {
    "code" : "1",
    "display" : "keine wesentliche Funktionseinschränkung"
  },
  {
    "code" : "2",
    "display" : "geringgradige Funktionseinschränkung"
  },
  {
    "code" : "3",
    "display" : "mäßiggradige Funktionseinschränkung"
  },
  {
    "code" : "4",
    "display" : "mittelschwere Funktionseinschränkung"
  },
  {
    "code" : "5",
    "display" : "schwere Funktionseinschränkung"
  },
  {
    "code" : "6",
    "display" : "Tod"
  }]
}

```
