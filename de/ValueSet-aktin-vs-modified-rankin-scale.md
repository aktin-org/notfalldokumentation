# Modified Rankin Scale (Entwurf) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Modified Rankin Scale (Entwurf) (Experimentell) 

 **References** 

* [Modified Rankin Skala (AKTIN)](StructureDefinition-aktin-pr-modified-rankin-scale.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-modified-rankin-scale",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-modified-rankin-scale",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_modified_rankin_scale",
  "title" : "Modified Rankin Scale (Entwurf)",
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
  "description" : "Stufen der modifizierten Rankin-Skala nach der Konzeptliste des Datenelements 114",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-modified-rankin-scale"
    }]
  }
}

```
