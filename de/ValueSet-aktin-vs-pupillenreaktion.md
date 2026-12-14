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
  "description" : "Pupillenreaktion nach der Konzeptliste der Datenelemente 19 und 20019",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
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
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "301949001",
        "display" : "Brisk pupil near reaction (finding)"
      },
      {
        "code" : "301948009",
        "display" : "Delayed pupil near reaction (finding)"
      },
      {
        "code" : "13353005",
        "display" : "Absent pupil reaction (finding)"
      }]
    }]
  }
}

```
