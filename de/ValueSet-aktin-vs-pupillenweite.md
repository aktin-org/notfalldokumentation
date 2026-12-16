# Pupillenweite - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Pupillenweite 

 **References** 

* [Pupillenweite (AKTIN)](StructureDefinition-aktin-pr-pupillenweite.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-pupillenweite",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.49"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_pupillenweite",
  "title" : "Pupillenweite",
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
  "description" : "Pupillenweite nach der Konzeptliste der Datenelemente 18 und 20018",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite",
      "concept" : [{
        "code" : "D",
        "display" : "weit"
      },
      {
        "code" : "M",
        "display" : "mittel"
      },
      {
        "code" : "C",
        "display" : "eng"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "188557000",
        "display" : "Large pupil (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "weit"
        }]
      },
      {
        "code" : "420335002",
        "display" : "Medium size pupil (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "mittel"
        }]
      },
      {
        "code" : "301939004",
        "display" : "Constricted pupil (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "eng"
        }]
      }]
    }]
  }
}

```
