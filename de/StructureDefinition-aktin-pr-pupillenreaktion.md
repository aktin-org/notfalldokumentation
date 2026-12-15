# Pupillenreaktion (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Pupillenreaktion (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) and [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-pupillenreaktion.json)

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

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-pupillenreaktion.csv), [Excel](../StructureDefinition-aktin-pr-pupillenreaktion.xlsx), [Schematron](../StructureDefinition-aktin-pr-pupillenreaktion.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-pupillenreaktion",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_pupillenreaktion",
  "title" : "Pupillenreaktion (AKTIN)",
  "status" : "active",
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
  "description" : "Direkte Lichtreaktion der Pupille rechts oder links (Datenelemente 19 und 20019)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Observation' ist ein eigenständiges Profil nach dem Vorbild von 'mii-pr-icu-untersuchung-pupillenlichtreaktion-direkt'.\nEs leitet nicht von 'mii-pr-icu-untersuchung-pupillenlichtreaktion-direkt' ab, weil eine Vorgabe des Vorbilds eine Aussage des Datensatzes ausschließt.\nEs übernimmt die Festlegungen des Vorbilds und lockert nur diese Vorgabe. Die Abweichung und ihre Begründung\nstehen im Kommentar des Profils. Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach 'mii-pr-icu-untersuchung-pupillenlichtreaktion-direkt' gültig.",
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
      "path" : "Observation",
      "definition" : "Pupillenreaktion rechts (Datenelement 19) oder links (Datenelement 20019)",
      "comment" : "Eigenständiges Profil nach dem Vorbild des MII-Profils zur direkten Lichtreaktion der Pupille. Der Wert trägt seit dem 15.12.2026 die LOINC-Antwortcodes der MII. SNOMED CT führt für die Lichtreaktion keine Abstufung prompt und träge, die zuvor genutzten Codes bezeichneten die Naheinstellungsreaktion. Abweichung vom Vorbild: Der Wert DARF neben dem LOINC-Code den Code des Datensatzes als weiteres Coding führen, und category DARF den Befundzeitpunkt der präklinischen Notfalldokumentation tragen. Eine Instanz ohne diese beiden Zusätze erfüllt auch das Profil der MII. Präklinik: LichtreaktionRechts1 (5109), LichtreaktionLinks1 (5110), ersatzweise Lichtreaktion1 (5093)."
    },
    {
      "id" : "Observation.status",
      "path" : "Observation.status",
      "mustSupport" : true
    },
    {
      "id" : "Observation.category",
      "path" : "Observation.category",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "coding.system"
        }],
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.category:art",
      "path" : "Observation.category",
      "sliceName" : "art",
      "short" : "Art der Beobachtung: Exam",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Observation.category:art.coding",
      "path" : "Observation.category.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Observation.category:art.coding.system",
      "path" : "Observation.category.coding.system",
      "min" : 1,
      "patternUri" : "http://terminology.hl7.org/CodeSystem/observation-category"
    },
    {
      "id" : "Observation.category:art.coding.code",
      "path" : "Observation.category.coding.code",
      "min" : 1,
      "patternCode" : "exam"
    },
    {
      "id" : "Observation.category:befundzeitpunkt",
      "path" : "Observation.category",
      "sliceName" : "befundzeitpunkt",
      "short" : "Befundzeitpunkt der präklinischen Notfalldokumentation: Erstbefund oder Abschlussbefund bei Übergabe",
      "comment" : "Nur in der präklinischen Notfalldokumentation belegt. In der Notaufnahme entfällt die Angabe.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-befundzeitpunkt"
      }
    },
    {
      "id" : "Observation.category:befundzeitpunkt.coding",
      "path" : "Observation.category.coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Observation.category:befundzeitpunkt.coding.system",
      "path" : "Observation.category.coding.system",
      "min" : 1,
      "patternUri" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
    },
    {
      "id" : "Observation.category:befundzeitpunkt.coding.code",
      "path" : "Observation.category.coding.code",
      "min" : 1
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
        "code" : "45832002",
        "display" : "Pupil afferent light reaction"
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "patternString" : "Pupillenreaktion"
    },
    {
      "id" : "Observation.subject",
      "path" : "Observation.subject",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.encounter",
      "path" : "Observation.encounter",
      "mustSupport" : true
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "mustSupport" : true
    },
    {
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenreaktion"
      }
    },
    {
      "id" : "Observation.dataAbsentReason",
      "path" : "Observation.dataAbsentReason",
      "short" : "nicht ausgefüllt",
      "mustSupport" : true
    },
    {
      "id" : "Observation.bodySite",
      "path" : "Observation.bodySite",
      "short" : "rechts: 52378001, links: 16089004",
      "min" : 1,
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://gematik.de/fhir/isik/ValueSet/mii-vs-icu-bodysite-observation-pupillenbefund"
      }
    }]
  }
}

```
