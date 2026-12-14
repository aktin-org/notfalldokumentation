# Kristalloide Infusionslösungen (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Kristalloide Infusionslösungen (AKTIN) ( Abstrakt Experimentell ) 

**Usages:**

* This Profil is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-kristalloide-infusionslosungen.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-kristalloide-infusionslosungen.csv), [Excel](../StructureDefinition-aktin-pr-kristalloide-infusionslosungen.xlsx), [Schematron](../StructureDefinition-aktin-pr-kristalloide-infusionslosungen.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-kristalloide-infusionslosungen",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-kristalloide-infusionslosungen",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_kristalloide_infusionslosungen",
  "title" : "Kristalloide Infusionslösungen (AKTIN)",
  "status" : "active",
  "experimental" : true,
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
  "description" : "Profile for documenting a medication administration: Kristalloide Infusionslösungen",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "**Hinweis**: Diese Profile gehören noch nicht zu diesem\nImplementerungsleitfaden und sind nicht dazu gedacht,\nimplementiert zu werden. Sie machen deutlich, welche\nweiteren AKTIN-spezifischen Profile von MedicationAdministration vorbereitet sind.\nSie fußen zum Teil auf den bekannten Bausteinen wie ISiKProzedur etc.\n\nSie dienen dem Aufzeigen der semantischen Annotationen des\nzugrundeliegenden Konzepts und optional der Bindung der Valusets\nan Antwort-Auswahllisten, kodierten Zusatzinformationen und\nMaßeinheiten. Die Profile können in zukünftigen Leitfäden\nformal aufgenommen werden.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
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
  },
  {
    "identity" : "w3c.prov",
    "uri" : "http://www.w3.org/ns/prov",
    "name" : "W3C PROV"
  }],
  "kind" : "resource",
  "abstract" : true,
  "type" : "MedicationAdministration",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/MedicationAdministration",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationAdministration",
      "path" : "MedicationAdministration",
      "comment" : "AKTIN-spezifisches Profil, für spätere Nutzung"
    },
    {
      "id" : "MedicationAdministration.id",
      "path" : "MedicationAdministration.id",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.identifier",
      "path" : "MedicationAdministration.identifier",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.status",
      "path" : "MedicationAdministration.status",
      "patternCode" : "completed",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.category",
      "path" : "MedicationAdministration.category",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x]",
      "path" : "MedicationAdministration.medication[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "rules" : "open"
      },
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding",
      "path" : "MedicationAdministration.medication[x].coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "$this"
        }],
        "rules" : "open"
      },
      "min" : 2,
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding:SNOMED-CT",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "SNOMED-CT",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "51644004",
        "display" : "Electrolytic agent (substance)"
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding:ATCWHO",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "ATCWHO",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://www.whocc.no/atc",
        "code" : "B05BB",
        "display" : "Solutions affecting the electrolyte balance"
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.subject",
      "path" : "MedicationAdministration.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.effective[x]",
      "path" : "MedicationAdministration.effective[x]",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage",
      "path" : "MedicationAdministration.dosage",
      "mustSupport" : true
    }]
  }
}

```
