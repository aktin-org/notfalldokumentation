# Standort des Rettungsmittels (Präklinik) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Standort des Rettungsmittels (Präklinik) 

**Usages:**

* Use this Profil: [Bundle (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md)
* Refer to this Profil: [Notfalleinsatz (Präklinik)](StructureDefinition-aktin-pr-prae-einsatz.md) and [Composition (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-prae-standort.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Organization](http://hl7.org/fhir/R4/organization.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Organization](http://hl7.org/fhir/R4/organization.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Organization](http://hl7.org/fhir/R4/organization.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Organization](http://hl7.org/fhir/R4/organization.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-prae-standort.csv), [Excel](../StructureDefinition-aktin-pr-prae-standort.xlsx), [Schematron](../StructureDefinition-aktin-pr-prae-standort.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-prae-standort",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-standort",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_prae_standort",
  "title" : "Standort des Rettungsmittels (Präklinik)",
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
  "description" : "Standort, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel eine Rettungswache oder ein Notarztstandort. Der Standort ist Autor der präklinischen Episodenzusammenfassung, wenn keine dokumentierende Person genannt ist.",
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
    "identity" : "servd",
    "uri" : "http://www.omg.org/spec/ServD/1.0/",
    "name" : "ServD"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Organization",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Organization",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Organization",
      "path" : "Organization",
      "comment" : "Abbildung: Projekt-ID (ProjektID, 5004). Die Projekt-ID bezeichnet den Standort des dokumentierenden Rettungsmittels. Die zuständige Stelle vergibt sie, sie wird einmalig in den Stammdaten hinterlegt und beim Export übernommen. Dieselbe Projekt-ID steht deshalb in vielen Einsätzen. Den einzelnen Einsatz bezeichnet die Einsatznummer am Einsatz. Die Heimatleitstelle (5005) und der Gemeindeschlüssel des Standorts (5003) sind noch nicht abgebildet."
    },
    {
      "id" : "Organization.identifier",
      "path" : "Organization.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "type"
        }],
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:ProjektID",
      "path" : "Organization.identifier",
      "sliceName" : "ProjektID",
      "short" : "Projekt-ID des Standorts (Datenelement 5004)",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:ProjektID.type",
      "path" : "Organization.identifier.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
          "code" : "PROJEKT",
          "display" : "Projekt-ID"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:ProjektID.system",
      "path" : "Organization.identifier.system",
      "short" : "Namensraum der vergebenden Stelle",
      "mustSupport" : true
    },
    {
      "id" : "Organization.identifier:ProjektID.value",
      "path" : "Organization.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Organization.name",
      "path" : "Organization.name",
      "short" : "Name des Standorts, zum Beispiel der Rettungswache. Kein Datenelement des Protokolls.",
      "mustSupport" : true
    }]
  }
}

```
