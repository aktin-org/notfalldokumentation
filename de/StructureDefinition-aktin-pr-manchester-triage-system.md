# Manchester Triage System (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Manchester Triage System (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) and [Ergebnis der Ersteinschätzung (AKTIN)](StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-manchester-triage-system.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Observation](http://hl7.org/fhir/R4/observation.html) 

#### Terminology Bindings (Differential)

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Observation](http://hl7.org/fhir/R4/observation.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Observation](http://hl7.org/fhir/R4/observation.html) 

#### Terminology Bindings (Differential)

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Observation](http://hl7.org/fhir/R4/observation.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-manchester-triage-system.csv), [Excel](../StructureDefinition-aktin-pr-manchester-triage-system.xlsx), [Schematron](../StructureDefinition-aktin-pr-manchester-triage-system.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-manchester-triage-system",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_manchester_triage_system",
  "title" : "Manchester Triage System (AKTIN)",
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
  "description" : "Triage nach Manchester Triage System",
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
  "type" : "Observation",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Observation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation"
    },
    {
      "id" : "Observation.identifier",
      "path" : "Observation.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Observation.category",
      "path" : "Observation.category",
      "mustSupport" : true
    },
    {
      "id" : "Observation.code",
      "path" : "Observation.code",
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.coding",
      "path" : "Observation.code.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "$this"
        }],
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.coding:SNOMED-CT",
      "path" : "Observation.code.coding",
      "sliceName" : "SNOMED-CT",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "1255867001",
        "display" : "Manchester Triage System (observable entity)"
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "patternString" : "Manchester Triage System"
    },
    {
      "id" : "Observation.subject",
      "path" : "Observation.subject",
      "short" : "Nutzung von AKTIN_PR_patient",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-manchestertriagesystem"
      }
    },
    {
      "id" : "Observation.component",
      "path" : "Observation.component",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "code"
        }],
        "rules" : "open"
      },
      "min" : 5
    },
    {
      "id" : "Observation.component:aktin-pr-mtsprasentationsdiagramm",
      "path" : "Observation.component",
      "sliceName" : "aktin-pr-mtsprasentationsdiagramm",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Observation.component:aktin-pr-mtsprasentationsdiagramm.code",
      "path" : "Observation.component.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
          "code" : "SCTPOCC-1269489004",
          "display" : "MTS-Präsentationsdiagramm"
        }]
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsprasentationsdiagramm.value[x]",
      "path" : "Observation.component.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsprasentationsdiagramm.value[x]:valueCodeableConcept",
      "path" : "Observation.component.value[x]",
      "sliceName" : "valueCodeableConcept",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-presenting-diagram"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_rot",
      "path" : "Observation.component",
      "sliceName" : "aktin-pr-mtsindikatoren_rot",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_rot.code",
      "path" : "Observation.component.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
          "code" : "SCTPOCC-49499008",
          "display" : "MTS-Indikatoren ROT"
        }]
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_rot.value[x]",
      "path" : "Observation.component.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_rot.value[x]:valueCodeableConcept",
      "path" : "Observation.component.value[x]",
      "sliceName" : "valueCodeableConcept",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-red"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_orange",
      "path" : "Observation.component",
      "sliceName" : "aktin-pr-mtsindikatoren_orange",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_orange.code",
      "path" : "Observation.component.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
          "code" : "SCTPOCC-25876001",
          "display" : "MTS-Indikatoren ORANGE"
        }]
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_orange.value[x]",
      "path" : "Observation.component.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_orange.value[x]:valueCodeableConcept",
      "path" : "Observation.component.value[x]",
      "sliceName" : "valueCodeableConcept",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-orange"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_gelb",
      "path" : "Observation.component",
      "sliceName" : "aktin-pr-mtsindikatoren_gelb",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_gelb.code",
      "path" : "Observation.component.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
          "code" : "SCTPOCC-103391001",
          "display" : "MTS-Indikatoren GELB"
        }]
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_gelb.value[x]",
      "path" : "Observation.component.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_gelb.value[x]:valueCodeableConcept",
      "path" : "Observation.component.value[x]",
      "sliceName" : "valueCodeableConcept",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-yellow"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_grun",
      "path" : "Observation.component",
      "sliceName" : "aktin-pr-mtsindikatoren_grun",
      "min" : 1,
      "max" : "*"
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_grun.code",
      "path" : "Observation.component.code",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
          "code" : "SCTPOCC-394848005",
          "display" : "MTS-Indikatoren GRÜN"
        }]
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_grun.value[x]",
      "path" : "Observation.component.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Observation.component:aktin-pr-mtsindikatoren_grun.value[x]:valueCodeableConcept",
      "path" : "Observation.component.value[x]",
      "sliceName" : "valueCodeableConcept",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-green"
      }
    }]
  }
}

```
