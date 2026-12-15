# Alter gesichert oder geschätzt - AKTIN Notfalldokumentation v2.0.0

## Extension: Alter gesichert oder geschätzt 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Alter (Präklinik)](StructureDefinition-aktin-pr-prae-alter.md)
* Examples for this Extension: [Bundle/aktin-beispiel-prae-storyboard2](Bundle-aktin-beispiel-prae-storyboard2.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-xt-prae-alter-sicherheit.json)

### Formale Ansichten des Extension-Inhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

Diese Struktur ist abgeleitet von [Extension](http://hl7.org/fhir/R4/extensibility.html#Extension) 

#### Terminology Bindings (Differential)

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Extension](http://hl7.org/fhir/R4/extensibility.html#Extension) 

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Extension](http://hl7.org/fhir/R4/extensibility.html#Extension) 

#### Terminology Bindings (Differential)

 **Snapshot-Ansicht** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Extension](http://hl7.org/fhir/R4/extensibility.html#Extension) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-xt-prae-alter-sicherheit.csv), [Excel](../StructureDefinition-aktin-xt-prae-alter-sicherheit.xlsx), [Schematron](../StructureDefinition-aktin-xt-prae-alter-sicherheit.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-xt-prae-alter-sicherheit",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-alter-sicherheit",
  "version" : "2.0.0",
  "name" : "AKTIN_XT_prae_alter_sicherheit",
  "title" : "Alter gesichert oder geschätzt",
  "status" : "active",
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
  "description" : "Gibt an, ob das Alter der Patientin oder des Patienten gesichert oder geschätzt ist (ValiditaetAlter, 5053).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [{
    "type" : "element",
    "expression" : "Observation"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Alter gesichert oder geschätzt",
      "definition" : "Gibt an, ob das Alter der Patientin oder des Patienten gesichert oder geschätzt ist (ValiditaetAlter, 5053)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-alter-sicherheit"
    },
    {
      "id" : "Extension.value[x]",
      "path" : "Extension.value[x]",
      "min" : 1,
      "type" : [{
        "code" : "Coding"
      }],
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-gesichert-geschaetzt"
      }
    }]
  }
}

```
