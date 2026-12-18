# Beschwerdedynamik - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Beschwerdedynamik 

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
  "id" : "aktin-vs-complaint-dynamics",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T11:59:17+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-complaint-dynamics",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.3"
  }],
  "version" : "2.0.0",
  "name" : "Complaint_dynamics",
  "title" : "Beschwerdedynamik",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-18T14:50:57+00:00",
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
  "description" : "Beschwerdedynamik",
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
        "code" : "263730007",
        "display" : "Continual (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "unverändert"
        }]
      },
      {
        "code" : "255314001",
        "display" : "Progressive (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "progredient"
        }]
      },
      {
        "code" : "37865006",
        "display" : "Regressive (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "regredient"
        }]
      },
      {
        "code" : "103338009",
        "display" : "In full remission (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "remittiert"
        }]
      },
      {
        "code" : "255341006",
        "display" : "Fluctuating (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "fluktuierend"
        }]
      },
      {
        "code" : "7087005",
        "display" : "Intermittent (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "intermittierend"
        }]
      }]
    }]
  }
}

```
