# Atemfrequenz - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Atemfrequenz 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) and [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAtemfrequenz](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAtemfrequenz) 

#### Terminology Bindings (Differential)

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAtemfrequenz](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAtemfrequenz) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKAtemfrequenz](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAtemfrequenz) 

#### Terminology Bindings (Differential)

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKAtemfrequenz](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKAtemfrequenz) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.csv), [Excel](../StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.xlsx), [Schematron](../StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-vitalsigns-atemfrequenz",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_vitalsigns_atemfrequenz",
  "title" : "Atemfrequenz",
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
  "description" : "Atemzüge des Patienten pro Minute",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Observation' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKAtemfrequenz'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
  "fhirVersion" : "4.0.1",
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKAtemfrequenz",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation",
      "definition" : "Atemzüge des Patienten pro Minute",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Observation.category:befundzeitpunkt",
      "path" : "Observation.category",
      "sliceName" : "befundzeitpunkt",
      "short" : "Befundzeitpunkt der präklinischen Notfalldokumentation: Erstbefund oder Abschlussbefund bei Übergabe",
      "comment" : "Nur in der präklinischen Notfalldokumentation belegt. In der Notaufnahme entfällt die Angabe.",
      "min" : 0,
      "max" : "1",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
        }]
      },
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-befundzeitpunkt"
      }
    },
    {
      "id" : "Observation.code.coding:snomed",
      "path" : "Observation.code.coding",
      "sliceName" : "snomed",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "86290005",
        "display" : "Respiratory rate (observable entity)"
      }
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "patternString" : "Atemfrequenz"
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "comment" : "Im Notfalleinsatzprotokoll ist der Zeitpunkt des Befunds optional (Datenelemente 5095 und 5222). Fehlt er, trägt effective[x] den Zeitpunkt der Dokumentation (QuestionnaireResponse.authored). Der Wert ist dann eine obere Schranke für den Messzeitpunkt und kein gemessener Zeitpunkt."
    },
    {
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "short" : "Atemfrequenz in Atemzügen pro Minute"
    }]
  }
}

```
