# Kontrastmittelallergie (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Kontrastmittelallergie (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-kontrastmittelallergie.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAllergieUnvertraeglichkeit](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAllergieUnvertraeglichkeit) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAllergieUnvertraeglichkeit](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAllergieUnvertraeglichkeit) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKAllergieUnvertraeglichkeit](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAllergieUnvertraeglichkeit) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAllergieUnvertraeglichkeit](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAllergieUnvertraeglichkeit) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-kontrastmittelallergie.csv), [Excel](../StructureDefinition-aktin-pr-kontrastmittelallergie.xlsx), [Schematron](../StructureDefinition-aktin-pr-kontrastmittelallergie.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-kontrastmittelallergie",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-kontrastmittelallergie",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_kontrastmittelallergie",
  "title" : "Kontrastmittelallergie (AKTIN)",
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
  "description" : "Abgeleitete Angabe, ob eine Allergie gegen Kontrastmittel besteht (Datenelement 21599)",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'AllergyIntolerance' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKAllergieUnvertraeglichkeit'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
  "fhirVersion" : "4.0.1",
  "mapping" : [{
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
  "type" : "AllergyIntolerance",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKAllergieUnvertraeglichkeit",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "AllergyIntolerance",
      "path" : "AllergyIntolerance",
      "definition" : "Kontrastmittelallergie: ja (verificationStatus = confirmed) oder nein (verificationStatus = refuted)",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "AllergyIntolerance.verificationStatus",
      "path" : "AllergyIntolerance.verificationStatus",
      "min" : 1
    },
    {
      "id" : "AllergyIntolerance.category",
      "path" : "AllergyIntolerance.category",
      "patternCode" : "medication"
    },
    {
      "id" : "AllergyIntolerance.code.coding:snomed-ct",
      "path" : "AllergyIntolerance.code.coding",
      "sliceName" : "snomed-ct",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "385420005",
        "display" : "Contrast media (substance)"
      }
    },
    {
      "id" : "AllergyIntolerance.code.coding:atc",
      "path" : "AllergyIntolerance.code.coding",
      "sliceName" : "atc",
      "patternCoding" : {
        "system" : "http://fhir.de/CodeSystem/bfarm/atc",
        "code" : "V08",
        "display" : "Kontrastmittel"
      }
    },
    {
      "id" : "AllergyIntolerance.code.text",
      "path" : "AllergyIntolerance.code.text",
      "patternString" : "Kontrastmittelallergie"
    },
    {
      "id" : "AllergyIntolerance.patient",
      "path" : "AllergyIntolerance.patient",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    }]
  }
}

```
