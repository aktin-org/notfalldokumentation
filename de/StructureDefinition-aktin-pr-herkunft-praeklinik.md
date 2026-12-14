# Herkunft aus der Präklinik (AKTIN) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Herkunft aus der Präklinik (AKTIN) 

**Usages:**

* This Profil is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-herkunft-praeklinik.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Provenance](http://hl7.org/fhir/R4/provenance.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Provenance](http://hl7.org/fhir/R4/provenance.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Provenance](http://hl7.org/fhir/R4/provenance.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Provenance](http://hl7.org/fhir/R4/provenance.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-herkunft-praeklinik.csv), [Excel](../StructureDefinition-aktin-pr-herkunft-praeklinik.xlsx), [Schematron](../StructureDefinition-aktin-pr-herkunft-praeklinik.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-herkunft-praeklinik",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-herkunft-praeklinik",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_herkunft_praeklinik",
  "title" : "Herkunft aus der Präklinik (AKTIN)",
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
  "description" : "Herkunftsangabe für Ressourcen der Notaufnahme, die aus der präklinischen Dokumentation übernommen wurden. Übernimmt die Notaufnahme eine präklinische Angabe in ihre eigene Dokumentation, zum Beispiel eine Vormedikation, dann entsteht eine eigene Ressource. Die Provenance nennt deren Quelle.",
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
    "identity" : "w3c.prov",
    "uri" : "http://www.w3.org/ns/prov",
    "name" : "W3C PROV"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "fhirauditevent",
    "uri" : "http://hl7.org/fhir/auditevent",
    "name" : "FHIR AuditEvent Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Provenance",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Provenance",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Provenance",
      "path" : "Provenance",
      "definition" : "Herkunft einer aus der präklinischen Dokumentation übernommenen Angabe"
    },
    {
      "id" : "Provenance.target",
      "path" : "Provenance.target",
      "short" : "Ressource der Notaufnahme, die aus einer präklinischen Angabe übernommen wurde",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.recorded",
      "path" : "Provenance.recorded",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent",
      "path" : "Provenance.agent",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.agent.who",
      "path" : "Provenance.agent.who",
      "short" : "Person oder Einrichtung der Notaufnahme, die die Angabe übernommen hat",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.entity",
      "path" : "Provenance.entity",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Provenance.entity.role",
      "path" : "Provenance.entity.role",
      "patternCode" : "source",
      "mustSupport" : true
    },
    {
      "id" : "Provenance.entity.what",
      "path" : "Provenance.entity.what",
      "short" : "Quelle: der Verweis auf das Notfalleinsatzprotokoll (aktin-pr-dokumentverweis-praeklinik) oder die präklinische Ressource selbst",
      "mustSupport" : true
    }]
  }
}

```
