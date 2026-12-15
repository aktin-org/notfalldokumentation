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

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

#### Terminology Bindings (Differential)

#### Constraints

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

#### Terminology Bindings (Differential)

#### Constraints

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [MedicationAdministration](http://hl7.org/fhir/R4/medicationadministration.html) 

 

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
  "description" : "Im Notfalleinsatz verabreichtes Medikament oder verabreichte Infusion nach dem Vorbild von ISiKMedikationsVerabreichung (ISiK 6.0.0)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'MedicationAdministration' ist ein eigenständiges Profil nach dem Vorbild von 'ISiKMedikationsVerabreichung'.\nEs leitet nicht von 'ISiKMedikationsVerabreichung' ab, weil eine Vorgabe des Vorbilds eine Aussage des Datensatzes ausschließt.\nEs übernimmt die Festlegungen des Vorbilds und lockert nur diese Vorgabe. Die Abweichung und ihre Begründung\nstehen im Kommentar des Profils. Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach 'ISiKMedikationsVerabreichung' gültig.",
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
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/MedicationAdministration",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationAdministration",
      "path" : "MedicationAdministration",
      "comment" : "Abbildung der Datenelemente:\nMedikamente (Medikamentengabe, 5200) und Infusionen (Infusionsgabe, 5201) in medicationCodeableConcept, je Gabe eine MedicationAdministration.\nDer Code der Spezifikation verbindet Wirkstoff und Applikationsweg, zum Beispiel 1001iv = Fentanyl i.v.\nDas FML-Mapping trennt beides: Wirkstoff nach SNOMED CT über aktin-cm-medikamente-wirkstoff und nach ATC über aktin-cm-medikamente-atc, Applikationsweg nach dosage.route über aktin-cm-medikamente-applikationsweg.\nDosis (MedikamentengabeDosis, 5202) und Infusionsmenge (InfusionsgabeMenge, 5203) sind Freitext und stehen in dosage.text. Ist die Angabe eine Zahl mit einer der Einheiten ml, mg, g oder µg, steht sie zusätzlich in dosage.dose. FHIR R4 verlangt dosage.dose oder dosage.rate[x], sobald dosage vorhanden ist (Invariante mad-1), und der Applikationsweg steht in dosage. Fehlt eine lesbare Menge, trägt dosage.dose deshalb die Extension data-absent-reason mit dem Wert unknown.\nCodes mit der Endung xx (vorbehandelt mit …) sind keine Gabe im Einsatz und folgen dem Profil aktin-pr-prae-vorbehandlung.\nFHIR verlangt effective[x]. Das Notfalleinsatzprotokoll kennt keinen Zeitpunkt je Gabe, deshalb gilt der Einsatzzeitraum von der Alarmierung (5043) bis zur Patientenübergabe (5049) als effectivePeriod. Fehlt eine der beiden Zeiten, gilt der Zeitpunkt der Dokumentation als effectiveDateTime.",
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
      "patternCode" : "completed",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x]",
      "path" : "MedicationAdministration.medication[x]",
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
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding:ATC-DE",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "ATC-DE",
      "short" : "ATC-Code nach der ConceptMap aktin-cm-medikamente-atc",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Coding",
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKATCCoding"]
      }],
      "patternCoding" : {
        "system" : "http://fhir.de/CodeSystem/bfarm/atc"
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding:SCT",
      "path" : "MedicationAdministration.medication[x].coding",
      "sliceName" : "SCT",
      "short" : "Wirkstoff nach der ConceptMap aktin-cm-medikamente-wirkstoff",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Coding",
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKSnomedCTCoding"]
      }],
      "patternCoding" : {
        "system" : "http://snomed.info/sct"
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.medication[x].coding:MIND-Medikament",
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
      "id" : "MedicationAdministration.medication[x].coding:MIND-Infusion",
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
      "id" : "MedicationAdministration.medication[x].text",
      "path" : "MedicationAdministration.medication[x].text",
      "short" : "Anzeigename des Codes der Spezifikation, wie ihn die Antwort trägt",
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
      "id" : "MedicationAdministration.subject.reference",
      "path" : "MedicationAdministration.subject.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.context",
      "path" : "MedicationAdministration.context",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.effective[x]",
      "path" : "MedicationAdministration.effective[x]",
      "comment" : "Das Notfalleinsatzprotokoll kennt keinen Zeitpunkt je Gabe. Zeitbezug ist deshalb der Einsatzzeitraum von der Alarmierung (5043) bis zur Patientenübergabe (5049) als effectivePeriod. Der Zeitraum sagt nur, dass die Gabe im Einsatz erfolgte, nicht wann. Fehlt eine der beiden Zeiten, gilt der Zeitpunkt der Dokumentation als effectiveDateTime.",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage",
      "path" : "MedicationAdministration.dosage",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage.text",
      "path" : "MedicationAdministration.dosage.text",
      "short" : "Dosis einschließlich Einheit (5202) beziehungsweise Infusionsmenge (5203) als Freitext",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage.route",
      "path" : "MedicationAdministration.dosage.route",
      "short" : "Applikationsweg aus dem Code der Spezifikation",
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage.route.coding",
      "path" : "MedicationAdministration.dosage.route.coding",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "$this"
        }],
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationAdministration.dosage.route.coding:SNOMED-CT",
      "path" : "MedicationAdministration.dosage.route.coding",
      "sliceName" : "SNOMED-CT",
      "short" : "Applikationsweg nach der ConceptMap aktin-cm-medikamente-applikationsweg",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Coding",
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKSnomedCTCoding"]
      }],
      "patternCoding" : {
        "system" : "http://snomed.info/sct"
      },
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "https://gematik.de/fhir/isik/ValueSet/SctRouteOfAdministration"
      }
    },
    {
      "id" : "MedicationAdministration.dosage.dose",
      "path" : "MedicationAdministration.dosage.dose",
      "short" : "Dosis oder Infusionsmenge als Menge, wenn als Zahl mit Einheit dokumentiert. Sonst data-absent-reason.",
      "comment" : "Abweichung vom Vorbild ISiKMedikationsVerabreichung: Das Vorbild verlangt an der Dosis Wert, System und Code (MedicationQuantityDoseForm). Dosis und Infusionsmenge sind im Notfalleinsatzprotokoll Freitext oder fehlen. FHIR R4 verlangt zugleich dosage.dose oder dosage.rate[x], sobald dosage vorhanden ist (mad-1), und der Applikationsweg steht in dosage. Ist keine Menge lesbar, trägt dosage.dose deshalb die Extension data-absent-reason. Eine Gabe mit lesbarer Menge erfüllt auch die Vorgabe des Vorbilds.",
      "mustSupport" : true
    }]
  }
}

```
