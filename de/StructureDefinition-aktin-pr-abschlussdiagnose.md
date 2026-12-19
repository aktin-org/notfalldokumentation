# Abschlussdiagnose (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Abschlussdiagnose (AKTIN) 

**Usages:**

* Refer to this Profil: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-abschlussdiagnose.json)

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

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKDiagnose](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKDiagnose) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-abschlussdiagnose.csv), [Excel](../StructureDefinition-aktin-pr-abschlussdiagnose.xlsx), [Schematron](../StructureDefinition-aktin-pr-abschlussdiagnose.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-abschlussdiagnose",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_abschlussdiagnose",
  "title" : "Abschlussdiagnose (AKTIN)",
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
  "description" : "Abschlussdiagnose der Notaufnahme auf Basis von ISiKDiagnose (ISiK 6.0.0)",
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
      "definition" : "Abschlussdiagnose der Notaufnahme (Datenelement 10012)",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Condition.code.coding:ICD-10-GM",
      "path" : "Condition.code.coding",
      "sliceName" : "ICD-10-GM",
      "short" : "ICD-10 (Datenelement 44) bzw. ICD-10 Sekundärdiagnose (Datenelement 29508)"
    },
    {
      "id" : "Condition.code.coding:ICD-10-GM.extension:Seitenlokalisation",
      "path" : "Condition.code.coding.extension",
      "sliceName" : "Seitenlokalisation",
      "short" : "Seitenlokalisation (kein eigenes Datenelement)",
      "comment" : "Der Datensatz der Transitionsversion hat für die Seite der Diagnose kein eigenes Datenelement. Die Extension stammt aus ISiKDiagnose und kann angegeben werden, wenn die ICD-10-GM-Kodierung eine Seite trägt (R, L oder B). Ist zusätzlich ein lateralisiertes SNOMED-CT-Konzept angegeben, müssen beide Seitenangaben übereinstimmen. bodySite wird für die Seite nicht verwendet, wenn die Körperstelle bereits im Code enthalten ist."
    },
    {
      "id" : "Condition.code.coding:ICD-10-GM.extension:Diagnosesicherheit",
      "path" : "Condition.code.coding.extension",
      "sliceName" : "Diagnosesicherheit",
      "short" : "Zusatzkennzeichen (Datenelement 20024)"
    },
    {
      "id" : "Condition.code.text",
      "path" : "Condition.code.text",
      "short" : "Freitext Abschlussdiagnose (Datenelement 42)",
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
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      }]
    }]
  }
}

```
