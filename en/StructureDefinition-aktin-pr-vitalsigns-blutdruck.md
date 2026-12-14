# Blutdruck - AKTIN Notfalldokumentation v2.0.0

## Resource Profile: Blutdruck 

**Usages:**

* Refer to this Profile: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) and [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-vitalsigns-blutdruck.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-aktin-pr-vitalsigns-blutdruck.csv), [Excel](../StructureDefinition-aktin-pr-vitalsigns-blutdruck.xlsx), [Schematron](../StructureDefinition-aktin-pr-vitalsigns-blutdruck.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-vitalsigns-blutdruck",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_vitalsigns_blutdruck",
  "title" : "Blutdruck",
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
  "description" : "Datenelemente des Blutdrucks",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Observation' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKBlutdruckSystemischArteriell'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
  "fhirVersion" : "4.0.1",
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKBlutdruckSystemischArteriell",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation",
      "definition" : "Datenelemente des Blutdrucks",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "comment" : "Im Notfalleinsatzprotokoll ist der Zeitpunkt des Befunds optional (Datenelemente 5095 und 5222). Fehlt er, trägt effective[x] den Zeitpunkt der Dokumentation (QuestionnaireResponse.authored). Der Wert ist dann eine obere Schranke für den Messzeitpunkt und kein gemessener Zeitpunkt."
    },
    {
      "id" : "Observation.component:SystolicBP",
      "path" : "Observation.component",
      "sliceName" : "SystolicBP"
    },
    {
      "id" : "Observation.component:SystolicBP.code.coding:SCT",
      "path" : "Observation.component.code.coding",
      "sliceName" : "SCT",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "271649006",
        "display" : "Systolic blood pressure (observable entity)"
      }
    },
    {
      "id" : "Observation.component:DiastolicBP",
      "path" : "Observation.component",
      "sliceName" : "DiastolicBP"
    },
    {
      "id" : "Observation.component:DiastolicBP.code.coding:SCT",
      "path" : "Observation.component.code.coding",
      "sliceName" : "SCT",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "271650006",
        "display" : "Diastolic blood pressure (observable entity)"
      }
    },
    {
      "id" : "Observation.component:meanBP",
      "path" : "Observation.component",
      "sliceName" : "meanBP",
      "max" : "0"
    }]
  }
}

```
