# Typ Verlegung Entlassung Kombi - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Typ Verlegung Entlassung Kombi 

 **References** 

* [Aufenthalt (AKTIN)](StructureDefinition-aktin-pr-aufenthalt.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-referral-discharge",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2025-07-31T12:23:01+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-referral-discharge",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.11.30"
  }],
  "version" : "2.0.0",
  "name" : "TypVerlegungEntlassungKombi",
  "title" : "Typ Verlegung Entlassung Kombi",
  "status" : "draft",
  "experimental" : false,
  "date" : "2025-07-31T12:23:59+02:00",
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
  "description" : "Typ Verlegung Entlassung Kombi aus den beiden Value Sets",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "compose" : {
    "include" : [{
      "valueSet" : ["http://aktin.org/fhir/ValueSet/aktin-vs-referral-actions"]
    },
    {
      "valueSet" : ["http://aktin.org/fhir/ValueSet/aktin-vs-discharge-disposition"]
    }]
  }
}

```
