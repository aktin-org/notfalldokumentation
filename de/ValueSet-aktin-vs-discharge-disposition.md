# Typ Entlassung - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Typ Entlassung 

 **References** 

* Included into [Typ Verlegung Entlassung Kombi](ValueSet-aktin-vs-referral-discharge.md)
* [AKTIN Registermeldung als Questionnaire: NoKeda](Questionnaire-aktin-qq-nokeda.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-discharge-disposition",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-14T13:43:46+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-discharge-disposition",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.7"
  }],
  "version" : "2.0.0",
  "name" : "Discharge_disposition",
  "title" : "Typ Entlassung",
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
  "description" : "Typ Entlassung",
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
        "display" : "Sonstiges"
      }]
    },
    {
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-andere-entlassungsarten",
      "concept" : [{
        "code" : "6",
        "display" : "Kein Arztkontakt"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "371828006",
        "display" : "Patient deceased during stay (discharge status = dead) (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Tod"
        }]
      },
      {
        "code" : "225928004",
        "display" : "Patient self-discharge against medical advice (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Entlassung gegen ärztlichen Rat"
        }]
      },
      {
        "code" : "34596002",
        "display" : "Patient discharge, elopement (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Behandlung durch Pat. abgebrochen"
        }]
      },
      {
        "code" : "306689006",
        "display" : "Discharge to home (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Entlassung nach Hause"
        }]
      },
      {
        "code" : "306205009",
        "display" : "Referral to hospice (procedure)"
      },
      {
        "code" : "307374004",
        "display" : "Referral to rehabilitation service (procedure)"
      },
      {
        "code" : "25675004",
        "display" : "Patient transfer to skilled nursing facility (procedure)"
      },
      {
        "code" : "183515008",
        "display" : "Referral to physician (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Entlassung zu weiterbehandelnden Arzt"
        }]
      }]
    }]
  }
}

```
