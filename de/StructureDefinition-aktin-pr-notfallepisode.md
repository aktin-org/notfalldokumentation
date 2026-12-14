# Notfallepisode (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Notfallepisode (AKTIN) 

**Usages:**

* Use this Profil: [Bundle (Präklinische Episodenzusammenfassung)](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md)
* Refer to this Profil: [Aufenthalt (AKTIN)](StructureDefinition-aktin-pr-aufenthalt.md) and [Notfalleinsatz (Präklinik)](StructureDefinition-aktin-pr-prae-einsatz.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-notfallepisode.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [EpisodeOfCare](http://hl7.org/fhir/R4/episodeofcare.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [EpisodeOfCare](http://hl7.org/fhir/R4/episodeofcare.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [EpisodeOfCare](http://hl7.org/fhir/R4/episodeofcare.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [EpisodeOfCare](http://hl7.org/fhir/R4/episodeofcare.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-notfallepisode.csv), [Excel](../StructureDefinition-aktin-pr-notfallepisode.xlsx), [Schematron](../StructureDefinition-aktin-pr-notfallepisode.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-notfallepisode",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_notfallepisode",
  "title" : "Notfallepisode (AKTIN)",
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
  "description" : "Notfallepisode von der präklinischen Versorgung bis zur Notaufnahme. Der Einsatz des Rettungsdienstes und der Aufenthalt in der Notaufnahme verweisen auf dieselbe Episode. Gemeinsamer Schlüssel ist die Einsatznummer.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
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
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "EpisodeOfCare",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/EpisodeOfCare",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "EpisodeOfCare",
      "path" : "EpisodeOfCare",
      "definition" : "Notfallepisode, die den Einsatz des Rettungsdienstes und den Aufenthalt in der Notaufnahme verbindet"
    },
    {
      "id" : "EpisodeOfCare.identifier",
      "path" : "EpisodeOfCare.identifier",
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
      "id" : "EpisodeOfCare.identifier:Einsatznummer",
      "path" : "EpisodeOfCare.identifier",
      "sliceName" : "Einsatznummer",
      "short" : "Einsatznummer des Rettungsdienstes (Notfalleinsatzprotokoll, Datenelement 5007)",
      "definition" : "Einsatznummer, unter der die Leitstelle oder der Rettungsdienst den Einsatz führt. Sie ordnet das Notfalleinsatzprotokoll dem Aufenthalt in der Notaufnahme zu.",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.identifier:Einsatznummer.type",
      "path" : "EpisodeOfCare.identifier.type",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
          "code" : "EINSATZ",
          "display" : "Einsatznummer"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.identifier:Einsatznummer.system",
      "path" : "EpisodeOfCare.identifier.system",
      "short" : "Namensraum der vergebenden Stelle, zum Beispiel der Leitstelle",
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.identifier:Einsatznummer.value",
      "path" : "EpisodeOfCare.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.status",
      "path" : "EpisodeOfCare.status",
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.patient",
      "path" : "EpisodeOfCare.patient",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "EpisodeOfCare.period",
      "path" : "EpisodeOfCare.period",
      "short" : "Zeitraum der Notfallepisode, vom Beginn des Einsatzes bis zum Ende des Aufenthalts in der Notaufnahme",
      "mustSupport" : true
    }]
  }
}

```
