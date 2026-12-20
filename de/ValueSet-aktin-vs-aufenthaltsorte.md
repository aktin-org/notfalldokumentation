# Aufenthaltsorte - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Aufenthaltsorte 

 **References** 

* [Aufenthalt (AKTIN)](StructureDefinition-aktin-pr-aufenthalt.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-aufenthaltsorte",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-09-16T15:21:34+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-aufenthaltsorte",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.11.28"
  }],
  "version" : "2.0.0",
  "name" : "Aufenthaltsorte",
  "title" : "Aufenthaltsorte",
  "status" : "draft",
  "experimental" : false,
  "date" : "2025-08-08T16:16:05+02:00",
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
  "description" : "Aufenthaltsorte",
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
        "code" : "224884006",
        "display" : "Location within hospital premises (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Krankenhausanteil"
        }]
      },
      {
        "code" : "224890005",
        "display" : "Hospital reception area (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Tresen"
        }]
      },
      {
        "code" : "225741006",
        "display" : "Resuscitation room (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schockraum"
        }]
      },
      {
        "code" : "224886008",
        "display" : "Treatment room (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Behandlungsplatz ohne Monitoring"
        }]
      },
      {
        "code" : "224887004",
        "display" : "Hospital waiting room (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Wartefläche"
        }]
      },
      {
        "code" : "225746001",
        "display" : "Ward (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Aufnahmestation"
        }]
      },
      {
        "code" : "224880002",
        "display" : "Location within general practice premises (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Vertragsärztlicher Anteil"
        }]
      },
      {
        "code" : "288569007",
        "display" : "General practice reception area (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Tresen (Praxis)"
        }]
      },
      {
        "code" : "288570008",
        "display" : "General practice waiting room (environment)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Wartefläche"
        }]
      },
      {
        "code" : "288567009",
        "display" : "General practice treatment room (environment)"
      }]
    },
    {
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
      "concept" : [{
        "code" : "SCTPOCC-706643005",
        "display" : "Behandlungsplatz mit Monitoring"
      }]
    }]
  }
}

```
