# Aufenthalt (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Aufenthalt (AKTIN) 

**Usages:**

* Use this Profil: [Bundle (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.md)
* Refer to this Profil: [Abschlussdiagnose (AKTIN)](StructureDefinition-aktin-pr-abschlussdiagnose.md), [Allergie (AKTIN)](StructureDefinition-aktin-pr-allergie.md), [Beschwerden bei Vorstellung CEDIS (AKTIN)](StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.md), [Direkter Arztkontakt (AKTIN)](StructureDefinition-aktin-pr-direkter-arztkontakt.md)... Show 5 more, [Composition (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md), [Ergebnis der Ersteinschätzung (AKTIN)](StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.md), [Tetanusschutz (AKTIN)](StructureDefinition-aktin-pr-tetanusschutz.md), [Wildcard: Diagnostik (AKTIN)](StructureDefinition-aktin-pr-wildcard-diagnostik.md) and [Wildcard: Therapie (AKTIN)](StructureDefinition-aktin-pr-wildcard-therapie.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-aufenthalt.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKKontaktGesundheitseinrichtung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKKontaktGesundheitseinrichtung) 

#### Terminology Bindings (Differential)

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKKontaktGesundheitseinrichtung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKKontaktGesundheitseinrichtung) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKKontaktGesundheitseinrichtung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKKontaktGesundheitseinrichtung) 

