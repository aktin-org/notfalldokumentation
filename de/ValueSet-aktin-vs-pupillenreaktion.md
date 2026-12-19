# Pupillenreaktion - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Pupillenreaktion 

 **References** 

* [Pupillenreaktion (AKTIN)](StructureDefinition-aktin-pr-pupillenreaktion.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-pupillenreaktion",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenreaktion",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.50"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_pupillenreaktion",
  "title" : "Pupillenreaktion",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-18",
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
  "description" : "Direkte Lichtreaktion der Pupille nach der Konzeptliste der Datenelemente 19 und 20019, mit den LOINC-Antwortcodes der MII",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc.",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion",
      "concept" : [{
        "code" : "B",
        "display" : "prompt"
      },
      {
        "code" : "D",
        "display" : "träge"
      },
      {
        "code" : "A",
        "display" : "keine"
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA25441-9",
        "display" : "Reactive to light",
        "designation" : [{
          "language" : "de-DE",
          "value" : "prompt"
        }]
      },
      {
        "code" : "LA24899-9",
        "display" : "Sluggishly reactive to light",
        "designation" : [{
          "language" : "de-DE",
          "value" : "träge"
        }]
      },
      {
        "code" : "LA25442-7",
        "display" : "Not reactive to light",
        "designation" : [{
          "language" : "de-DE",
          "value" : "keine"
        }]
      }]
    }]
  }
}

```
