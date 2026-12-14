# Medikamenten- und Infusionsgabe (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Medikamenten- und Infusionsgabe (Präklinik) 

**Usages:**

* Refer to this Profil: [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-medikationsgabe.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsVerabreichung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung) 

#### Terminology Bindings (Differential)

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsVerabreichung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKMedikationsVerabreichung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung) 

#### Terminology Bindings (Differential)

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKMedikationsVerabreichung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-medikationsgabe.csv), [Excel](../StructureDefinition-aktin-pr-prae-medikationsgabe.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-medikationsgabe.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-medikationsgabe",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_medikationsgabe",
  "title" : "Medikamenten- und Infusionsgabe (Präklinik)",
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
  "description" : "Im Notfalleinsatz verabreichtes Medikament oder verabreichte Infusion auf Basis von ISiKMedikationsVerabreichung (ISiK 6.0.0)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'MedicationAdministration' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKMedikationsVerabreichung'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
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
  "abstract" : false,
  "type" : "MedicationAdministration",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationAdministration",
      "path" : "MedicationAdministration",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten",
      "constraint" : [{
        "key" : "aktin-prae-med-1",
        "severity" : "error",
        "human" : "Das Medikament MUSS mit einem Code der Wertelisten „Medikamente“ oder „Infusionen“ der Spezifikation oder mit einem SNOMED-CT-Code angegeben sein.",
        "expression" : "medication.ofType(CodeableConcept).coding.where(system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente' or system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen' or system = 'http://snomed.info/sct').exists()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe"
      }]
    },
    {
      "id" : "MedicationAdministration.status",
      "path" : "MedicationAdministration.status",
      "patternCode" : "completed"
    },
    {
      "id" : "MedicationAdministration.medication[x]:medicationCodeableConcept",
      "path" : "MedicationAdministration.medication[x]",
      "sliceName" : "medicationCodeableConcept",
      "min" : 1,
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "MedicationAdministration.medication[x]:medicationCodeableConcept.coding:ATC-DE",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "ATC-DE",
      "short" : "ATC-Code nach der ConceptMap aktin-cm-medikamente-atc"
    },
    {
      "id" : "MedicationAdministration.medication[x]:medicationCodeableConcept.coding:SCT",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "SCT",
      "short" : "Wirkstoff nach der ConceptMap aktin-cm-medikamente-wirkstoff"
    },
    {
      "id" : "MedicationAdministration.medication[x]:medicationCodeableConcept.coding:MIND-Medikament",
      "path" : "MedicationAdministration.medication[x].coding",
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
      "id" : "MedicationAdministration.medication[x]:medicationCodeableConcept.coding:MIND-Infusion",
      "path" : "MedicationAdministration.medication[x].coding",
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
      "id" : "MedicationAdministration.subject",
      "path" : "MedicationAdministration.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "MedicationAdministration.context",
      "path" : "MedicationAdministration.context",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }]
    },
    {
      "id" : "MedicationAdministration.dosage.text",
      "path" : "MedicationAdministration.dosage.text",
      "short" : "Dosis einschließlich Einheit (5202) beziehungsweise Infusionsmenge (5203) als Freitext"
    },
    {
      "id" : "MedicationAdministration.dosage.route",
      "path" : "MedicationAdministration.dosage.route",
      "short" : "Applikationsweg aus dem Code der Spezifikation"
    },
    {
      "id" : "MedicationAdministration.dosage.route.coding:SNOMED-CT",
      "path" : "MedicationAdministration.dosage.route.coding",
      "sliceName" : "SNOMED-CT",
      "short" : "Applikationsweg nach der ConceptMap aktin-cm-medikamente-applikationsweg"
    },
    {
      "id" : "MedicationAdministration.dosage.dose",
      "path" : "MedicationAdministration.dosage.dose",
      "short" : "Infusionsmenge in ml, wenn als Zahl dokumentiert"
    }]
  }
}

```
