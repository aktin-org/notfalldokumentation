# Composition (Episodenzusammenfassung Notaufnahmeregister) - AKTIN Notfalldokumentation v2.0.0

## Ressourcenprofil: Composition (Episodenzusammenfassung Notaufnahmeregister) 

**Usages:**

* Use this Profil: [Bundle (Episodenzusammenfassung Notaufnahmeregister)](StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Schlüsselelemente-Tabelle](#tabs-key) 
*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 **Schlüsselelemente-Ansicht** 

#### Terminology Bindings

#### Constraints

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 **Snapshot-AnsichtView** 

#### Terminology Bindings

#### Constraints

Diese Struktur ist abgeleitet von [Composition](http://hl7.org/fhir/R4/composition.html) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.csv), [Excel](../StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.xlsx), [Schematron](../StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-pr-episodenzusammenfassung-notaufnahmeregister",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-fmm",
    "valueInteger" : 1
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-standards-status",
    "valueCode" : "draft"
  }],
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister",
  "version" : "2.0.0",
  "name" : "AKTIN_PR_episodenzusammenfassung_notaufnahmeregister",
  "title" : "Composition (Episodenzusammenfassung Notaufnahmeregister)",
  "status" : "draft",
  "date" : "2026-12-19T16:05:22+00:00",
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
  "description" : "Informationen zu einer Behandlungsepisode in der Notaufnahme. Zusammenfassung im Rahmen des Notaufnahmeregisters von AKTIN als FHIR Dokument.",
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
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "fhirdocumentreference",
    "uri" : "http://hl7.org/fhir/documentreference",
    "name" : "FHIR DocumentReference"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Composition",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Composition",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Composition",
      "path" : "Composition",
      "short" : "Episodenzusammenfassung Notaufnahmeregister (Composition)",
      "definition" : "Episodenzusammenfassung Notaufnahmeregister (Composition). \n\nEine Composition ist ein Satz Informationen mit Gesundheitsbezug,\ndie in einem einzigen logischen Dokument zusammengefasst sind,\ndas eine einzige zusammenhängende Aussage enthält, seinen\neigenen Kontext etabliert und über eine klinische Bestätigung\nhinsichtlich des Urhebers der Aussage verfügt.\n\nEine Composition definiert zwar die Struktur, enthält jedoch\nnicht den Inhalt selbst: Der vollständige Inhalt eines Dokuments\nist vielmehr in einem Bundle enthalten, dessen erste enthaltene\nRessource die Composition ist."
    },
    {
      "id" : "Composition.identifier",
      "path" : "Composition.identifier",
      "short" : "Business Identifier dieser Episodenzusammenfassung Notaufnahmeregister "
    },
    {
      "id" : "Composition.status",
      "path" : "Composition.status",
      "short" : "Status der Episodenzusammenfassung Notaufnahmeregister"
    },
    {
      "id" : "Composition.type",
      "path" : "Composition.type",
      "short" : "Type der Composition (\"Episodenzusammenfassung Notaufnahmeregister\")",
      "definition" : "Gibt an dass diese Composition eine \"Episodenzusammenfassung Notaufnahmeregister\" ist",
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "97663-9",
          "display" : "Emergency medicine Emergency department Discharge summary"
        }]
      }
    },
    {
      "id" : "Composition.subject",
      "path" : "Composition.subject",
      "short" : "Patient der Episodenzusammenfassung Notaufnahmeregister",
      "definition" : "Für die Episodenzusammenfassung Notaufnahmeregister ist \"subject\" immer der Patient.",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      }]
    },
    {
      "id" : "Composition.encounter",
      "path" : "Composition.encounter",
      "short" : "Aufenthalt in der Notaufnahme mit Aufnahmezeitpunkt, Fallnummer, Episodennummer, Typ Verlegung oder Entlassung",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Composition.date",
      "path" : "Composition.date",
      "short" : "Datum der Erstellung der Episodenzusammenfassung Notaufnahmeregister"
    },
    {
      "id" : "Composition.author",
      "path" : "Composition.author",
      "short" : "Autor der Episodenzusammenfassung Notaufnahmeregister",
      "definition" : "Gibt an, wer für die Informationen in der Episodenzusammenfassung Notaufnahmeregister verantwortlich ist, nicht unbedingt, wer sie eingegeben hat.",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Practitioner",
        "http://hl7.org/fhir/StructureDefinition/PractitionerRole"]
      }]
    },
    {
      "id" : "Composition.title",
      "path" : "Composition.title",
      "short" : "Episodenzusammenfassung Notaufnahmeregister als Abschluss-Dokument",
      "definition" : "Offizielle, menschenlesbare Bezeichnung für die Zusammensetzung.\r\n\r\nFür dieses Dokument sollte \"Episodenzusammenfassung Notaufnahmeregister\" oder eine gleichwertige Übersetzung verwendet werden.",
      "mustSupport" : true
    },
    {
      "id" : "Composition.attester.mode",
      "path" : "Composition.attester.mode",
      "short" : "The type of attestation"
    },
    {
      "id" : "Composition.section",
      "path" : "Composition.section",
      "slicing" : {
        "discriminator" : [{
          "type" : "pattern",
          "path" : "code"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Sections für die Episodenzusammenfassung Notaufnahmeregister",
      "definition" : "Sections für die Episodenzusammenfassung Notaufnahmeregister.",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.code",
      "path" : "Composition.section.code",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.text",
      "path" : "Composition.section.text",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section.entry",
      "path" : "Composition.section.entry",
      "mustSupport" : true
    },
    {
      "id" : "Composition.section:sectionZuweisung",
      "path" : "Composition.section",
      "sliceName" : "sectionZuweisung",
      "short" : "Zuweisung Section",
      "definition" : "Informationen zur Zuweisung",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionZuweisung.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Zuweisung"
    },
    {
      "id" : "Composition.section:sectionZuweisung.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11293-8",
          "display" : "Type of Referral source"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionZuweisung.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionZuweisung.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Zuweisung"
    },
    {
      "id" : "Composition.section:sectionZuweisung.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionZuweisung.entry",
      "path" : "Composition.section.entry",
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung"]
      }]
    },
    {
      "id" : "Composition.section:sectionZuweisung.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionTransportmittel",
      "path" : "Composition.section",
      "sliceName" : "sectionTransportmittel",
      "short" : "Transportmittel Section",
      "definition" : "Informationen zum Transportmittel",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionTransportmittel.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Transportmittel"
    },
    {
      "id" : "Composition.section:sectionTransportmittel.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11459-5",
          "display" : "Transport mode EMS system"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionTransportmittel.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionTransportmittel.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Transportmittel"
    },
    {
      "id" : "Composition.section:sectionTransportmittel.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionTransportmittel.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Transportmittel",
      "definition" : "Transportmittel",
      "max" : "2"
    },
    {
      "id" : "Composition.section:sectionTransportmittel.entry:Transportmethode",
      "path" : "Composition.section.entry",
      "sliceName" : "Transportmethode",
      "short" : "Transportmethode",
      "definition" : "Transportmethode",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel"]
      }]
    },
    {
      "id" : "Composition.section:sectionTransportmittel.entry:MedizinischeBegleitung",
      "path" : "Composition.section.entry",
      "sliceName" : "MedizinischeBegleitung",
      "short" : "Medizinische Begleitung",
      "definition" : "Medizinische Begleitung",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-medizinische-begleitung"]
      }]
    },
    {
      "id" : "Composition.section:sectionTransportmittel.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung",
      "path" : "Composition.section",
      "sliceName" : "sectionErsteinschatzung",
      "short" : "Ersteinschätzung Section",
      "definition" : "Informationen zur Ersteinschätzung",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Ersteinschätzung"
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11283-9",
          "display" : "Acuity assessment [Function] at First encounter"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Ersteinschätzung"
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Ersteinschatzung",
      "definition" : "Ersteinschatzung"
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.entry:Ersteinschatzung",
      "path" : "Composition.section.entry",
      "sliceName" : "Ersteinschatzung",
      "short" : "Ersteinschätzung",
      "definition" : "Ersteinschätzung",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"]
      }]
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.entry:Manchester",
      "path" : "Composition.section.entry",
      "sliceName" : "Manchester",
      "short" : "Manchester Triage System",
      "definition" : "Manchester Triage System",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system"]
      }]
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.entry:ESITriage",
      "path" : "Composition.section.entry",
      "sliceName" : "ESITriage",
      "short" : "ESI Triage",
      "definition" : "ESI Triage",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-esitriage"]
      }]
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.entry:DirekterArztkontakt",
      "path" : "Composition.section.entry",
      "sliceName" : "DirekterArztkontakt",
      "short" : "Direkter Arztkontakt",
      "definition" : "Direkter Arztkontakt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-direkter-arztkontakt"]
      }]
    },
    {
      "id" : "Composition.section:sectionErsteinschatzung.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese",
      "path" : "Composition.section",
      "sliceName" : "sectionNotfallanamnese",
      "short" : "Notfallanamnese Section",
      "definition" : "Notfallanamnese",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Notfallanamnese"
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "10164-2",
          "display" : "History of Present illness Narrative"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Notfallanamnese"
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.text",
      "path" : "Composition.section.text",
      "short" : "Notfallanamnese des Patienten (Datenelement 40)",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Notfallanamnese",
      "definition" : "Notfallanamnese"
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry:Unfallursache",
      "path" : "Composition.section.entry",
      "sliceName" : "Unfallursache",
      "short" : "Unfallursache",
      "definition" : "Unfallursache",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache"]
      }]
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry:Unfallkinetik",
      "path" : "Composition.section.entry",
      "sliceName" : "Unfallkinetik",
      "short" : "Unfallkinetik",
      "definition" : "Unfallkinetik",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallkinetik"]
      }]
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry:Unfallart",
      "path" : "Composition.section.entry",
      "sliceName" : "Unfallart",
      "short" : "Unfallart",
      "definition" : "Unfallart",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register"]
      }]
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry:Fahrzeug",
      "path" : "Composition.section.entry",
      "sliceName" : "Fahrzeug",
      "short" : "Fahrzeug des Verunfallten",
      "definition" : "Fahrzeug des Verunfallten",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten"]
      }]
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.entry:Substanzeinfluss",
      "path" : "Composition.section.entry",
      "sliceName" : "Substanzeinfluss",
      "short" : "Substanzeinfluss",
      "definition" : "Substanzeinfluss",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss"]
      }]
    },
    {
      "id" : "Composition.section:sectionNotfallanamnese.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionBeschwerden",
      "path" : "Composition.section",
      "sliceName" : "sectionBeschwerden",
      "short" : "Beschwerden bei Vorstellung Section",
      "definition" : "Beschwerden bei Vorstellung",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionBeschwerden.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Beschwerden bei Vorstellung"
    },
    {
      "id" : "Composition.section:sectionBeschwerden.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "46239-0",
          "display" : "Chief complaint+Reason for visit Narrative"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionBeschwerden.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionBeschwerden.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Beschwerden bei Vorstellung"
    },
    {
      "id" : "Composition.section:sectionBeschwerden.text",
      "path" : "Composition.section.text",
      "short" : "Beschwerden bei Vorstellung als Freitext (Datenelement 36)",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionBeschwerden.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Beschwerden",
      "definition" : "Beschwerden"
    },
    {
      "id" : "Composition.section:sectionBeschwerden.entry:Cedis",
      "path" : "Composition.section.entry",
      "sliceName" : "Cedis",
      "short" : "Cedis",
      "definition" : "Cedis",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"]
      }]
    },
    {
      "id" : "Composition.section:sectionBeschwerden.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionAllergien",
      "path" : "Composition.section",
      "sliceName" : "sectionAllergien",
      "short" : "Allergien Section",
      "definition" : "Allergien und Unverträglichkeiten",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionAllergien.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Allergien"
    },
    {
      "id" : "Composition.section:sectionAllergien.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "48765-2",
          "display" : "Allergies and adverse reactions Document"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionAllergien.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAllergien.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Allergien"
    },
    {
      "id" : "Composition.section:sectionAllergien.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAllergien.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Allergien",
      "definition" : "Allergien"
    },
    {
      "id" : "Composition.section:sectionAllergien.entry:Allergie",
      "path" : "Composition.section.entry",
      "sliceName" : "Allergie",
      "short" : "Allergie",
      "definition" : "Allergie",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-allergie"]
      }]
    },
    {
      "id" : "Composition.section:sectionAllergien.entry:Antibiotikaallergie",
      "path" : "Composition.section.entry",
      "sliceName" : "Antibiotikaallergie",
      "short" : "Antibiotikaallergie",
      "definition" : "Antibiotikaallergie",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-antibiotikaallergie"]
      }]
    },
    {
      "id" : "Composition.section:sectionAllergien.entry:Kontrastmittelallergie",
      "path" : "Composition.section.entry",
      "sliceName" : "Kontrastmittelallergie",
      "short" : "Kontrastmittelallergie",
      "definition" : "Kontrastmittelallergie",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-kontrastmittelallergie"]
      }]
    },
    {
      "id" : "Composition.section:sectionAllergien.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen",
      "path" : "Composition.section",
      "sliceName" : "sectionKlinischeBasisinformationen",
      "short" : "Klinische Basisinformationen Section",
      "definition" : "Klinische Basisinformationen",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Klinische Basisinformationen"
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "55752-0",
          "display" : "Clinical information"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Klinische Basisinformationen"
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Klinische Basisinformationen",
      "definition" : "Klinische Basisinformationen"
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.entry:Schwangerschaft",
      "path" : "Composition.section.entry",
      "sliceName" : "Schwangerschaft",
      "short" : "Schwangerschaftsstatus",
      "definition" : "Schwangerschaftsstatus",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-schwangerschaftsstatus"]
      }]
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.entry:Tetanusschutz",
      "path" : "Composition.section.entry",
      "sliceName" : "Tetanusschutz",
      "short" : "Tetanusschutz",
      "definition" : "Tetanusschutz",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-tetanusschutz"]
      }]
    },
    {
      "id" : "Composition.section:sectionKlinischeBasisinformationen.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionVitalparameter",
      "path" : "Composition.section",
      "sliceName" : "sectionVitalparameter",
      "short" : "Vitalparameter/Scores Section",
      "definition" : "Vitalparameter und Scores",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Vitalparameter/Scores"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8716-3",
          "display" : "Vital signs"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVitalparameter.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Vitalparameter/Scores"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Vitalparameter",
      "definition" : "Vitalparameter"
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Atemfrequenz",
      "path" : "Composition.section.entry",
      "sliceName" : "Atemfrequenz",
      "short" : "Atemfrequenz",
      "definition" : "Atemfrequenz",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:PulsoximetrischeSauerstoffsaettigung",
      "path" : "Composition.section.entry",
      "sliceName" : "PulsoximetrischeSauerstoffsaettigung",
      "short" : "Pulsoximetrische Sauerstoffsättigung",
      "definition" : "Pulsoximetrische Sauerstoffsättigung",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Blutdruck",
      "path" : "Composition.section.entry",
      "sliceName" : "Blutdruck",
      "short" : "Blutdruck",
      "definition" : "Blutdruck",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Herzfrequenz",
      "path" : "Composition.section.entry",
      "sliceName" : "Herzfrequenz",
      "short" : "Herzfrequenz",
      "definition" : "Herzfrequenz",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Pulsfrequenz",
      "path" : "Composition.section.entry",
      "sliceName" : "Pulsfrequenz",
      "short" : "Pulsfrequenz",
      "definition" : "Pulsfrequenz",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsfrequenz"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Pupillenweite",
      "path" : "Composition.section.entry",
      "sliceName" : "Pupillenweite",
      "short" : "Pupillenweite",
      "definition" : "Pupillenweite",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Pupillenreaktion",
      "path" : "Composition.section.entry",
      "sliceName" : "Pupillenreaktion",
      "short" : "Pupillenreaktion",
      "definition" : "Pupillenreaktion",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Koerperkerntemperatur",
      "path" : "Composition.section.entry",
      "sliceName" : "Koerperkerntemperatur",
      "short" : "Körperkerntemperatur",
      "definition" : "Körperkerntemperatur",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:GlasgowComaScale",
      "path" : "Composition.section.entry",
      "sliceName" : "GlasgowComaScale",
      "short" : "Glasgow Coma Scale",
      "definition" : "Glasgow Coma Scale",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:ModifiedRankinScale",
      "path" : "Composition.section.entry",
      "sliceName" : "ModifiedRankinScale",
      "short" : "Modified Rankin Skala",
      "definition" : "Modified Rankin Skala",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-modified-rankin-scale"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.entry:Schmerz",
      "path" : "Composition.section.entry",
      "sliceName" : "Schmerz",
      "short" : "Schmerzmessung",
      "definition" : "Schmerzmessung",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz"]
      }]
    },
    {
      "id" : "Composition.section:sectionVitalparameter.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionDiagnostik",
      "path" : "Composition.section",
      "sliceName" : "sectionDiagnostik",
      "short" : "Diagnostik Section",
      "definition" : "Angeforderte oder durchgeführte Diagnostik",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionDiagnostik.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Diagnostik"
    },
    {
      "id" : "Composition.section:sectionDiagnostik.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "30954-2",
          "display" : "Relevant diagnostic tests/laboratory data Narrative"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionDiagnostik.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionDiagnostik.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Diagnostik"
    },
    {
      "id" : "Composition.section:sectionDiagnostik.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Diagnostik",
      "definition" : "Diagnostik"
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:MRT",
      "path" : "Composition.section.entry",
      "sliceName" : "MRT",
      "short" : "Magnetresonanztomographie",
      "definition" : "Magnetresonanztomographie",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-mrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:Roentgen",
      "path" : "Composition.section.entry",
      "sliceName" : "Roentgen",
      "short" : "Röntgen",
      "definition" : "Röntgen",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-roentgen"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:Mikrobiologieangefordert",
      "path" : "Composition.section.entry",
      "sliceName" : "Mikrobiologieangefordert",
      "short" : "Mikrobiologie angefordert",
      "definition" : "Mikrobiologie angefordert",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-mikrobiologie-angefordert"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:BGAangefordert",
      "path" : "Composition.section.entry",
      "sliceName" : "BGAangefordert",
      "short" : "BGA angefordert",
      "definition" : "BGA angefordert",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-bga-angefordert"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:EKGangefordert",
      "path" : "Composition.section.entry",
      "sliceName" : "EKGangefordert",
      "short" : "EKG angefordert",
      "definition" : "EKG angefordert",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ekg-angefordert"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:Sonographieangefordert",
      "path" : "Composition.section.entry",
      "sliceName" : "Sonographieangefordert",
      "short" : "Sonographie angefordert",
      "definition" : "Sonographie angefordert",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-sonographie-angefordert"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:Rontgenthoraxangefordert",
      "path" : "Composition.section.entry",
      "sliceName" : "Rontgenthoraxangefordert",
      "short" : "Röntgenthorax angefordert",
      "definition" : "Röntgenthorax angefordert",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-angefordert"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:RontgenThoraxdurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "RontgenThoraxdurchgefuhrt",
      "short" : "Röntgen-Thorax durchgeführt",
      "definition" : "Röntgen-Thorax durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:RontgenBeckendurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "RontgenBeckendurchgefuhrt",
      "short" : "Röntgen-Becken durchgeführt",
      "definition" : "Röntgen-Becken durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenbecken-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:RontgenWirbelsauledurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "RontgenWirbelsauledurchgefuhrt",
      "short" : "Röntgen-Wirbelsäule durchgeführt",
      "definition" : "Röntgen-Wirbelsäule durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:CTKopfdurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "CTKopfdurchgefuhrt",
      "short" : "CT Kopf durchgeführt",
      "definition" : "CT Kopf durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:CTHWSdurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "CTHWSdurchgefuhrt",
      "short" : "CT HWS durchgeführt",
      "definition" : "CT HWS durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-hws-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:CTThoraxdurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "CTThoraxdurchgefuhrt",
      "short" : "CT Thorax durchgeführt",
      "definition" : "CT Thorax durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-thorax-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:CTAbdomendurchgefuhrt",
      "path" : "Composition.section.entry",
      "sliceName" : "CTAbdomendurchgefuhrt",
      "short" : "CT Abdomen durchgeführt",
      "definition" : "CT Abdomen durchgeführt",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-abdomen-durchgefuhrt"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:Angiographie",
      "path" : "Composition.section.entry",
      "sliceName" : "Angiographie",
      "short" : "CT- bzw. MR- bzw. DS-Angiographie",
      "definition" : "CT- bzw. MR- bzw. DS-Angiographie",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:WildcardDiagnostik",
      "path" : "Composition.section.entry",
      "sliceName" : "WildcardDiagnostik",
      "short" : "Wildcard Diagnostik",
      "definition" : "Wildcard Diagnostik",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-diagnostik"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.entry:WildcardProzedur",
      "path" : "Composition.section.entry",
      "sliceName" : "WildcardProzedur",
      "short" : "Wildcard für durchgeführte diagnostische Prozeduren",
      "definition" : "Wildcard für durchgeführte diagnostische Prozeduren ohne eigenes Profil",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      }]
    },
    {
      "id" : "Composition.section:sectionDiagnostik.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionMassnahmen",
      "path" : "Composition.section",
      "sliceName" : "sectionMassnahmen",
      "short" : "Maßnahmen Section",
      "definition" : "Durchgeführte Maßnahmen",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionMassnahmen.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Prozeduren und Maßnahmen"
    },
    {
      "id" : "Composition.section:sectionMassnahmen.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "29554-3",
          "display" : "Procedure Narrative"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionMassnahmen.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionMassnahmen.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Prozeduren und Maßnahmen"
    },
    {
      "id" : "Composition.section:sectionMassnahmen.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionMassnahmen.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Massnahmen",
      "definition" : "Massnahmen"
    },
    {
      "id" : "Composition.section:sectionMassnahmen.entry:Isolation",
      "path" : "Composition.section.entry",
      "sliceName" : "Isolation",
      "short" : "Isolation",
      "definition" : "Isolation",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"]
      }]
    },
    {
      "id" : "Composition.section:sectionMassnahmen.entry:WildcardTherapie",
      "path" : "Composition.section.entry",
      "sliceName" : "WildcardTherapie",
      "short" : "Wildcard Therapie",
      "definition" : "Wildcard Therapie",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      }]
    },
    {
      "id" : "Composition.section:sectionMassnahmen.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie",
      "path" : "Composition.section",
      "sliceName" : "sectionPharmakotherapie",
      "short" : "Medikamentöse Therapie Section",
      "definition" : "Informationen zur medikamentösen Therapie",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Informationen zur medikamentösen Therapie"
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "87232-5",
          "display" : "Medication administration.brief"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Informationen zur medikamentösen Therapie"
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.entry",
      "path" : "Composition.section.entry",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      }]
    },
    {
      "id" : "Composition.section:sectionPharmakotherapie.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen",
      "path" : "Composition.section",
      "sliceName" : "sectionAbschlussdiagnosen",
      "short" : "Abschlussdiagnosen Section",
      "definition" : "Abschlussdiagnosen",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Abschlussdiagnosen"
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11300-1",
          "display" : "ED diagnosis"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Abschlussdiagnosen"
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.entry",
      "path" : "Composition.section.entry",
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"]
      }]
    },
    {
      "id" : "Composition.section:sectionAbschlussdiagnosen.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionProcedere",
      "path" : "Composition.section",
      "sliceName" : "sectionProcedere",
      "short" : "Weiteres Procedere Section",
      "definition" : "Weiteres Procedere / Therapieempfehlung / Weiterbehandler",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionProcedere.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Weiteres Procedere"
    },
    {
      "id" : "Composition.section:sectionProcedere.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "18776-5",
          "display" : "Plan of care note"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionProcedere.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionProcedere.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Weiteres Procedere"
    },
    {
      "id" : "Composition.section:sectionProcedere.text",
      "path" : "Composition.section.text",
      "short" : "Procedere (Datenelement 46)",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionProcedere.entry",
      "path" : "Composition.section.entry",
      "max" : "0"
    },
    {
      "id" : "Composition.section:sectionProcedere.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionZusatzmodule",
      "path" : "Composition.section",
      "sliceName" : "sectionZusatzmodule",
      "short" : "Zusatzmodule Section",
      "definition" : "Verweise auf weitere Dokumentation zur Episode",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Zusatzmodule"
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11516-2",
          "display" : "Physician Episode of care medical records"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Zusatzmodule"
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Weitere Dokumentation",
      "definition" : "Weitere Dokumentation"
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.entry:PraeklinischesProtokoll",
      "path" : "Composition.section.entry",
      "sliceName" : "PraeklinischesProtokoll",
      "short" : "Notfalleinsatzprotokoll des Rettungsdienstes",
      "definition" : "Verweis auf das Notfalleinsatzprotokoll des Rettungsdienstes",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-dokumentverweis-praeklinik"]
      }]
    },
    {
      "id" : "Composition.section:sectionZusatzmodule.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    },
    {
      "id" : "Composition.section:sectionAddendumDokument",
      "path" : "Composition.section",
      "sliceName" : "sectionAddendumDokument",
      "short" : "Addendum Dokumentationsinformationen Section",
      "definition" : "Addendum Dokumentationsinformationen",
      "min" : 0,
      "max" : "1"
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.title",
      "path" : "Composition.section.title",
      "min" : 1,
      "patternString" : "Addendum Dokumentationsinformationen"
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.code",
      "path" : "Composition.section.code",
      "min" : 1,
      "patternCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "55107-7",
          "display" : "Addendum Document"
        }]
      }
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.code.coding",
      "path" : "Composition.section.code.coding",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.code.text",
      "path" : "Composition.section.code.text",
      "patternString" : "Addendum Dokumentationsinformationen"
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.text",
      "path" : "Composition.section.text",
      "min" : 1
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry",
      "path" : "Composition.section.entry",
      "slicing" : {
        "discriminator" : [{
          "type" : "profile",
          "path" : "resolve()"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "short" : "Dokumentationsinformationen",
      "definition" : "Dokumentationsinformationen"
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry:ZeitpunktEntscheidungzurVerlegungEntlassung",
      "path" : "Composition.section.entry",
      "sliceName" : "ZeitpunktEntscheidungzurVerlegungEntlassung",
      "short" : "Zeitpunkt Entscheidung zur Verlegung / Entlassung",
      "definition" : "Zeitpunkt Entscheidung zur Verlegung / Entlassung",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung"]
      }]
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry:ZeitpunktPatientverlegungsentlassungsfahig",
      "path" : "Composition.section.entry",
      "sliceName" : "ZeitpunktPatientverlegungsentlassungsfahig",
      "short" : "Zeitpunkt Patient verlegungs- / entlassungsfähig",
      "definition" : "Zeitpunkt Patient verlegungs- / entlassungsfähig",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig"]
      }]
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry:ZeitpunktPatientverlegtentlassennach",
      "path" : "Composition.section.entry",
      "sliceName" : "ZeitpunktPatientverlegtentlassennach",
      "short" : "Zeitpunkt Patient verlegt / entlassen nach",
      "definition" : "Zeitpunkt Patient verlegt / entlassen nach",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach"]
      }]
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry:ZeitbiszumExport",
      "path" : "Composition.section.entry",
      "sliceName" : "ZeitbiszumExport",
      "short" : "Zeit bis zum Export",
      "definition" : "Zeit bis zum Export",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zeit-bis-zum-export"]
      }]
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.entry:EDIS",
      "path" : "Composition.section.entry",
      "sliceName" : "EDIS",
      "short" : "EDIS",
      "definition" : "EDIS",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-edis"]
      }]
    },
    {
      "id" : "Composition.section:sectionAddendumDokument.emptyReason",
      "path" : "Composition.section.emptyReason",
      "max" : "0",
      "mustSupport" : false
    }]
  }
}

```
