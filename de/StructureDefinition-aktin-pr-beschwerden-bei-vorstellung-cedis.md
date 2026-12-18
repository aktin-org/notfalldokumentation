# Beschwerden bei Vorstellung CEDIS (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Beschwerden bei Vorstellung CEDIS (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Condition](http://hl7.org/fhir/R4/condition.html) 

#### Terminology Bindings (Differential)

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Condition](http://hl7.org/fhir/R4/condition.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Condition](http://hl7.org/fhir/R4/condition.html) 

#### Terminology Bindings (Differential)

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Condition](http://hl7.org/fhir/R4/condition.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.csv), [Excel](../StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.xlsx), [Schematron](../StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-beschwerden-bei-vorstellung-cedis",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_beschwerden_bei_vorstellung_cedis",
  "title" : "Beschwerden bei Vorstellung CEDIS (AKTIN)",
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
  "description" : "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "sct-concept",
    "uri" : "http://snomed.info/conceptdomain",
    "name" : "SNOMED CT Concept Domain Binding"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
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
    "identity" : "sct-attr",
    "uri" : "http://snomed.org/attributebinding",
    "name" : "SNOMED CT Attribute Binding"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Condition",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Condition",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Condition",
      "path" : "Condition",
      "definition" : "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1"
    },
    {
      "id" : "Condition.identifier",
      "path" : "Condition.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Condition.clinicalStatus",
      "path" : "Condition.clinicalStatus",
      "patternCodeableConcept" : {
        "coding" : [{
          "code" : "active"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Condition.category",
      "path" : "Condition.category",
      "mustSupport" : true
    },
    {
      "id" : "Condition.category.coding",
      "path" : "Condition.category.coding",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "1269489004",
        "display" : "Chief complaint (observable entity)"
      }
    },
    {
      "id" : "Condition.code",
      "path" : "Condition.code",
      "min" : 1,
      "constraint" : [{
        "key" : "aktin-cedis-1",
        "severity" : "error",
        "human" : "Die Beschwerde bei Vorstellung trägt entweder einen CEDIS-Code oder die Angabe, warum sie fehlt (data-absent-reason), nicht beides.",
        "expression" : "coding.exists() xor extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.code.extension:dataAbsentReason",
      "path" : "Condition.code.extension",
      "sliceName" : "dataAbsentReason",
      "short" : "Beschwerde bei Vorstellung nicht bekannt",
      "comment" : "CEDIS hat keinen Code für „unbekannt“. Ist die Beschwerde nicht bekannt, trägt code kein coding, sondern diese Extension, in der Regel mit dem Wert unknown. Seit Version 2.0.0 (NOTD-13). Bis dahin stand „Unbekannt“ als NullFlavor UNK im ValueSet.",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/StructureDefinition/data-absent-reason"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.code.coding",
      "path" : "Condition.code.coding",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-cedis30"
      }
    },
    {
      "id" : "Condition.subject",
      "path" : "Condition.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.encounter",
      "path" : "Condition.encounter",
      "short" : "Aufenthalt in der Notaufnahme",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.onset[x]",
      "path" : "Condition.onset[x]",
      "short" : "Ereigniseintritt beziehungsweise Symptombeginn (20101)",
      "definition" : "Genauer Zeitpunkt des Ereigniseintritts bzw. Symptombeginns bei Schlaganfall, Herzinfarkt, Unfall, Reanimation, etc. (minimal Angabe des Datums und der Uhrzeit) – oder – auf der Basis der Angabe einer Symptomdauer ausgerechnetes Datum (minimal Angabe des Datums)",
      "comment" : "Das Element ist Pflicht, das Datensatzelement 20101 ist optional. Ist der Ereigniseintritt unbekannt, trägt onsetDateTime keinen Wert, sondern die Extension data-absent-reason, in der Regel mit dem Wert unknown. Das entspricht effectiveTime/low mit nullFlavor=\"UNK\" im Problem Concern Act (1.2.276.0.76.10.4039) des CDA-Leitfadens der Transitionsversion. Seit Version 2.0.0 (NOTD-65).",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }],
      "constraint" : [{
        "key" : "aktin-onset-1",
        "severity" : "error",
        "human" : "Der Ereigniseintritt trägt entweder einen Zeitpunkt oder die Angabe, warum er fehlt (data-absent-reason), nicht beides.",
        "expression" : "hasValue() xor extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.onset[x].extension",
      "path" : "Condition.onset[x].extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Condition.onset[x].extension:dataAbsentReason",
      "path" : "Condition.onset[x].extension",
      "sliceName" : "dataAbsentReason",
      "short" : "Ereigniseintritt nicht bekannt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/StructureDefinition/data-absent-reason"]
      }],
      "mustSupport" : true
    }]
  }
}

```
