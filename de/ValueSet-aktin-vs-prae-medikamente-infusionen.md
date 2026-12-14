# Medikamente und Infusionen (DIVI/MIND 7.1) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Medikamente und Infusionen (DIVI/MIND 7.1) 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-medikamente-infusionen",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-medikamente-infusionen",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_medikamente_infusionen",
  "title" : "Medikamente und Infusionen (DIVI/MIND 7.1)",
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
  "description" : "Alle Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation 7.1.2 (7.1 R2). Die Codes verbinden Wirkstoff und Applikationsweg.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
    },
    {
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
    }]
  }
}

```
