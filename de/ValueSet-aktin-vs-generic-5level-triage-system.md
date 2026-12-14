# Generic five level triage system - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Generic five level triage system 

 **References** 

* [Ergebnis der Ersteinschätzung (AKTIN)](StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.md)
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
  "id" : "aktin-vs-generic-5level-triage-system",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-generic-5level-triage-system",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.11"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_generic_5level_triage_system",
  "title" : "Generic five level triage system",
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
  "description" : "Generic five level triage system",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA21538-6",
        "display" : "Resuscitation"
      },
      {
        "code" : "LA19759-2",
        "display" : "Emergent"
      },
      {
        "code" : "LA21544-4",
        "display" : "Urgent"
      },
      {
        "code" : "LA21587-3",
        "display" : "Less urgent"
      },
      {
        "code" : "LA21545-1",
        "display" : "Nonurgent"
      }]
    }]
  }
}

```
