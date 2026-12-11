# Isolation (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Resource Profile: Isolation (AKTIN) 

**Usages:**

* Refer to this Profile: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-isolation.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-aktin-pr-isolation.csv), [Excel](../StructureDefinition-aktin-pr-isolation.xlsx), [Schematron](../StructureDefinition-aktin-pr-isolation.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-isolation",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_isolation",
  "title" : "Isolation (AKTIN)",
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
  "description" : "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Procedure' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKProzedur'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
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
  "type" : "Procedure",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKProzedur",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Procedure",
      "path" : "Procedure",
      "definition" : "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten",
      "constraint" : [{
        "key" : "aktin-iso-1",
        "severity" : "error",
        "human" : "Der Grund der Isolation MUSS angegeben sein, außer bei status = not-done oder unknown.",
        "expression" : "status = 'not-done' or status = 'unknown' or reasonCode.exists()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"
      }]
    },
    {
      "id" : "Procedure.identifier",
      "path" : "Procedure.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Procedure.code.coding",
      "path" : "Procedure.code.coding",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "40174006",
        "display" : "Isolation procedure (procedure)"
      }
    },
    {
      "id" : "Procedure.subject",
      "path" : "Procedure.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Procedure.performed[x]",
      "path" : "Procedure.performed[x]",
      "short" : "Zeitpunkt oder Zeitraum der Isolation (in ISiKProzedur verpflichtend)"
    },
    {
      "id" : "Procedure.reasonCode",
      "path" : "Procedure.reasonCode",
      "short" : "Grund der Isolation; verpflichtend, außer bei status not-done oder unknown",
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Procedure.reasonCode.coding",
      "path" : "Procedure.reasonCode.coding",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-isolation-reason"
      }
    }]
  }
}

```
