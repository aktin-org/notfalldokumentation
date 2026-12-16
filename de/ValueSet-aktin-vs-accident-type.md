# Unfallkinetik - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Unfallkinetik 

 **References** 

* [Unfallkinetik (AKTIN)](StructureDefinition-aktin-pr-unfallkinetik.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-accident-type",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T12:41:43+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-accident-type",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.5"
  }],
  "version" : "2.0.0",
  "name" : "Accident_type",
  "title" : "Unfallkinetik",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16T13:21:33+00:00",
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
  "description" : "Unfallkinetik",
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
      "system" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
      "version" : "4.0.0",
      "concept" : [{
        "code" : "OTH",
        "display" : "Andere"
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA28131-3",
        "display" : "Height range of fall - Less than 3 meters",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sturz mit Fallhöhe < 3 m"
        }]
      },
      {
        "code" : "LA28130-5",
        "display" : "Height range of fall - Greater than 3 meters",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sturz mit Fallhöhe >= 3 m"
        }]
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "33036003",
        "display" : "Fall on same level (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Ebenerdiger Sturz"
        }]
      },
      {
        "code" : "269796009",
        "display" : "Shotgun accident (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schuss"
        }]
      },
      {
        "code" : "274923000",
        "display" : "Accident caused by edge tool (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Stich"
        }]
      },
      {
        "code" : "429061003",
        "display" : "Injury due to impact of moving subject with the stationary object (disorder)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Fahrzeug gegen (fest)stehendes Objekt"
        }]
      },
      {
        "code" : "39826003",
        "display" : "Struck by explosion (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Explosion"
        }]
      },
      {
        "code" : "33980000",
        "display" : "Deflagration (physical force)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verpuffung"
        }]
      },
      {
        "code" : "219236005",
        "display" : "Assault by striking with blunt object (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schlag"
        }]
      },
      {
        "code" : "242984003",
        "display" : "Injury of unknown intent due to impact with moving vehicle (disorder)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Fahrzeug gegen sich bewegendes Objekt"
        }]
      },
      {
        "code" : "242023009",
        "display" : "Asphyxia by burial under powder or solid matter (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verschüttung"
        }]
      },
      {
        "code" : "242559006",
        "display" : "Accident caused by surface earth or water movement (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Lawine"
        }]
      }]
    }]
  }
}

```
