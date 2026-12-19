# Substanz-Einfluss - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Substanz-Einfluss 

 **References** 

* [Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (AKTIN)](StructureDefinition-aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-substances-used",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-substances-used",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.23"
  }],
  "version" : "2.0.0",
  "name" : "Substance_used",
  "title" : "Substanz-Einfluss",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-19T16:05:22+00:00",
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
  "description" : "Patient unter Substanz-Einfluss?",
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
        "code" : "LA28145-3",
        "display" : "Patient is not influenced by substance use"
      },
      {
        "code" : "LA28144-6",
        "display" : "Unknown substance"
      },
      {
        "code" : "LA28139-6",
        "display" : "Alcohol"
      },
      {
        "code" : "LA22650-8",
        "display" : "Medication"
      },
      {
        "code" : "LA28141-2",
        "display" : "Illegal drug"
      },
      {
        "code" : "LA28142-0",
        "display" : "Multiple substances"
      },
      {
        "code" : "LA46-8",
        "display" : "Other"
      }]
    }]
  }
}

```
