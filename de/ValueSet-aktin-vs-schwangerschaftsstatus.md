# Schwangerschaftsstatus - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Schwangerschaftsstatus 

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
  "id" : "aktin-vs-schwangerschaftsstatus",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-schwangerschaftsstatus",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.11.46"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_schwangerschaftsstatus",
  "title" : "Schwangerschaftsstatus",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14",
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
  "description" : "Schwangerschaftsstatus nach der Konzeptliste des Datenelements 5. Ergänzende Codings zum Value Set SchwangerschaftsstatusVS von ISiK.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-schwangerschaft",
      "concept" : [{
        "code" : "1",
        "display" : "Patient ist schwanger"
      },
      {
        "code" : "0",
        "display" : "Patient ist nicht schwanger"
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "77386006",
        "display" : "Pregnancy (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Patient ist schwanger"
        }]
      },
      {
        "code" : "60001007",
        "display" : "Not pregnant (finding)",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Patient ist nicht schwanger"
        }]
      }]
    }]
  }
}

```