#### Terminology Bindings (Differential)

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKKontaktGesundheitseinrichtung](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKKontaktGesundheitseinrichtung) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-aufenthalt.csv), [Excel](../StructureDefinition-aktin-pr-aufenthalt.xlsx), [Schematron](../StructureDefinition-aktin-pr-aufenthalt.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-aufenthalt",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_aufenthalt",
  "title" : "Aufenthalt (AKTIN)",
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
  "description" : "Aufenthalt in der Notaufnahme.",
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
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Encounter",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKKontaktGesundheitseinrichtung",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter",
      "definition" : "Aufenthalt in der Notaufnahme"
    },
    {
      "id" : "Encounter.identifier:Aufnahmenummer",
      "path" : "Encounter.identifier",
      "sliceName" : "Aufnahmenummer",
      "short" : "Fallnummer (Datenelement 20094)",
      "definition" : "Krankenhausinternes Kennzeichen des Behandlungsfalles (Fallnummer)"
    },
    {
      "id" : "Encounter.identifier:Episodennummer",
      "path" : "Encounter.identifier",
      "sliceName" : "Episodennummer",
      "short" : "Episodennummer (Datenelement 20093)",
      "definition" : "Kennzeichen der Behandlungsepisode in der Notaufnahme",
      "min" : 1,
      "max" : "1",
      "patternIdentifier" : {
        "type" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
            "code" : "EPI",
            "display" : "Episodennummer"
          }]
        }
      },
      "mustSupport" : true
    },
    {
      "id" : "Encounter.identifier:Episodennummer.type",
      "path" : "Encounter.identifier.type",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.identifier:Episodennummer.system",
      "path" : "Encounter.identifier.system",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.identifier:Episodennummer.value",
      "path" : "Encounter.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "short" : "in-progress | onleave | finished",
      "definition" : "in-progress | onleave | finished",
      "binding" : {
        "strength" : "required",
        "description" : "Eingeschränkter Status, z. B. vgl. FHIR R5",
        "valueSet" : "http://fhir.de/ValueSet/EncounterStatusDe"
      }
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "comment" : "Nach ISiK (ISiKEncounterClassDE) ambulant (AMB) oder stationär (IMP). EMER ist dort nicht zugelassen. Die Notaufnahme kennzeichnen serviceType (4525004 Emergency department patient visit) und hospitalization.admitSource (N = Notfall)."
    },
    {
      "id" : "Encounter.serviceType",
      "path" : "Encounter.serviceType",
      "min" : 1
    },
    {
      "id" : "Encounter.serviceType.coding",
      "path" : "Encounter.serviceType.coding",
      "patternCoding" : {
        "system" : "http://snomed.info/sct",
        "code" : "4525004",
        "display" : "Emergency department patient visit (procedure)"
      }
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Encounter.episodeOfCare",
      "path" : "Encounter.episodeOfCare",
      "short" : "Notfallepisode, die den Aufenthalt mit dem Einsatz des Rettungsdienstes verbindet. Trägt die Einsatznummer.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant.period",
      "path" : "Encounter.participant.period",
      "short" : "Arztkontakt (Zeitraum)"
    },
    {
      "id" : "Encounter.participant.period.start",
      "path" : "Encounter.participant.period.start",
      "short" : "Zeitpunkt erster Arztkontakt",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant.individual",
      "path" : "Encounter.participant.individual",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-practitioner-role-physician"]
      }]
    },
    {
      "id" : "Encounter.period",
      "path" : "Encounter.period",
      "short" : "Aufnahmezeitraum"
    },
    {
      "id" : "Encounter.period.start",
      "path" : "Encounter.period.start",
      "short" : "Aufnahmezeitpunkt (Datenelement 58), Datum und Zeit genau bis auf die Minute"
    },
    {
      "id" : "Encounter.period.end",
      "path" : "Encounter.period.end",
      "short" : "Ende Patientenkontakt (Datum und Zeit) = Zeitpunkt der Verlegung/Entlassung"
    },
    {
      "id" : "Encounter.diagnosis",
      "path" : "Encounter.diagnosis",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.diagnosis.rank",
      "path" : "Encounter.diagnosis.rank",
      "short" : "Reihenfolge der Abschlussdiagnosen, Rang 1 = führende Abschlussdiagnose (Datenelement 20023)"
    },
    {
      "id" : "Encounter.hospitalization.admitSource",
      "path" : "Encounter.hospitalization.admitSource",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass",
          "code" : "N",
          "display" : "Notfall"
        }]
      }
    },
    {
      "id" : "Encounter.hospitalization.dischargeDisposition",
      "path" : "Encounter.hospitalization.dischargeDisposition",
      "short" : "Typ Verlegung (Datenelement 20021) oder Typ Entlassung (Datenelement 20022)",
      "comment" : "Die Episodenzusammenfassung hat für Verlegung und Entlassung keinen eigenen Abschnitt. Die Angabe steht nur hier, kodiert in coding und als Text in text.",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-referral-discharge"
      }
    },
    {
      "id" : "Encounter.hospitalization.dischargeDisposition.text",
      "path" : "Encounter.hospitalization.dischargeDisposition.text",
      "short" : "Verlegung oder Entlassung als Text",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location",
      "path" : "Encounter.location",
      "short" : "Liste der Aufenthaltsorte, z. B. Schockraum (in der Transitionsversion nicht enthalten)"
    },
    {
      "id" : "Encounter.location.status",
      "path" : "Encounter.location.status",
      "short" : "active | completed",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location.physicalType",
      "path" : "Encounter.location.physicalType",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location.physicalType.coding",
      "path" : "Encounter.location.physicalType.coding",
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-aufenthaltsorte"
      }
    },
    {
      "id" : "Encounter.location.period",
      "path" : "Encounter.location.period",
      "short" : "Zeitraum (Start, ggf. Ende) des Aufenthalts des Patienten an diesem Ort",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location.period.start",
      "path" : "Encounter.location.period.start",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location.period.end",
      "path" : "Encounter.location.period.end",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location:Zimmer",
      "path" : "Encounter.location",
      "sliceName" : "Zimmer"
    },
    {
      "id" : "Encounter.location:Zimmer.period",
      "path" : "Encounter.location.period",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location:Bettenstellplatz",
      "path" : "Encounter.location",
      "sliceName" : "Bettenstellplatz"
    },
    {
      "id" : "Encounter.location:Bettenstellplatz.period",
      "path" : "Encounter.location.period",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location:Station",
      "path" : "Encounter.location",
      "sliceName" : "Station"
    },
    {
      "id" : "Encounter.location:Station.period",
      "path" : "Encounter.location.period",
      "min" : 1,
      "mustSupport" : true
    }]
  }
}

```
