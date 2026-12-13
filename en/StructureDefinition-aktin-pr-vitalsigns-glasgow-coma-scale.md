# Glasgow Coma Scale (GCS) - AKTIN Notfalldokumentation v2.0.0

## Resource Profile: Glasgow Coma Scale (GCS) 

**Usages:**

* Refer to this Profile: [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) and [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.csv), [Excel](../StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.xlsx), [Schematron](../StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-vitalsigns-glasgow-coma-scale",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_vitalsigns_glasgow_coma_scale",
  "title" : "Glasgow Coma Scale (GCS)",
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
  "description" : "Glasgow Coma Scale (GCS) mit Summe und Einzelwerten",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Observation' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKGCS'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
  "fhirVersion" : "4.0.1",
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKGCS",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation",
      "path" : "Observation",
      "definition" : "Glasgow Coma Scale (GCS): Summe (Datenelement 17) und Einzelwerte Augenöffnen (13), verbale Antwort (14), motorische Antwort (16)",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Observation.code.coding:snomed",
      "path" : "Observation.code.coding",
      "sliceName" : "snomed",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "248241002",
        "display" : "Glasgow coma score (observable entity)"
      }
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "patternString" : "Glasgow Coma Scale (GCS)"
    },
    {
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "short" : "GCS Summe (Datenelement 17)"
    },
    {
      "id" : "Observation.component:Eye",
      "path" : "Observation.component",
      "sliceName" : "Eye",
      "short" : "GCS Augenöffnen (Datenelement 13)"
    },
    {
      "id" : "Observation.component:Motor",
      "path" : "Observation.component",
      "sliceName" : "Motor",
      "short" : "GCS motorische Antwort (Datenelement 16)"
    },
    {
      "id" : "Observation.component:Verbal",
      "path" : "Observation.component",
      "sliceName" : "Verbal",
      "short" : "GCS verbale Antwort (Datenelement 14)"
    }]
  }
}

```
