# Unfallmechanismus (SNOMED) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Unfallmechanismus (SNOMED) 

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
  "id" : "aktin-vs-accident-mechanism",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T12:26:29+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-accident-mechanism",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.4"
  }],
  "version" : "2.0.0",
  "name" : "Accident_mechanism",
  "title" : "Unfallmechanismus (SNOMED)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16T20:00:21+00:00",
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
  "description" : "Unfallmechanismus (SNOMED)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "immutable" : false,
  "copyright" : "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "425359009",
        "display" : "Blunt injury (disorder)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "stumpf"
        }]
      },
      {
        "code" : "262560006",
        "display" : "Penetrating wound (disorder)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "penetrierend"
        }]
      }]
    }]
  }
}

```
