# Bundle (Episodenzusammenfassung Notaufnahmeregister) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Bundle (Episodenzusammenfassung Notaufnahmeregister) 

**Usages:**

* Examples for this Profil: [Bundle/aktin-beispiel-transitionsversion-storyboard1](Bundle-aktin-beispiel-transitionsversion-storyboard1.md), [Bundle/aktin-beispiel-transitionsversion-storyboard2](Bundle-aktin-beispiel-transitionsversion-storyboard2.md) and [Bundle/aktin-beispiel-transitionsversion-storyboard3](Bundle-aktin-beispiel-transitionsversion-storyboard3.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Bundle](http://hl7.org/fhir/R4/bundle.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.csv), [Excel](../StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.xlsx), [Schematron](../StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister",
  "title" : "Bundle (Episodenzusammenfassung Notaufnahmeregister)",
  "status" : "draft",
  "date" : "2026-12-23T13:59:39+00:00",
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
  "description" : "Bundle für Informationen zu einer Behandlungsepisode in der Notaufnahme.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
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
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Bundle",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Bundle",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Bundle",
      "path" : "Bundle",
      "short" : "Bundle Episodenzusammenfassung Notaufnahmeregister",
      "definition" : "Bundle Episodenzusammenfassung Notaufnahmeregister."
    },
    {
      "id" : "Bundle.identifier",
      "path" : "Bundle.identifier",
      "short" : "Instance identifier des Bundles",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.type",
      "path" : "Bundle.type",
      "fixedCode" : "document"
    },
    {
      "id" : "Bundle.timestamp",
      "path" : "Bundle.timestamp",
      "short" : "Zeitstempel der Erzeugung des Bundles",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.link",
      "path" : "Bundle.link",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry",
      "path" : "Bundle.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "resource"
        },
        {
          "type" : "profile",
          "path" : "resource"
        }],
        "rules" : "open"
      },
      "short" : "Entry resource im Bundle Episodenzusammenfassung Notaufnahmeregister",
      "definition" : "Eine Entry resource die im Bundle Episodenzusammenfassung Notaufnahmeregister enthalten ist.",
      "comment" : "Muss das Bundle Episodenzusammenfassung Notaufnahmeregister als estes enthalten. Weitere Constraints sind im Composition-Profil spezifiziert.",
      "min" : 3
    },
    {
      "id" : "Bundle.entry.fullUrl",
      "path" : "Bundle.entry.fullUrl",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry.resource",
      "path" : "Bundle.entry.resource",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry.search",
      "path" : "Bundle.entry.search",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry.request",
      "path" : "Bundle.entry.request",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry.response",
      "path" : "Bundle.entry.response",
      "max" : "0"
    },
    {
      "id" : "Bundle.entry:composition",
      "path" : "Bundle.entry",
      "sliceName" : "composition",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry:composition.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Composition",
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"]
      }]
    },
    {
      "id" : "Bundle.entry:patient",
      "path" : "Bundle.entry",
      "sliceName" : "patient",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry:patient.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Patient",
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Bundle.entry:aufenthalt",
      "path" : "Bundle.entry",
      "sliceName" : "aufenthalt",
      "short" : "Aufenthalt in der Notaufnahme mit Fallnummer und Episodennummer",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry:aufenthalt.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Encounter",
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      }]
    },
    {
      "id" : "Bundle.entry:kostentraeger",
      "path" : "Bundle.entry",
      "sliceName" : "kostentraeger",
      "short" : "Hauptkostenträger",
      "comment" : "Gesetzlich versichert: AKTIN_PR_kostentrager. Selbstzahler: ISiKVersicherungsverhaeltnisSelbstzahler. Sonstige: ISiKVersicherungsverhaeltnisSonstige.",
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry:kostentraeger.resource",
      "path" : "Bundle.entry.resource",
      "type" : [{
        "code" : "Coverage"
      }]
    }]
  }
}

```
