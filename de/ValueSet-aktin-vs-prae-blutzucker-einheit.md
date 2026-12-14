# Einheit Blutzucker (UCUM) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Einheit Blutzucker (UCUM) 

 **References** 

* [Blutzucker (Präklinik)](StructureDefinition-aktin-pr-prae-blutzucker.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-blutzucker-einheit",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-blutzucker-einheit",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_blutzucker_einheit",
  "title" : "Einheit Blutzucker (UCUM)",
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
  "description" : "UCUM-Einheiten für den Blutzuckerwert: mg/dL und mmol/L",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://unitsofmeasure.org",
      "concept" : [{
        "code" : "mg/dL",
        "display" : "mg/dL"
      },
      {
        "code" : "mmol/L",
        "display" : "mmol/L"
      }]
    }]
  }
}

```
