# Vorbehandlung mit Medikament oder Infusion (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Vorbehandlung mit Medikament oder Infusion (Präklinik) 

**Usages:**

* Refer to this Profil: [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-vorbehandlung.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsInformation](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsInformation) 

#### Terminology Bindings (Differential)

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsInformation](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsInformation) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKMedikationsInformation](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsInformation) 

#### Terminology Bindings (Differential)

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsInformation](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsInformation) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-vorbehandlung.csv), [Excel](../StructureDefinition-aktin-pr-prae-vorbehandlung.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-vorbehandlung.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-vorbehandlung",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-vorbehandlung",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_vorbehandlung",
  "title" : "Vorbehandlung mit Medikament oder Infusion (Präklinik)",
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
  "description" : "Medikament oder Infusion, mit dem die Patientin oder der Patient vor dem Einsatz behandelt wurde (Dauermedikation, Gabe durch Dritte), auf Basis von ISiKMedikationsInformation (ISiK 6.0.0)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'MedicationStatement' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKMedikationsInformation'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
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
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "MedicationStatement",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsInformation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationStatement",
      "path" : "MedicationStatement",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten",
      "constraint" : [{
        "key" : "aktin-prae-med-2",
        "severity" : "error",
        "human" : "Das Medikament MUSS mit einem Code der Wertelisten „Medikamente“ oder „Infusionen“ der Spezifikation oder mit einem SNOMED-CT-Code angegeben sein.",
        "expression" : "medication.ofType(CodeableConcept).coding.where(system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente' or system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen' or system = 'http://snomed.info/sct').exists()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-vorbehandlung"
      }]
    },
    {
      "id" : "MedicationStatement.medication[x]:medicationCodeableConcept",
      "path" : "MedicationStatement.medication[x]",
      "sliceName" : "medicationCodeableConcept",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "MedicationStatement.medication[x]:medicationCodeableConcept.coding:ATC-DE",
      "path" : "MedicationStatement.medication[x].coding",
      "sliceName" : "ATC-DE",
      "short" : "ATC-Code nach der ConceptMap aktin-cm-medikamente-atc"
    },
    {
      "id" : "MedicationStatement.medication[x]:medicationCodeableConcept.coding:SCT",
      "path" : "MedicationStatement.medication[x].coding",
      "sliceName" : "SCT",
      "short" : "Wirkstoff nach der ConceptMap aktin-cm-medikamente-wirkstoff"
    },
    {
      "id" : "MedicationStatement.medication[x]:medicationCodeableConcept.coding:MIND-Medikament",
      "path" : "MedicationStatement.medication[x].coding",
      "sliceName" : "MIND-Medikament",
      "short" : "Code der Werteliste „Medikamente“ (5200), verbindet Wirkstoff und Applikationsweg",
      "min" : 0,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
      },
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-medikamente"
      }
    },
    {
      "id" : "MedicationStatement.medication[x]:medicationCodeableConcept.coding:MIND-Infusion",
      "path" : "MedicationStatement.medication[x].coding",
      "sliceName" : "MIND-Infusion",
      "short" : "Code der Werteliste „Infusionen“ (5201), verbindet Infusion und Applikationsweg",
      "min" : 0,
      "max" : "1",
      "patternCoding" : {
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
      },
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-infusionen"
      }
    },
    {
      "id" : "MedicationStatement.subject",
      "path" : "MedicationStatement.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "MedicationStatement.context",
      "path" : "MedicationStatement.context",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }]
    }]
  }
}

```
