# Notfalleinsatz (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Notfalleinsatz (Präklinik) 

**Usages:**

* Use this Profil: [Bundle (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md)
* Refer to this Profil: [Verweis auf das Notfalleinsatzprotokoll (AKTIN)](StructureDefinition-aktin-pr-dokumentverweis-praeklinik.md), [Alter (Präklinik)](StructureDefinition-aktin-pr-prae-alter.md), [Atmung (klinisch) (Präklinik)](StructureDefinition-aktin-pr-prae-atmung.md), [Bewusstseinslage (Präklinik)](StructureDefinition-aktin-pr-prae-bewusstseinslage.md)... Show 19 more, [Blutzucker (Präklinik)](StructureDefinition-aktin-pr-prae-blutzucker.md), [EKG-Befund (Präklinik)](StructureDefinition-aktin-pr-prae-ekg-befund.md), [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md), [etCO₂ unter Beatmung (Präklinik)](StructureDefinition-aktin-pr-prae-etco2.md), [Kraft der Extremität (Präklinik)](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.md), [Hautbefund (Präklinik)](StructureDefinition-aktin-pr-prae-hautbefund.md), [Herzaktion rhythmisch (Präklinik)](StructureDefinition-aktin-pr-prae-herzrhythmus.md), [Medikamenten- und Infusionsgabe (Präklinik)](StructureDefinition-aktin-pr-prae-medikationsgabe.md), [Neurologische Auffälligkeit (Präklinik)](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.md), [NEWS2-Score (Präklinik)](StructureDefinition-aktin-pr-prae-news2.md), [Psychischer Zustand (Präklinik)](StructureDefinition-aktin-pr-prae-psychischer-zustand.md), [Pupillenform (Präklinik)](StructureDefinition-aktin-pr-prae-pupillenform.md), [Pupillensymmetrie (Präklinik)](StructureDefinition-aktin-pr-prae-pupillensymmetrie.md), [qSOFA-Score (Präklinik)](StructureDefinition-aktin-pr-prae-qsofa.md), [Rekapillarisierungszeit (Präklinik)](StructureDefinition-aktin-pr-prae-rekapillarisierungszeit.md), [Schmerz tolerabel (Präklinik)](StructureDefinition-aktin-pr-prae-schmerz-tolerabel.md), [SpO₂ bei Raumluft gemessen (Präklinik)](StructureDefinition-aktin-pr-prae-spo2-raumluft.md), [Verdachtsdiagnose (Präklinik)](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.md) and [Vorbehandlung mit Medikament oder Infusion (Präklinik)](StructureDefinition-aktin-pr-prae-vorbehandlung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-einsatz.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Encounter](http://hl7.org/fhir/R4/encounter.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-einsatz.csv), [Excel](../StructureDefinition-aktin-pr-prae-einsatz.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-einsatz.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-einsatz",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_einsatz",
  "title" : "Notfalleinsatz (Präklinik)",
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
  "description" : "Notfalleinsatz des Rettungsdienstes als Bezugspunkt der präklinischen Befunde, Diagnosen und Medikationsgaben",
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
  "type" : "Encounter",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter",
      "comment" : "Vorläufiges Minimalprofil. Einsatzzeiten, Einsatzort, Rettungsmittel und Zielklinik folgen mit den späteren Prioritäten."
    },
    {
      "id" : "Encounter.identifier",
      "path" : "Encounter.identifier",
      "short" : "Einsatznummer",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "short" : "Kontakt außerhalb einer Einrichtung (Einsatzort)",
      "patternCoding" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "FLD",
        "display" : "field"
      },
      "mustSupport" : true
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.episodeOfCare",
      "path" : "Encounter.episodeOfCare",
      "short" : "Notfallepisode, die den Einsatz mit dem Aufenthalt in der Notaufnahme verbindet",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period",
      "path" : "Encounter.period",
      "short" : "Einsatzzeitraum",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.serviceProvider",
      "path" : "Encounter.serviceProvider",
      "short" : "Standort des dokumentierenden Rettungsmittels (Projekt-ID, Datenelement 5004)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-standort"]
      }],
      "mustSupport" : true
    }]
  }
}

```
