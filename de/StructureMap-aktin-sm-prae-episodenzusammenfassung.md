# aktin-sm-prae-episodenzusammenfassung - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-episodenzusammenfassung 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-episodenzusammenfassung",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-episodenzusammenfassung",
  "status" : "draft",
  "date" : "2026-12-14T22:50:31+00:00",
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
  "description" : "Hauptskript zum Notfalleinsatzprotokoll: präklinische Episodenzusammenfassung als FHIR-Dokument, bindet die Module ein",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "structure" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse",
    "mode" : "source",
    "alias" : "QuestionnaireResponse"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Bundle",
    "mode" : "target",
    "alias" : "Bundle"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Composition",
    "mode" : "target",
    "alias" : "Composition"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Patient",
    "mode" : "target",
    "alias" : "Patient"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Encounter",
    "mode" : "target",
    "alias" : "Encounter"
  }],
  "import" : ["http://aktin.org/fhir/StructureMap/aktin-sm-prae-vitalparameter",
  "http://aktin.org/fhir/StructureMap/aktin-sm-prae-befunde",
  "http://aktin.org/fhir/StructureMap/aktin-sm-prae-verdachtsdiagnosen",
  "http://aktin.org/fhir/StructureMap/aktin-sm-prae-medikation"],
  "group" : [{
    "name" : "Episodenzusammenfassung",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   ein Dokument-Bundle nach aktin-pr-prae-bundle-episodenzusammenfassung\r\nDas Hauptskript ist der einzige Einstieg der Transformation. Es\r\n1. legt das Bundle an (Typ document, Kennung, Zeitstempel),\r\n2. legt die Composition als erste Ressource an (aktin-pr-prae-episodenzusammenfassung),\r\n3. erzeugt die Bezugsressourcen aus den Angaben des Protokolls:\r\nPerson (Patientendaten, 5051), Einsatz (Einsatznummer, 5007, und Zeiten des Einsatzablaufs, 5037),\r\nStandort des Rettungsmittels (Projekt-ID, 5004) und Notfallepisode (Einsatznummer, 5007),\r\n4. ruft je Abschnitt der Composition ein Modul auf.\r\nJe Abschnitt gibt es ein Modul. Es bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt an, schreibt seine Ressourcen in das Bundle und trägt sie in den Abschnitt ein.\r\nEin Abschnitt entsteht nur, wenn die QuestionnaireResponse Angaben dafür enthält. Die Bedingung steht im Modul.\r\nAlle Ressourcen bekommen eine UUID als id, die fullUrl lautet urn:uuid:<id>.\r\nVerweise innerhalb des Dokuments nutzen dieselbe Form.\r\nDie Reihenfolge der Aufrufe ist die Reihenfolge der Abschnitte im Dokument.",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "bundle",
      "type" : "Bundle",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "meta",
        "variable" : "meta"
      },
      {
        "context" : "meta",
        "contextType" : "variable",
        "element" : "profile",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bundle-episodenzusammenfassung"
        }]
      }]
    },
    {
      "name" : "typ",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "type",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "document"
        }]
      }]
    },
    {
      "name" : "zeitstempel",
      "source" : [{
        "context" : "qr",
        "element" : "authored",
        "variable" : "zeit"
      }],
      "target" : [{
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "timestamp",
        "variable" : "zeitstempel",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "instant"
        }]
      },
      {
        "context" : "zeitstempel",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "cast",
        "parameter" : [{
          "valueId" : "zeit"
        },
        {
          "valueString" : "string"
        }]
      }],
      "documentation" : "Bundle.timestamp ist ein instant, authored ein dateTime. Der Wert wird als Zeichenkette übernommen."
    },
    {
      "name" : "dokument",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "id",
        "variable" : "bundleKennung",
        "transform" : "uuid"
      },
      {
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "identifier",
        "variable" : "kennung"
      },
      {
        "context" : "kennung",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "urn:ietf:rfc:3986"
        }]
      },
      {
        "context" : "kennung",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "bundleKennung"
        }]
      },
      {
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "entry",
        "variable" : "eintragDokument"
      },
      {
        "context" : "eintragDokument",
        "contextType" : "variable",
        "element" : "resource",
        "variable" : "dokument",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Composition"
        }]
      },
      {
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "id",
        "variable" : "dokumentKennung",
        "transform" : "uuid"
      },
      {
        "context" : "eintragDokument",
        "contextType" : "variable",
        "element" : "fullUrl",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "dokumentKennung"
        }]
      },
      {
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "entry",
        "variable" : "eintragPerson"
      },
      {
        "context" : "eintragPerson",
        "contextType" : "variable",
        "element" : "resource",
        "variable" : "person",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Patient"
        }]
      },
      {
        "context" : "person",
        "contextType" : "variable",
        "element" : "id",
        "variable" : "personKennung",
        "transform" : "uuid"
      },
      {
        "context" : "eintragPerson",
        "contextType" : "variable",
        "element" : "fullUrl",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "personKennung"
        }]
      },
      {
        "context" : "bundle",
        "contextType" : "variable",
        "element" : "entry",
        "variable" : "eintragEinsatz"
      },
      {
        "context" : "eintragEinsatz",
        "contextType" : "variable",
        "element" : "resource",
        "variable" : "einsatz",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Encounter"
        }]
      },
      {
        "context" : "einsatz",
        "contextType" : "variable",
        "element" : "id",
        "variable" : "einsatzKennung",
        "transform" : "uuid"
      },
      {
        "context" : "eintragEinsatz",
        "contextType" : "variable",
        "element" : "fullUrl",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "einsatzKennung"
        }]
      },
      {
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "subject",
        "variable" : "patientVerweis"
      },
      {
        "context" : "patientVerweis",
        "contextType" : "variable",
        "element" : "reference",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "personKennung"
        }]
      },
      {
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "encounter",
        "variable" : "einsatzVerweis"
      },
      {
        "context" : "einsatzVerweis",
        "contextType" : "variable",
        "element" : "reference",
        "transform" : "append",
        "parameter" : [{
          "valueString" : "urn:uuid:"
        },
        {
          "valueId" : "einsatzKennung"
        }]
      }],
      "rule" : [{
        "name" : "dokumentKennung",
        "source" : [{
          "context" : "qr"
        }],
        "target" : [{
          "context" : "dokument",
          "contextType" : "variable",
          "element" : "identifier",
          "variable" : "dokumentKennzeichen"
        },
        {
          "context" : "dokumentKennzeichen",
          "contextType" : "variable",
          "element" : "system",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "urn:ietf:rfc:3986"
          }]
        },
        {
          "context" : "dokumentKennzeichen",
          "contextType" : "variable",
          "element" : "value",
          "transform" : "append",
          "parameter" : [{
            "valueString" : "urn:uuid:"
          },
          {
            "valueId" : "bundleKennung"
          }]
        }],
        "documentation" : "Die Composition trägt dieselbe Kennung wie das Bundle."
      },
      {
        "name" : "dokumentkopf",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "Dokumentkopf",
          "variable" : ["qr", "dokument"]
        }]
      },
      {
        "name" : "person",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "Person",
          "variable" : ["qr", "person"]
        }]
      },
      {
        "name" : "einsatz",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "Einsatz",
          "variable" : ["qr", "bundle", "dokument", "einsatz", "patientVerweis"]
        }]
      },
      {
        "name" : "vitalparameter",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "AbschnittVitalparameter",
          "variable" : ["qr", "bundle", "dokument", "patientVerweis", "einsatzVerweis"]
        }]
      },
      {
        "name" : "befunde",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "AbschnittBefunde",
          "variable" : ["qr", "bundle", "dokument", "patientVerweis", "einsatzVerweis"]
        }]
      },
      {
        "name" : "verdachtsdiagnosen",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "AbschnittVerdachtsdiagnosen",
          "variable" : ["qr", "bundle", "dokument", "patientVerweis", "einsatzVerweis"]
        }]
      },
      {
        "name" : "medikation",
        "source" : [{
          "context" : "qr"
        }],
        "dependent" : [{
          "name" : "AbschnittMedikation",
          "variable" : ["qr", "bundle", "dokument", "patientVerweis", "einsatzVerweis"]
        }]
      }],
      "documentation" : "Kennung des Bundles, Composition, Person und Einsatz entstehen in einer Regel. So stehen die Composition an erster Stelle\r\nund die Verweise auf Person und Einsatz allen folgenden Regeln und Modulen zur Verfügung."
    }]
  },
  {
    "name" : "Dokumentkopf",
    "typeMode" : "none",
    "documentation" : "Feste Angaben der Composition. Der Status folgt dem Status der QuestionnaireResponse.",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "dokument",
      "type" : "Composition",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "meta",
        "variable" : "meta"
      },
      {
        "context" : "meta",
        "contextType" : "variable",
        "element" : "profile",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-episodenzusammenfassung"
        }]
      }]
    },
    {
      "name" : "abgeschlossen",
      "source" : [{
        "context" : "qr",
        "condition" : "status = 'completed'"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "final"
        }]
      }]
    },
    {
      "name" : "vorlaeufig",
      "source" : [{
        "context" : "qr",
        "condition" : "status != 'completed'"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "preliminary"
        }]
      }]
    },
    {
      "name" : "typ",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "type",
        "variable" : "typ"
      },
      {
        "context" : "typ",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "67796-3"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "EMS patient care report - version 3 Document NEMSIS"
        }]
      }]
    },
    {
      "name" : "datum",
      "source" : [{
        "context" : "qr",
        "element" : "authored",
        "variable" : "zeit"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "date",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zeit"
        }]
      }]
    },
    {
      "name" : "titel",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "title",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Präklinische Episodenzusammenfassung"
        }]
      }]
    }]
  },
  {
    "name" : "Person",
    "typeMode" : "none",
    "documentation" : "Person aus den Patientendaten (5051): Geschlecht (5054), Geburtsdatum (5058), Postleitzahl (5061)\r\nund Krankenversichertennummer der GKV (5065). Name, übrige Anschrift und Kostenträger folgen.",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "person",
      "type" : "Patient",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "person",
        "contextType" : "variable",
        "element" : "meta",
        "variable" : "meta"
      },
      {
        "context" : "meta",
        "contextType" : "variable",
        "element" : "profile",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"
        }]
      }]
    },
    {
      "name" : "patientendaten",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "kapitel",
        "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5051'"
      }],
      "rule" : [{
        "name" : "geschlechtFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5054'"
        }],
        "rule" : [{
          "name" : "geschlechtAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "geschlecht",
            "source" : [{
              "context" : "antwort",
              "type" : "Coding",
              "element" : "value",
              "variable" : "code"
            }],
            "target" : [{
              "context" : "person",
              "contextType" : "variable",
              "element" : "gender",
              "transform" : "translate",
              "parameter" : [{
                "valueId" : "code"
              },
              {
                "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-geschlecht"
              },
              {
                "valueString" : "code"
              }]
            }]
          }]
        }]
      },
      {
        "name" : "geburtsdatumFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5058'"
        }],
        "rule" : [{
          "name" : "geburtsdatumAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "geburtsdatum",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "datum"
            }],
            "target" : [{
              "context" : "person",
              "contextType" : "variable",
              "element" : "birthDate",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "datum"
              }]
            }]
          }]
        }]
      },
      {
        "name" : "postleitzahlFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5061'"
        }],
        "rule" : [{
          "name" : "postleitzahlAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "postleitzahl",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "plz"
            }],
            "target" : [{
              "context" : "person",
              "contextType" : "variable",
              "element" : "address",
              "variable" : "anschrift"
            },
            {
              "context" : "anschrift",
              "contextType" : "variable",
              "element" : "postalCode",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "plz"
              }]
            }]
          }]
        }]
      },
      {
        "name" : "versichertennummerFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5065'"
        }],
        "rule" : [{
          "name" : "versichertennummerOhneGkvForm",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.matches('^[A-Z][0-9]{9}$').not()",
            "logMessage" : "'Versichertennummer (5065): keine Krankenversichertennummer der GKV, nicht als Kennung der Person übernommen'"
          }],
          "documentation" : "Hat die Antwort nicht die Form einer Krankenversichertennummer der GKV, entsteht keine Kennung.\r\nDie Laufzeitumgebung gibt dazu eine Meldung aus. Die Meldung nennt die Nummer nicht."
        },
        {
          "name" : "versichertennummerAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.matches('^[A-Z][0-9]{9}$')"
          }],
          "rule" : [{
            "name" : "versichertennummer",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "nummer"
            }],
            "target" : [{
              "context" : "person",
              "contextType" : "variable",
              "element" : "identifier",
              "variable" : "k"
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "type",
              "variable" : "typ"
            },
            {
              "context" : "typ",
              "contextType" : "variable",
              "element" : "coding",
              "variable" : "c"
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://fhir.de/CodeSystem/identifier-type-de-basis"
              }]
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "KVZ10"
              }]
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://fhir.de/sid/gkv/kvid-10"
              }]
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "nummer"
              }]
            }]
          }]
        }],
        "documentation" : "Versichertennummer (5065): Nur eine Krankenversichertennummer der GKV (ein Großbuchstabe, neun Ziffern) wird zur Kennung der Person.\r\nAndere Nummern gehören zum Kostenträger (Coverage, Priorität 2)."
      }]
    }]
  },
  {
    "name" : "Einsatz",
    "typeMode" : "none",
    "documentation" : "Einsatz aus den Strukturdaten (5001). Aus der Projekt-ID (5004) entsteht der Standort des Rettungsmittels,\r\ner ist Autor des Dokuments. Aus der Einsatznummer (5007) entsteht die Notfallepisode,\r\nüber die die Notaufnahme den Einsatz ihrem Aufenthalt zuordnet.",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "bundle",
      "type" : "Bundle",
      "mode" : "target"
    },
    {
      "name" : "dokument",
      "type" : "Composition",
      "mode" : "target"
    },
    {
      "name" : "einsatz",
      "type" : "Encounter",
      "mode" : "target"
    },
    {
      "name" : "patient",
      "type" : "Reference",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "einsatz",
        "contextType" : "variable",
        "element" : "meta",
        "variable" : "meta"
      },
      {
        "context" : "meta",
        "contextType" : "variable",
        "element" : "profile",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"
        }]
      }]
    },
    {
      "name" : "status",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "einsatz",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "finished"
        }]
      }]
    },
    {
      "name" : "klasse",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "einsatz",
        "contextType" : "variable",
        "element" : "class",
        "variable" : "klasse"
      },
      {
        "context" : "klasse",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/v3-ActCode"
        }]
      },
      {
        "context" : "klasse",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "FLD"
        }]
      },
      {
        "context" : "klasse",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "field"
        }]
      }]
    },
    {
      "name" : "patient",
      "source" : [{
        "context" : "qr"
      }],
      "target" : [{
        "context" : "einsatz",
        "contextType" : "variable",
        "element" : "subject",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "patient"
        }]
      }]
    },
    {
      "name" : "zeiten",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "zeiten",
        "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5037'"
      }],
      "rule" : [{
        "name" : "alarmierungFeld",
        "source" : [{
          "context" : "zeiten",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5043'"
        }],
        "rule" : [{
          "name" : "alarmierungAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "alarmierung",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "beginn"
            }],
            "target" : [{
              "context" : "einsatz",
              "contextType" : "variable",
              "element" : "period",
              "variable" : "zeitraum"
            },
            {
              "context" : "zeitraum",
              "contextType" : "variable",
              "element" : "start",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "beginn"
              }]
            }]
          }]
        }]
      },
      {
        "name" : "uebergabeFeld",
        "source" : [{
          "context" : "zeiten",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5049'"
        }],
        "rule" : [{
          "name" : "uebergabeAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "uebergabe",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "ende"
            }],
            "target" : [{
              "context" : "einsatz",
              "contextType" : "variable",
              "element" : "period",
              "variable" : "zeitraum"
            },
            {
              "context" : "zeitraum",
              "contextType" : "variable",
              "element" : "end",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "ende"
              }]
            }]
          }]
        }]
      }],
      "documentation" : "Zeitraum des Einsatzes aus den Zeiten des Einsatzablaufs (5037): Alarmierung (5043) bis Patientenübergabe (5049)"
    },
    {
      "name" : "strukturdaten",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "kapitel",
        "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5001'"
      }],
      "rule" : [{
        "name" : "projektIdFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5004'"
        }],
        "rule" : [{
          "name" : "standort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "target" : [{
            "context" : "bundle",
            "contextType" : "variable",
            "element" : "entry",
            "variable" : "eintragImBundle"
          },
          {
            "context" : "eintragImBundle",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "standort",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Organization"
            }]
          },
          {
            "context" : "standort",
            "contextType" : "variable",
            "element" : "id",
            "variable" : "kennung",
            "transform" : "uuid"
          },
          {
            "context" : "eintragImBundle",
            "contextType" : "variable",
            "element" : "fullUrl",
            "transform" : "append",
            "parameter" : [{
              "valueString" : "urn:uuid:"
            },
            {
              "valueId" : "kennung"
            }]
          },
          {
            "context" : "einsatz",
            "contextType" : "variable",
            "element" : "serviceProvider",
            "variable" : "traeger"
          },
          {
            "context" : "traeger",
            "contextType" : "variable",
            "element" : "reference",
            "transform" : "append",
            "parameter" : [{
              "valueString" : "urn:uuid:"
            },
            {
              "valueId" : "kennung"
            }]
          },
          {
            "context" : "dokument",
            "contextType" : "variable",
            "element" : "author",
            "variable" : "autor"
          },
          {
            "context" : "autor",
            "contextType" : "variable",
            "element" : "reference",
            "transform" : "append",
            "parameter" : [{
              "valueString" : "urn:uuid:"
            },
            {
              "valueId" : "kennung"
            }]
          }],
          "rule" : [{
            "name" : "profil",
            "source" : [{
              "context" : "antwort"
            }],
            "target" : [{
              "context" : "standort",
              "contextType" : "variable",
              "element" : "meta",
              "variable" : "meta"
            },
            {
              "context" : "meta",
              "contextType" : "variable",
              "element" : "profile",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-standort"
              }]
            }]
          },
          {
            "name" : "projektId",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "projektId"
            }],
            "target" : [{
              "context" : "standort",
              "contextType" : "variable",
              "element" : "identifier",
              "variable" : "k"
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "type",
              "variable" : "typ"
            },
            {
              "context" : "typ",
              "contextType" : "variable",
              "element" : "coding",
              "variable" : "c"
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type"
              }]
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "PROJEKT"
              }]
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "display",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "Projekt-ID"
              }]
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "projektId"
              }]
            }]
          }]
        }],
        "documentation" : "Projekt-ID (5004): Standort des dokumentierenden Rettungsmittels"
      },
      {
        "name" : "einsatznummerFeld",
        "source" : [{
          "context" : "kapitel",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5007'"
        }],
        "rule" : [{
          "name" : "einsatznummerAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "einsatznummer",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "nummer"
            }],
            "target" : [{
              "context" : "einsatz",
              "contextType" : "variable",
              "element" : "identifier",
              "variable" : "k"
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "nummer"
              }]
            }]
          }]
        },
        {
          "name" : "notfallepisode",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "target" : [{
            "context" : "bundle",
            "contextType" : "variable",
            "element" : "entry",
            "variable" : "eintragImBundle"
          },
          {
            "context" : "eintragImBundle",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "episode",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "EpisodeOfCare"
            }]
          },
          {
            "context" : "episode",
            "contextType" : "variable",
            "element" : "id",
            "variable" : "kennung",
            "transform" : "uuid"
          },
          {
            "context" : "eintragImBundle",
            "contextType" : "variable",
            "element" : "fullUrl",
            "transform" : "append",
            "parameter" : [{
              "valueString" : "urn:uuid:"
            },
            {
              "valueId" : "kennung"
            }]
          },
          {
            "context" : "einsatz",
            "contextType" : "variable",
            "element" : "episodeOfCare",
            "variable" : "episodeVerweis"
          },
          {
            "context" : "episodeVerweis",
            "contextType" : "variable",
            "element" : "reference",
            "transform" : "append",
            "parameter" : [{
              "valueString" : "urn:uuid:"
            },
            {
              "valueId" : "kennung"
            }]
          }],
          "rule" : [{
            "name" : "profil",
            "source" : [{
              "context" : "antwort"
            }],
            "target" : [{
              "context" : "episode",
              "contextType" : "variable",
              "element" : "meta",
              "variable" : "meta"
            },
            {
              "context" : "meta",
              "contextType" : "variable",
              "element" : "profile",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"
              }]
            }]
          },
          {
            "name" : "einsatznummer",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "nummer"
            }],
            "target" : [{
              "context" : "episode",
              "contextType" : "variable",
              "element" : "identifier",
              "variable" : "k"
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "type",
              "variable" : "typ"
            },
            {
              "context" : "typ",
              "contextType" : "variable",
              "element" : "coding",
              "variable" : "c"
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type"
              }]
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "EINSATZ"
              }]
            },
            {
              "context" : "c",
              "contextType" : "variable",
              "element" : "display",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "Einsatznummer"
              }]
            },
            {
              "context" : "k",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "nummer"
              }]
            }]
          },
          {
            "name" : "status",
            "source" : [{
              "context" : "antwort"
            }],
            "target" : [{
              "context" : "episode",
              "contextType" : "variable",
              "element" : "status",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "active"
              }]
            }]
          },
          {
            "name" : "patient",
            "source" : [{
              "context" : "antwort"
            }],
            "target" : [{
              "context" : "episode",
              "contextType" : "variable",
              "element" : "patient",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "patient"
              }]
            }]
          },
          {
            "name" : "zeiten",
            "source" : [{
              "context" : "qr",
              "element" : "item",
              "variable" : "zeiten",
              "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5037'"
            }],
            "rule" : [{
              "name" : "beginnFeld",
              "source" : [{
                "context" : "zeiten",
                "element" : "item",
                "variable" : "zeitFeld",
                "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5043'"
              }],
              "rule" : [{
                "name" : "beginnAntwort",
                "source" : [{
                  "context" : "zeitFeld",
                  "element" : "answer",
                  "variable" : "zeitAntwort"
                }],
                "rule" : [{
                  "name" : "beginn",
                  "source" : [{
                    "context" : "zeitAntwort",
                    "element" : "value",
                    "variable" : "beginn"
                  }],
                  "target" : [{
                    "context" : "episode",
                    "contextType" : "variable",
                    "element" : "period",
                    "variable" : "zeitraum"
                  },
                  {
                    "context" : "zeitraum",
                    "contextType" : "variable",
                    "element" : "start",
                    "transform" : "copy",
                    "parameter" : [{
                      "valueId" : "beginn"
                    }]
                  }]
                }]
              }]
            }],
            "documentation" : "Beginn der Notfallepisode ist die Alarmierung (5043)"
          }]
        }],
        "documentation" : "Einsatznummer (5007): Kennung des Einsatzes und der Notfallepisode"
      }]
    }]
  }]
}

```
