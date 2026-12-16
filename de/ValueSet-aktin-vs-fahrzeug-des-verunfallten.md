# Fahrzeug des Verunfallten - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Fahrzeug des Verunfallten 

 **References** 

* [Fahrzeug des Verunfallten (AKTIN)](StructureDefinition-aktin-pr-fahrzeug-des-verunfallten.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-fahrzeug-des-verunfallten",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-06-26T13:29:30+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-fahrzeug-des-verunfallten",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.8"
  }],
  "version" : "2.0.0",
  "name" : "Fahrzeug_des_verunfallten",
  "title" : "Fahrzeug des Verunfallten",
  "status" : "draft",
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
  "description" : "Fahrzeug des Verunfallten",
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
      "system" : "http://hl7.org/fhir/sid/icd-10",
      "concept" : [{
        "code" : "V09.3",
        "display" : "Pedestrian injured in unspecified traffic accident",
        "designation" : [{
          "language" : "de-DE",
          "value" : "kein Fahrzeug - als Fußgänger angefahren"
        }]
      }]
    },
    {
      "system" : "http://terminology.hl7.org/CodeSystem/v3-NullFlavor",
      "version" : "4.0.0",
      "concept" : [{
        "code" : "OTH",
        "display" : "Andere"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "71783008",
        "display" : "Automobile, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "PKW"
        }]
      },
      {
        "code" : "12247004",
        "display" : "Truck, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "LKW"
        }]
      },
      {
        "code" : "22674006",
        "display" : "Motor bus, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Bus"
        }]
      },
      {
        "code" : "90748009",
        "display" : "Motorcycle, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Motorrad"
        }]
      },
      {
        "code" : "303973000",
        "display" : "Agricultural vehicle (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Traktor"
        }]
      },
      {
        "code" : "31493009",
        "display" : "Pedal cycle, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Fahrrad"
        }]
      },
      {
        "code" : "705415002",
        "display" : "Assistive cycle (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "unterstütztes Fahrrad"
        }]
      },
      {
        "code" : "465073007",
        "display" : "Assistive scooter, electric-motor-driven (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "E-Scooter"
        }]
      },
      {
        "code" : "38548008",
        "display" : "Streetcar, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Straßenbahn"
        }]
      },
      {
        "code" : "62193008",
        "display" : "Railway train, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Zug"
        }]
      },
      {
        "code" : "21753002",
        "display" : "Aircraft, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Flugzeug"
        }]
      },
      {
        "code" : "12561005",
        "display" : "Watercraft, device (physical object)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schiff"
        }]
      }]
    }]
  }
}

```
