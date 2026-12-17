# Typ Verlegung - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Typ Verlegung 

 **References** 

* Included into [Typ Verlegung Entlassung Kombi](ValueSet-aktin-vs-referral-discharge.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-referral-actions",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2024-02-19T13:08:53+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-referral-actions",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.11.26"
  }],
  "version" : "2.0.0",
  "name" : "Referral_actions",
  "title" : "Typ Verlegung",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-17T12:21:06+00:00",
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
  "description" : "Typ Verlegung",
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
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions",
      "concept" : [{
        "code" : "1",
        "display" : "intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)"
      },
      {
        "code" : "3",
        "display" : "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/valueset-concept-comments",
          "valueString" : "Verlegung auf Beobachtungsstation des Integrierten Notfallzentrums bzw. der Notaufnahme Element wird auf TraumaRegister-Überwachung gemappt."
        }],
        "code" : "7",
        "display" : "intern: Beobachtungsstation der Notaufnahme/INZ"
      },
      {
        "code" : "5",
        "display" : "intern: Normalstation"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "37729005",
        "display" : "Patient transfer, in-hospital (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verlegung intern"
        }]
      },
      {
        "code" : "429202003",
        "display" : "Transfer of care to hospital (procedure)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Verlegung in ein anderes Krankenhaus"
        }]
      }]
    }]
  }
}

```
