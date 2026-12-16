# Unfallart Traumaregister - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Unfallart Traumaregister 

 **References** 

* [Unfallart TraumaRegister (AKTIN)](StructureDefinition-aktin-pr-unfallart-trauma-register.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-unfallart-traumaregister",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-08-08T20:33:01+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-unfallart-traumaregister",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.18"
  }],
  "version" : "2.0.0",
  "name" : "Unfallart_traumaregister",
  "title" : "Unfallart Traumaregister",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16",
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
  "description" : "Unfallart Traumaregister",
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
        "code" : "V49",
        "display" : "Car occupant injured in other and unspecified transport accidents",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - PKW-Insasse"
        }]
      },
      {
        "code" : "V69",
        "display" : "Occupant of heavy transport vehicle injured in other and unspecified transport accidents",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - LKW-Insasse"
        }]
      },
      {
        "code" : "V79",
        "display" : "Bus occupant injured in other and unspecified transport accidents",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - Bus-Insasse"
        }]
      },
      {
        "code" : "X59.9",
        "display" : "Exposure to unspecified factor causing other and unspecified injury",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - andere Unfallarten"
        }]
      },
      {
        "code" : "W20",
        "display" : "Struck by thrown, projected or falling object",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - Verschüttung"
        }]
      },
      {
        "code" : "Y00",
        "display" : "Assault by blunt object",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - Schlagverletzung"
        }]
      },
      {
        "code" : "X96",
        "display" : "Assault by explosive material",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - Explosion/Verpuffung"
        }]
      },
      {
        "code" : "X99",
        "display" : "Assault by sharp object",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - Stichverletzung"
        }]
      },
      {
        "code" : "X93",
        "display" : "Assault by handgun discharge",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige - Schussverletzung"
        }]
      },
      {
        "code" : "V99",
        "display" : "Unspecified transport accident",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - Sonstiger Verkehrsunfall"
        }]
      },
      {
        "code" : "V09",
        "display" : "Pedestrian injured in other and unspecified transport accidents",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - Fußgänger angefahren"
        }]
      },
      {
        "code" : "V19",
        "display" : "Pedal cycle rider injured in other and unspecified transport accidents",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr – Fahrrad"
        }]
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA28130-5",
        "display" : "Height range of fall - Greater than 3 meters",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sturz - Sturz mit Fallhöhe >= 3m"
        }]
      },
      {
        "code" : "LA28131-3",
        "display" : "Height range of fall - Less than 3 meters",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sturz - Sturz mit Fallhöhe < 3m"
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
          "value" : "Sturz - ebenerdiger Sturz"
        }]
      },
      {
        "code" : "1264045009",
        "display" : "Electric scooter accident (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr - E-Scooter"
        }]
      },
      {
        "code" : "1395876000",
        "display" : "Electric bicycle accident (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr – unterstütztes Fahrrad"
        }]
      },
      {
        "code" : "297186008",
        "display" : "Motorcycle accident (event)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verkehr – Motorradfahrer/-sozius"
        }]
      }]
    }]
  }
}

```
