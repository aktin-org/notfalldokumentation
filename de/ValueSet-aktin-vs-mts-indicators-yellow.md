# MTS-Indikatoren GELB - AKTIN Notfalldokumentation v2.0.0

## ValueSet: MTS-Indikatoren GELB 

 **References** 

* [Manchester Triage System (AKTIN)](StructureDefinition-aktin-pr-manchester-triage-system.md)
* [AKTIN Registermeldung als Questionnaire: Ersteinschätzung](Questionnaire-aktin-qq-ersteinschatzung.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-mts-indicators-yellow",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-yellow",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.15"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_mts_indicators_yellow",
  "title" : "MTS-Indikatoren GELB",
  "status" : "active",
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
  "description" : "MTS-Indikatoren GELB",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-mts-indicators",
      "filter" : [{
        "property" : "concept",
        "op" : "is-a",
        "value" : "yellow"
      }]
    }]
  }
}

```
