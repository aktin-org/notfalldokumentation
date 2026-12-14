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
  "date" : "2024-08-08T20:46:21+02:00",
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
        "display" : "Car occupant injured in other and unspecified transport accidents"
      },
      {
        "code" : "V69",
        "display" : "Occupant of heavy transport vehicle injured in other and unspecified transport accidents"
      },
      {
        "code" : "V79",
        "display" : "Bus occupant injured in other and unspecified transport accidents"
      },
      {
        "code" : "X59.9",
        "display" : "Exposure to unspecified factor causing other and unspecified injury"
      },
      {
        "code" : "W20",
        "display" : "Struck by thrown, projected or falling object"
      },
      {
        "code" : "Y00",
        "display" : "Assault by blunt object"
      },
      {
        "code" : "X96",
        "display" : "Assault by explosive material"
      },
      {
        "code" : "X99",
        "display" : "Assault by sharp object"
      },
      {
        "code" : "X93",
        "display" : "Assault by handgun discharge"
      },
      {
        "code" : "V99",
        "display" : "Unspecified transport accident"
      },
      {
        "code" : "V09",
        "display" : "Pedestrian injured in other and unspecified transport accidents"
      },
      {
        "code" : "V29.91",
        "display" : "Electric (assisted) bicycle rider (driver) (passenger) injured in unspecified traffic accident"
      },
      {
        "code" : "V19",
        "display" : "Pedal cycle rider injured in other and unspecified transport accidents"
      },
      {
        "code" : "V29.99",
        "display" : "Rider (driver) (passenger) of other motorcycle injured in unspecified traffic accident"
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA28130-5",
        "display" : "Height range of fall - Greater than 3 meters"
      },
      {
        "code" : "LA28131-3",
        "display" : "Height range of fall - Less than 3 meters"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "33036003",
        "display" : "Fall on same level (event)"
      },
      {
        "code" : "1264045009",
        "display" : "Electric scooter accident (event)"
      }]
    }]
  }
}

```
