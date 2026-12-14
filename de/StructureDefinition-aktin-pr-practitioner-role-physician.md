# Rolle (nur Arzt) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Rolle (nur Arzt) 

**Usages:**

* Refer to this Profil: [Aufenthalt (AKTIN)](StructureDefinition-aktin-pr-aufenthalt.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-practitioner-role-physician.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKRolleImKrankenhaus](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKRolleImKrankenhaus) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKRolleImKrankenhaus](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKRolleImKrankenhaus) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKRolleImKrankenhaus](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKRolleImKrankenhaus) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKRolleImKrankenhaus](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKRolleImKrankenhaus) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-practitioner-role-physician.csv), [Excel](../StructureDefinition-aktin-pr-practitioner-role-physician.xlsx), [Schematron](../StructureDefinition-aktin-pr-practitioner-role-physician.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-practitioner-role-physician",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-practitioner-role-physician",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_practitioner_role_physician",
  "title" : "Rolle (nur Arzt)",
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
  "description" : "Rolle des Gesundheitsdienstleistenden in der Notaufnahme, hier: nur vom Typ Arzt",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'PractitionerRole' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKRolleImKrankenhaus'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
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
  "type" : "PractitionerRole",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKRolleImKrankenhaus",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "PractitionerRole",
      "path" : "PractitionerRole",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "PractitionerRole.code",
      "path" : "PractitionerRole.code",
      "min" : 1,
      "max" : "1",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "309343006",
          "display" : "Physician"
        }]
      }
    }]
  }
}

```
