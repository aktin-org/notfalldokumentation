# Allergie (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Allergie (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-allergie.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [AllergyIntolerance](http://hl7.org/fhir/R4/allergyintolerance.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [AllergyIntolerance](http://hl7.org/fhir/R4/allergyintolerance.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [AllergyIntolerance](http://hl7.org/fhir/R4/allergyintolerance.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [AllergyIntolerance](http://hl7.org/fhir/R4/allergyintolerance.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-allergie.csv), [Excel](../StructureDefinition-aktin-pr-allergie.xlsx), [Schematron](../StructureDefinition-aktin-pr-allergie.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-allergie",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-allergie",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_allergie",
  "title" : "Allergie (AKTIN)",
  "status" : "active",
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
  "description" : "Allergie oder Unverträglichkeit des Patienten als Freitext mit optional codiertem Agens",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "AllergyIntolerance",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/AllergyIntolerance",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "AllergyIntolerance",
      "path" : "AllergyIntolerance",
      "definition" : "Allergie oder Unverträglichkeit des Patienten (Datenelemente 10009, 35 und 21593)",
      "comment" : "Vorlage ist ISiKAllergieUnvertraeglichkeit (ISiK 6.0.0). Abweichend davon ist die SNOMED-CT-Codierung von code nicht verpflichtend,\nweil der Datensatz die Allergie als Freitext erfasst (Allergie Beschreibung, Datenelement 35)."
    },
    {
      "id" : "AllergyIntolerance.clinicalStatus",
      "path" : "AllergyIntolerance.clinicalStatus",
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.verificationStatus",
      "path" : "AllergyIntolerance.verificationStatus",
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.code",
      "path" : "AllergyIntolerance.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.code.coding",
      "path" : "AllergyIntolerance.code.coding",
      "short" : "Agens (Datenelement 21593), codiert nach SNOMED CT, ATC oder ASK",
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.code.text",
      "path" : "AllergyIntolerance.code.text",
      "short" : "Allergie Beschreibung (Datenelement 35)",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.patient",
      "path" : "AllergyIntolerance.patient",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "AllergyIntolerance.encounter",
      "path" : "AllergyIntolerance.encounter",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      }],
      "mustSupport" : true
    }]
  }
}

```
