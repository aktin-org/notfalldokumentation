# Verdachtsdiagnose (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Verdachtsdiagnose (Präklinik) 

**Usages:**

* Refer to this Profil: [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-verdachtsdiagnose.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

#### Terminology Bindings (Differential)

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

#### Terminology Bindings (Differential)

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-verdachtsdiagnose.csv), [Excel](../StructureDefinition-aktin-pr-prae-verdachtsdiagnose.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-verdachtsdiagnose.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-verdachtsdiagnose",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-verdachtsdiagnose",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_verdachtsdiagnose",
  "title" : "Verdachtsdiagnose (Präklinik)",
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
  "description" : "Einsatzrelevante Verdachtsdiagnose des Notfalleinsatzes auf Basis von ISiKDiagnose (ISiK 6.0.0)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Condition' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKDiagnose'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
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
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Condition",
      "path" : "Condition",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Condition.extension:symptombeginnSicherheit",
      "path" : "Condition.extension",
      "sliceName" : "symptombeginnSicherheit",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-sicherheit"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.extension:symptombeginnVor24h",
      "path" : "Condition.extension",
      "sliceName" : "symptombeginnVor24h",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-vor-24h"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Condition.verificationStatus",
      "path" : "Condition.verificationStatus",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "provisional"
        }]
      }
    },
    {
      "id" : "Condition.severity",
      "path" : "Condition.severity",
      "short" : "Schweregrad aus den Codes 2001 bis 2914 der Verdachtsdiagnosen (5131)",
      "comment" : "Nur bei den Codes 2001 bis 2914. Sie verbinden eine Region mit einem Schweregrad. Die ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad ordnet „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity zu. „Lebensbedrohlich oder tödlich“ hat dort keine eigene Stufe und wird als SNOMED CT 442452003 „Life threatening severity“ übertragen. Das ist zulässig, weil die Bindung preferred ist.",
      "mustSupport" : true,
      "binding" : {
        "strength" : "preferred",
        "valueSet" : "http://hl7.org/fhir/ValueSet/condition-severity"
      }
    },
    {
      "id" : "Condition.code.coding",
      "path" : "Condition.code.coding",
      "min" : 1
    },
    {
      "id" : "Condition.code.coding:MIND",
      "path" : "Condition.code.coding",
      "sliceName" : "MIND",
      "short" : "Verdachtsdiagnose nach der Werteliste der Spezifikation (5131). Bis zur vollständigen Definition der zugehörigen ConceptMaps wird hier ausnahmsweise der Original-MIND-Code mitgegeben.",
      "comment" : "Der Slice ist 1..1, weil die ConceptMap aktin-cm-prae-verdachtsdiagnosen nach SNOMED CT noch unter fachlichem Review steht und die Transformation sie nicht anwendet. Bis dahin ist der Code der Spezifikation die einzige Kodierung der Verdachtsdiagnose. Er ist ein Code der Quellterminologie MIND 7.1 und keine Standardterminologie. Sobald die ConceptMap freigegeben ist, kommt ein Coding nach SNOMED CT hinzu, und die Kardinalität dieses Slices wird überprüft.",
      "min" : 1,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen"
      },
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen"
      }
    },
    {
      "id" : "Condition.code.coding:MIND.system",
      "path" : "Condition.code.coding.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Condition.code.coding:MIND.code",
      "path" : "Condition.code.coding.code",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Condition.subject",
      "path" : "Condition.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Condition.encounter",
      "path" : "Condition.encounter",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }]
    },
    {
      "id" : "Condition.onset[x]",
      "path" : "Condition.onset[x]",
      "short" : "Zeitpunkt Symptombeginn (5040)"
    }]
  }
}

```
