# Pupillensymmetrie (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Pupillensymmetrie (Präklinik) 

**Usages:**

* Refer to this Profil: [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-pupillensymmetrie.json)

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

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-pupillensymmetrie.csv), [Excel](../StructureDefinition-aktin-pr-prae-pupillensymmetrie.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-pupillensymmetrie.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-pupillensymmetrie",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-pupillensymmetrie",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_pupillensymmetrie",
  "title" : "Pupillensymmetrie (Präklinik)",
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
  "description" : "Seitenvergleich der Pupillen im Erstbefund des Notfalleinsatzes: Anisokorie",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Observation' ist ein eigenständiges Profil nach dem Vorbild von 'mii-pr-icu-untersuchung-pupillensymmetrie'.\nEs leitet nicht von 'mii-pr-icu-untersuchung-pupillensymmetrie' ab, weil eine Vorgabe des Vorbilds eine Aussage des Datensatzes ausschließt.\nEs übernimmt die Festlegungen des Vorbilds und lockert nur diese Vorgabe. Die Abweichung und ihre Begründung\nstehen im Kommentar des Profils. Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach 'mii-pr-icu-untersuchung-pupillensymmetrie' gültig.",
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
      "comment" : "Abbildung: Pupillenweite1 (5092), Wert „Anisokorie“. Eigenständiges Profil nach dem Vorbild des MII-Profils zur Pupillensymmetrie: Code der Beobachtung, Werteliste und Seitenangabe für beide Augen sind übernommen. Abweichung: Der Wert DARF neben dem SNOMED-CT-Code den Code der Spezifikation als weiteres Coding führen, und category trägt zusätzlich den Befundzeitpunkt. Das MII-Profil schließt beides aus."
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
      "min" : 2,
      "mustSupport" : true
    },
    {
      "id" : "Observation.category:art",
      "path" : "Observation.category",
      "sliceName" : "art",
      "short" : "Art der Beobachtung: Exam",
      "min" : 1,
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
      "short" : "Erstbefund oder Abschlussbefund bei Übergabe",
      "min" : 1,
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
        "code" : "301942005",
        "display" : "Finding of proportion of pupil (finding)"
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "patternString" : "Pupillensymmetrie"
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
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "short" : "Zeitpunkt Erstbefund (5095) beziehungsweise Zeitpunkt Abschlussbefund (5222)",
      "type" : [{
        "code" : "dateTime"
      }],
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
        "strength" : "extensible",
        "valueSet" : "https://gematik.de/fhir/isik/ValueSet/mii-vs-icu-code-observation-pupillensymmetrie"
      }
    },
    {
      "id" : "Observation.value[x].coding",
      "path" : "Observation.value[x].coding",
      "mustSupport" : true
    },
    {
      "id" : "Observation.value[x].text",
      "path" : "Observation.value[x].text",
      "short" : "Freitext, zum Beispiel bei „Sonstige“",
      "mustSupport" : true
    },
    {
      "id" : "Observation.dataAbsentReason",
      "path" : "Observation.dataAbsentReason",
      "short" : "nicht untersucht = not-performed, nicht beurteilbar = unknown",
      "mustSupport" : true
    },
    {
      "id" : "Observation.bodySite",
      "path" : "Observation.bodySite",
      "short" : "beide Augen: 67019001",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "67019001"
        }]
      },
      "mustSupport" : true
    }]
  }
}

```
