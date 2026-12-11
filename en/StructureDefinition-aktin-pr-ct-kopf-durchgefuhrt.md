# CT Kopf durchgeführt (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Resource Profile: CT Kopf durchgeführt (AKTIN) 

**Usages:**

* Refer to this Profile: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md)
* Examples for this Profile: [Procedure/BeispielCTKopfNichtDurchgefuehrt](Procedure-BeispielCTKopfNichtDurchgefuehrt.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.csv), [Excel](../StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.xlsx), [Schematron](../StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-ct-kopf-durchgefuhrt",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_ct_kopf_durchgefuhrt",
  "title" : "CT Kopf durchgeführt (AKTIN)",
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
  "description" : "Wurde ein selektives Kopf-CT durchgeführt?",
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
      "definition" : "Wurde ein selektives Kopf-CT durchgeführt?",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten",
      "constraint" : [{
        "key" : "aktin-proc-1",
        "severity" : "error",
        "human" : "Bei status = completed MUSS ein Durchführungszeitpunkt angegeben sein.",
        "expression" : "status = 'completed' implies performed.hasValue()",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"
      },
      {
        "key" : "aktin-proc-2",
        "severity" : "error",
        "human" : "Bei status = not-done oder unknown MUSS performed[x] statt eines Wertes die Extension data-absent-reason tragen.",
        "expression" : "(status = 'not-done' or status = 'unknown') implies (performed.hasValue().not() and performed.extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists())",
        "source" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"
      }]
    },
    {
      "id" : "Procedure.identifier",
      "path" : "Procedure.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Procedure.status",
      "path" : "Procedure.status",
      "short" : "completed = ja | not-done = nein | unknown = unbekannt",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-prozedur-status"
      }
    },
    {
      "id" : "Procedure.category",
      "path" : "Procedure.category",
      "min" : 1
    },
    {
      "id" : "Procedure.category.coding",
      "path" : "Procedure.category.coding",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "363679005",
        "display" : "Imaging (procedure)"
      }
    },
    {
      "id" : "Procedure.code.coding",
      "path" : "Procedure.code.coding",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "303653007",
        "display" : "Computed tomography of head (procedure)"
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
      "short" : "Zeitpunkt, wann Maßnahme durchgeführt wurde; bei not-done/unknown nur Extension data-absent-reason",
      "type" : [{
        "code" : "dateTime"
      }]
    }]
  }
}

```
