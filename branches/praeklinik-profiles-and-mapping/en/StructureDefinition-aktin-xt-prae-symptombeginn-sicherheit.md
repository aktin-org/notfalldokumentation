# Symptombeginn gesichert oder geschätzt - AKTIN Notfalldokumentation v2.0.0

## Extension: Symptombeginn gesichert oder geschätzt 

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [Verdachtsdiagnose (Präklinik)](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-xt-prae-symptombeginn-sicherheit.json)

### Formal Views of Extension Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-aktin-xt-prae-symptombeginn-sicherheit.csv), [Excel](../StructureDefinition-aktin-xt-prae-symptombeginn-sicherheit.xlsx), [Schematron](../StructureDefinition-aktin-xt-prae-symptombeginn-sicherheit.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-xt-prae-symptombeginn-sicherheit",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-sicherheit",
  "version" : "2.0.0",
  "name" : "AKTIN_XT_prae_symptombeginn_sicherheit",
  "title" : "Symptombeginn gesichert oder geschätzt",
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
  "description" : "Gibt an, ob der Zeitpunkt des Symptombeginns gesichert oder geschätzt ist (SymptombeginnGesichert, 5041).",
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
    "expression" : "Condition"
  }],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Extension",
      "path" : "Extension",
      "short" : "Symptombeginn gesichert oder geschätzt",
      "definition" : "Gibt an, ob der Zeitpunkt des Symptombeginns gesichert oder geschätzt ist (SymptombeginnGesichert, 5041)."
    },
    {
      "id" : "Extension.extension",
      "path" : "Extension.extension",
      "max" : "0"
    },
    {
      "id" : "Extension.url",
      "path" : "Extension.url",
      "fixedUri" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-sicherheit"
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
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
      }
    }]
  }
}

```
