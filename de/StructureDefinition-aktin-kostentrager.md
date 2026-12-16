# Kostenträger (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Kostenträger (AKTIN) 

**Usages:**

* This Profil is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-kostentrager.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKVersicherungsverhaeltnisGesetzlich](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKVersicherungsverhaeltnisGesetzlich) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKVersicherungsverhaeltnisGesetzlich](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKVersicherungsverhaeltnisGesetzlich) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [ISiKVersicherungsverhaeltnisGesetzlich](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKVersicherungsverhaeltnisGesetzlich) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [ISiKVersicherungsverhaeltnisGesetzlich](https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKVersicherungsverhaeltnisGesetzlich) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-kostentrager.csv), [Excel](../StructureDefinition-aktin-kostentrager.xlsx), [Schematron](../StructureDefinition-aktin-kostentrager.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-kostentrager",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-kostentrager",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_kostentrager",
  "title" : "Kostenträger (AKTIN)",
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
  "description" : "Hauptkostenträger des Falles bei gesetzlicher Krankenversicherung, auf Basis von ISiKVersicherungsverhaeltnisGesetzlich",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "purpose" : "Hinweise, bitte beachten\n\nDieses AKTIN-Profil zu 'Coverage' ist direkt abgeleitet vom Profil des bekannten Bausteins 'ISiKVersicherungsverhaeltnisGesetzlich'.\nEs gibt die formalen Erfordernisse an, welche die AKTIN-spezifischen Eigenschaften\nzum existierendes Profil zusätzlich vorhanden sein müssen und welche Constraints gelten.\nDiese sind im 'Differential View' direkt ersichtlich.\n\nEs dient dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung\nder Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten.",
  "fhirVersion" : "4.0.1",
  "kind" : "resource",
  "abstract" : false,
  "type" : "Coverage",
  "baseDefinition" : "https://gematik.de/fhir/isik/StructureDefinition/ISiKVersicherungsverhaeltnisGesetzlich",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Coverage",
      "path" : "Coverage",
      "short" : "Kostenträger",
      "definition" : "Hauptkostenträger des Falles (Datenelement 20096). Für die gesetzliche Krankenversicherung gilt dieses Profil.\nBei Selbstzahlern gilt ISiKVersicherungsverhaeltnisSelbstzahler, bei sonstigen Kostenträgern ISiKVersicherungsverhaeltnisSonstige.",
      "comment" : "Profil ist Übersicht über AKTIN-spezifische Gegebenheiten"
    },
    {
      "id" : "Coverage.subscriber.identifier",
      "path" : "Coverage.subscriber.identifier",
      "short" : "Versichertennummer (Datenelement 21582, Identifikation des Versicherungsverhältnisses)"
    },
    {
      "id" : "Coverage.subscriber.identifier.value",
      "path" : "Coverage.subscriber.identifier.value",
      "short" : "Versichertennummer"
    },
    {
      "id" : "Coverage.beneficiary",
      "path" : "Coverage.beneficiary",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Coverage.payor.identifier",
      "path" : "Coverage.payor.identifier",
      "comment" : "ISiK verlangt das Institutionskennzeichen des Kostenträgers. Der Datensatz der Transitionsversion enthält es nicht."
    },
    {
      "id" : "Coverage.payor.display",
      "path" : "Coverage.payor.display",
      "short" : "Name des Kostenträgers (Datenelement 21579)"
    }]
  }
}

```
