# Zuweiser - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Zuweiser 

 **References** 

* [Zuweisung (AKTIN)](StructureDefinition-aktin-pr-zuweisung.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-referral-setting",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T10:48:01+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-referral-setting",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.42"
  }],
  "version" : "2.0.0",
  "name" : "Referral_setting",
  "title" : "Zuweiser",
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
  "description" : "Zuweiser",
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
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser",
      "concept" : [{
        "code" : "KVNPIK",
        "display" : "KV-Notfallpraxis am Krankenhaus"
      },
      {
        "code" : "KVNDAK",
        "display" : "KV-Notdienst außerhalb des Krankenhauses"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "305931005",
        "display" : "Referral by general practitioner (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Vertragsarzt/Praxis"
        }]
      },
      {
        "code" : "397721007",
        "display" : "Referral by Accident and Emergency (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Rettungsdienst"
        }]
      },
      {
        "code" : "305925007",
        "display" : "Referral by Accident and Emergency doctor (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Notarzt"
        }]
      },
      {
        "code" : "107724000",
        "display" : "Patient transfer (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Klinik/Verlegung"
        }]
      },
      {
        "code" : "183877003",
        "display" : "Private referral (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "ohne"
        }]
      },
      {
        "code" : "74964007",
        "display" : "Other (qualifier value)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Andere"
        }]
      }]
    }]
  }
}

```
