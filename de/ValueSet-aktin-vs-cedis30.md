# CEDIS Presenting Complaint List 3.0 - AKTIN Notfalldokumentation v2.0.0

## ValueSet: CEDIS Presenting Complaint List 3.0 

 **References** 

* [Beschwerden bei Vorstellung CEDIS (AKTIN)](StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-cedis30",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-cedis30",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.61"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_cedis30",
  "title" : "CEDIS Presenting Complaint List 3.0",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-16T11:33:40+00:00",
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
  "description" : "CEDIS Presenting Complaint List 3.0",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30"
    },
    {
      "system" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
      "version" : "4.0.0",
      "concept" : [{
        "code" : "OTH",
        "display" : "Sonstiges"
      },
      {
        "code" : "UNK",
        "display" : "Unbekannt"
      }]
    }]
  }
}

```
