# Composition (Präklinische Episodenzusammenfassung) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Composition (Präklinische Episodenzusammenfassung) 

**Usages:**

* Use this Profil: [Bundle (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-episodenzusammenfassung.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-episodenzusammenfassung.csv), [Excel](../StructureDefinition-aktin-pr-prae-episodenzusammenfassung.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-episodenzusammenfassung.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-episodenzusammenfassung",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-episodenzusammenfassung",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_episodenzusammenfassung",
  "title" : "Composition (Präklinische Episodenzusammenfassung)",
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
  "description" : "Klinisch relevante Angaben aus einem Notfalleinsatz des Rettungsdienstes als FHIR-Dokument. Die präklinische Episodenzusammenfassung ist das Ergebnis der Transformation einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll. Sie umfasst vorerst die Elemente der Priorität 1.",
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
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "fhirdocumentreference",
    "uri" : "http://hl7.org/fhir/documentreference",
    "name" : "FHIR DocumentReference"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Composition",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Composition",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Composition",
      "path" : "Composition",
      "short" : "Präklinische Episodenzusammenfassung (Composition)",
      "comment" : "Abschnittscodes: generische LOINC-Codes, wo der Inhalt auch in der Episodenzusammenfassung der Notaufnahme oder im Hospital Discharge Report vorkommt (8716-3, 29545-1, 87232-5), sonst Codes der NEMSIS-Familie in LOINC (67796-3, 67666-8). Erstbefund und Abschlussbefund stehen in denselben Abschnitten und unterscheiden sich durch die Kategorie Befundzeitpunkt an der Observation."
    },
    {
      "id" : "Composition.identifier",
      "path" : "Composition.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Composition.status",
      "path" : "Composition.status",
      "mustSupport" : true
    },
    {
      "id" : "Composition.type",
      "path" : "Composition.type",
      "short" : "Rettungsdienstprotokoll (LOINC 67796-3, EMS patient care report)",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "67796-3",
          "display" : "EMS patient care report - version 3 Document NEMSIS"
        }]
      }
    },
    {
      "id" : "Composition.subject",
      "path" : "Composition.subject",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.encounter",
      "path" : "Composition.encounter",
      "short" : "Notfalleinsatz des Rettungsdienstes",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.date",
      "path" : "Composition.date",
      "mustSupport" : true
    },
    {
      "id" : "Composition.author",
      "path" : "Composition.author",
      "short" : "Dokumentierende Person (Datenelement 5036) oder Standort des dokumentierenden Rettungsmittels (Projekt-ID, Datenelement 5004)",
      "comment" : "Die Projekt-ID ist ein Pflichtfeld des Protokolls. Der Standort lässt sich deshalb immer als Autor angeben. Die dokumentierende Person ist optional.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Practitioner",
        "http://hl7.org/fhir/StructureDefinition/PractitionerRole",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-standort"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.title",
      "path" : "Composition.title",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section",
      "path" : "Composition.section",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "code"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.code",
      "path" : "Composition.section.code",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.text",
      "path" : "Composition.section.text",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.entry",
      "path" : "Composition.section.entry",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:sectionVitalparameter",
      "path" : "Composition.section",
      "sliceName" : "sectionVitalparameter",
      "short" : "Vitalparameter und Scores Section",
      "definition" : "Vitalparameter und Scores",
      "comment" : "Das Alter (Datenelement 5052) steht in diesem Abschnitt, weil die Observation in einem Dokument von der Composition aus erreichbar sein muss.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Vitalparameter und Scores"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8716-3",
          "display" : "Vital signs"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Vitalparameter und Scores"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry",
      "path" : "Composition.section.entry",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-blutzucker",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-etco2",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-spo2-raumluft",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-rekapillarisierungszeit",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-schmerz-tolerabel",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-qsofa",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-news2",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-alter"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionBefunde",
      "path" : "Composition.section",
      "sliceName" : "sectionBefunde",
      "short" : "Befunde Section",
      "definition" : "Befunde",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionBefunde.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Befunde"
    },
    {
      "id" : "Composition.section:sectionBefunde.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "29545-1",
          "display" : "Physical findings note"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionBefunde.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionBefunde.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Befunde"
    },
    {
      "id" : "Composition.section:sectionBefunde.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionBefunde.entry",
      "path" : "Composition.section.entry",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bewusstseinslage",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-neurologische-auffaelligkeit",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-pupillensymmetrie",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-pupillenform",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-extremitaetenbewegung",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-ekg-befund",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-herzrhythmus",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-atmung",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-hautbefund",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-psychischer-zustand"]
      }]
    },
    {
      "id" : "Composition.section:sectionBefunde.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen",
      "path" : "Composition.section",
      "sliceName" : "sectionVerdachtsdiagnosen",
      "short" : "Verdachtsdiagnosen Section",
      "definition" : "Verdachtsdiagnosen",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Verdachtsdiagnosen"
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "67666-8",
          "display" : "EMS situation Narrative NEMSIS"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Verdachtsdiagnosen"
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.entry",
      "path" : "Composition.section.entry",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-verdachtsdiagnose"]
      }]
    },
    {
      "id" : "Composition.section:sectionVerdachtsdiagnosen.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionMedikation",
      "path" : "Composition.section",
      "sliceName" : "sectionMedikation",
      "short" : "Medikation Section",
      "definition" : "Medikation",
      "comment" : "Gaben im Einsatz und Vorbehandlung stehen vorerst im selben Abschnitt. Ob die Vorbehandlung einen eigenen Abschnitt bekommt, ist offen.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionMedikation.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Medikation"
    },
    {
      "id" : "Composition.section:sectionMedikation.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "87232-5",
          "display" : "Medication administration.brief"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionMedikation.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionMedikation.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Medikation"
    },
    {
      "id" : "Composition.section:sectionMedikation.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionMedikation.entry",
      "path" : "Composition.section.entry",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe",
        "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-vorbehandlung"]
      }]
    },
    {
      "id" : "Composition.section:sectionMedikation.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionHinweise",
      "path" : "Composition.section",
      "sliceName" : "sectionHinweise",
      "short" : "Hinweise Section",
      "definition" : "Hinweise",
      "comment" : "Enthält die QuestionnaireResponse keine Angaben für einen der anderen Abschnitte, trägt das Dokument nur diesen Abschnitt. Sein Text sagt, dass keine Angaben vorliegen. Er hat keine Einträge.",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionHinweise.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Hinweise"
    },
    {
      "id" : "Composition.section:sectionHinweise.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "48767-8",
          "display" : "Annotation comment [Interpretation] Narrative"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionHinweise.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionHinweise.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Hinweise"
    },
    {
      "id" : "Composition.section:sectionHinweise.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionHinweise.entry",
      "path" : "Composition.section.entry",
      "max" : "0"
    },
    {
      "id" : "Composition.section:sectionHinweise.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    }]
  }
}

```
