# aktin-sm-prae-vitalparameter - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-vitalparameter 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-vitalparameter",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-vitalparameter",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-vitalparameter",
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
  "description" : "Modul Vitalparameter (Welle 1): Herzfrequenz, Atemfrequenz, Sauerstoffsättigung, Körpertemperatur, Blutdruck,\r\nGlasgow Coma Scale und Schmerz als Observation im Abschnitt Vitalparameter und Scores",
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
    "url" : "http://hl7.org/fhir/StructureDefinition/Observation",
    "mode" : "target",
    "alias" : "Observation"
  }],
  "group" : [{
    "name" : "AbschnittVitalparameter",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Observation nach dem Profil aus translationstests/prio1-konstanten-welle1.md\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nWoher kommt was:\r\nWO (Anker ist die linkId)   Erstbefund:      Gruppe 5074, Zeitpunkt 5095\r\nAbschlussbefund: Gruppe 5206, Zeitpunkt 5222\r\nFelder je Gruppe            Herzfrequenz 5080 | 5212, Atemfrequenz 5081 | 5213, Sauerstoffsättigung 5082 | 5214,\r\nKörpertemperatur 5088 (nur Erstbefund), Blutdruck 5078 und 5111 | 5210 und 5234,\r\nGCS 5076 | 5208, Schmerz 5084 | 5215\r\nObservation.code            Konstanten des Profils (LOINC, SNOMED CT)\r\nObservation.category        zuerst die Kategorie des Profils, danach erstbefund oder abschlussbefund je nach Gruppe\r\nObservation.value[x]        Quantity der Antwort. GCS und Schmerz kommen als Zahl und werden zur Quantity.\r\nObservation.dataAbsentReason  Sonderwerte der Felder (-1 nicht gemessen, 99 oder 999 nicht beurteilbar oder nicht messbar,\r\n99.9 bei der Temperatur). Dann entfällt value[x]. Verglichen wird mit < und >=, nicht mit = und !=:\r\nDie R4-Engine wertet 'value != -1' für -1 als wahr, und 'value = -1' für -1.0 als falsch.\r\nObservation.effective[x]    Zeitpunkt der Gruppe (5095, 5222). Fehlt er, gilt QuestionnaireResponse.authored.\r\nsubject, encounter          Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat\r\nid, fullUrl, Abschnitt      je Observation eine UUID, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt",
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
      "name" : "patient",
      "type" : "Reference",
      "mode" : "target"
    },
    {
      "name" : "einsatz",
      "type" : "Reference",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "abschnitt",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5074') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5206')).item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5076') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5208') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5078') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5210') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5111') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5234') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5080') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5212') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5081') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5213') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5082') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5214') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5084') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5215') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5088')).answer.exists()"
      }],
      "target" : [{
        "context" : "dokument",
        "contextType" : "variable",
        "element" : "section",
        "variable" : "abschnitt"
      }],
      "rule" : [{
        "name" : "titel",
        "source" : [{
          "context" : "qr"
        }],
        "target" : [{
          "context" : "abschnitt",
          "contextType" : "variable",
          "element" : "title",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Vitalparameter und Scores"
          }]
        }]
      },
      {
        "name" : "code",
        "source" : [{
          "context" : "qr"
        }],
        "target" : [{
          "context" : "abschnitt",
          "contextType" : "variable",
          "element" : "code",
          "variable" : "code"
        },
        {
          "context" : "code",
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
            "valueString" : "8716-3"
          }]
        },
        {
          "context" : "c",
          "contextType" : "variable",
          "element" : "display",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Vital signs"
          }]
        },
        {
          "context" : "code",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Vitalparameter und Scores"
          }]
        }]
      },
      {
        "name" : "text",
        "source" : [{
          "context" : "qr"
        }],
        "target" : [{
          "context" : "abschnitt",
          "contextType" : "variable",
          "element" : "text",
          "variable" : "text"
        },
        {
          "context" : "text",
          "contextType" : "variable",
          "element" : "status",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "generated"
          }]
        },
        {
          "context" : "text",
          "contextType" : "variable",
          "element" : "div",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Vitalparameter und Scores: siehe die strukturierten Einträge dieses Abschnitts.</div>"
          }]
        }]
      },
      {
        "name" : "gruppe",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "gruppe",
          "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5074') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5206')"
        }],
        "rule" : [{
          "name" : "herzfrequenz",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5080') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5212')"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Herzfrequenz",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "atemfrequenz",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5081') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5213')"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Atemfrequenz",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "sauerstoffsaettigung",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5082') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5214')"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Sauerstoffsaettigung",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "temperatur",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5088'"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Temperatur",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "gcs",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5076') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5208')"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Gcs",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "schmerz",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5084') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5215')"
          }],
          "rule" : [{
            "name" : "observation",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort"
            }],
            "target" : [{
              "context" : "bundle",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "eintrag"
            },
            {
              "context" : "eintrag",
              "contextType" : "variable",
              "element" : "resource",
              "variable" : "obs",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Observation"
              }]
            },
            {
              "context" : "obs",
              "contextType" : "variable",
              "element" : "id",
              "variable" : "kennung",
              "transform" : "uuid"
            },
            {
              "context" : "eintrag",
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
              "context" : "abschnitt",
              "contextType" : "variable",
              "element" : "entry",
              "variable" : "verweis",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            },
            {
              "context" : "verweis",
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
              "name" : "inhalt",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Schmerz",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Kopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        },
        {
          "name" : "blutdruck",
          "source" : [{
            "context" : "gruppe",
            "condition" : "item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5078') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5210') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5111') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5234')).answer.exists()"
          }],
          "target" : [{
            "context" : "bundle",
            "contextType" : "variable",
            "element" : "entry",
            "variable" : "eintrag"
          },
          {
            "context" : "eintrag",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "obs",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Observation"
            }]
          },
          {
            "context" : "obs",
            "contextType" : "variable",
            "element" : "id",
            "variable" : "kennung",
            "transform" : "uuid"
          },
          {
            "context" : "eintrag",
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
            "context" : "abschnitt",
            "contextType" : "variable",
            "element" : "entry",
            "variable" : "verweis",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Reference"
            }]
          },
          {
            "context" : "verweis",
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
            "name" : "inhalt",
            "source" : [{
              "context" : "gruppe"
            }],
            "dependent" : [{
              "name" : "Blutdruck",
              "variable" : ["gruppe", "obs"]
            }]
          },
          {
            "name" : "kopf",
            "source" : [{
              "context" : "gruppe"
            }],
            "dependent" : [{
              "name" : "Kopf",
              "variable" : ["qr", "gruppe", "gruppe", "obs", "patient", "einsatz"]
            }]
          }],
          "documentation" : "Blutdruck: systolisch und diastolisch derselben Gruppe ergeben eine Observation mit zwei Komponenten"
        }]
      }],
      "documentation" : "Abschnitt Vitalparameter und Scores (LOINC 8716-3). Er entsteht nur, wenn eines der Felder dieses Moduls eine Antwort hat."
    }]
  },
  {
    "name" : "Kopf",
    "typeMode" : "none",
    "documentation" : "Angaben, die alle Observations dieses Moduls teilen",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "gruppe",
      "mode" : "source"
    },
    {
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    },
    {
      "name" : "patient",
      "type" : "Reference",
      "mode" : "target"
    },
    {
      "name" : "einsatz",
      "type" : "Reference",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "status",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "final"
        }]
      }]
    },
    {
      "name" : "patient",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "subject",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "patient"
        }]
      }]
    },
    {
      "name" : "einsatz",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "encounter",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "einsatz"
        }]
      }]
    },
    {
      "name" : "erstbefund",
      "source" : [{
        "context" : "gruppe",
        "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5074'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "erstbefund"
        }]
      }]
    },
    {
      "name" : "abschlussbefund",
      "source" : [{
        "context" : "gruppe",
        "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5206'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "abschlussbefund"
        }]
      }]
    },
    {
      "name" : "zeitFeld",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "zeitFeld",
        "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5095') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5222')"
      }],
      "rule" : [{
        "name" : "zeitAntwort",
        "source" : [{
          "context" : "zeitFeld",
          "element" : "answer",
          "variable" : "zeitAntwort"
        }],
        "rule" : [{
          "name" : "zeitpunkt",
          "source" : [{
            "context" : "zeitAntwort",
            "element" : "value",
            "variable" : "zeit"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "effective",
            "transform" : "copy",
            "parameter" : [{
              "valueId" : "zeit"
            }]
          }]
        }]
      }]
    },
    {
      "name" : "zeitErsatz",
      "source" : [{
        "context" : "gruppe",
        "condition" : "item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5095') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5222')).answer.empty()"
      }],
      "rule" : [{
        "name" : "ersatz",
        "source" : [{
          "context" : "qr",
          "element" : "authored",
          "variable" : "authored"
        }],
        "target" : [{
          "context" : "obs",
          "contextType" : "variable",
          "element" : "effective",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "authored"
          }]
        }]
      }],
      "documentation" : "Ersatzregel (entschieden am 14.12.2026): Fehlt der Zeitpunkt der Gruppe, gilt authored"
    }]
  },
  {
    "name" : "Herzfrequenz",
    "typeMode" : "none",
    "documentation" : "Herzfrequenz: -1 nicht gemessen, 999 nicht beurteilbar",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "8867-4"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "364075005"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Heart rate (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Herzfrequenz"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 999)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "q"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtBeurteilbar",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() >= 999"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Atemfrequenz",
    "typeMode" : "none",
    "documentation" : "Atemfrequenz: -1 nicht gemessen, 99 nicht beurteilbar",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "9279-1"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "86290005"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Respiratory rate (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Atemfrequenz"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 99)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "q"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtBeurteilbar",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() >= 99"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Sauerstoffsaettigung",
    "typeMode" : "none",
    "documentation" : "Sauerstoffsättigung: -1 nicht gemessen, 999 nicht messbar",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "2708-6"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "442476006"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Arterial oxygen saturation (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pulsoximetrische Sauerstoffsättigung"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 999)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "q"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtBeurteilbar",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() >= 999"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Temperatur",
    "typeMode" : "none",
    "documentation" : "Körpertemperatur: -1 nicht gemessen, 99.9 nicht messbar. Das Profil verlangt zwei LOINC-Codes.",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l1"
      },
      {
        "context" : "l1",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l1",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "8310-5"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l2"
      },
      {
        "context" : "l2",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l2",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "8329-5"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "276885007"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Core body temperature (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Körperkerntemperatur"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 99.9)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "q"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtMessbar",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() >= 99.9"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Gcs",
    "typeMode" : "none",
    "documentation" : "Glasgow Coma Scale: -1 nicht untersucht, 99 nicht beurteilbar. Die Teilwerte (5096 bis 5101) gehören nicht zur Welle 1.",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "survey"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "9269-2"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "248241002"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Glasgow coma score (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Glasgow Coma Scale (GCS)"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 99)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "menge",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Quantity"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zahl"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://unitsofmeasure.org"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "1"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "unit",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Punkte"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtBeurteilbar",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "value.toDecimal() >= 99"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Schmerz",
    "typeMode" : "none",
    "documentation" : "Schmerz (NRS): -1 nicht gemessen, 99 nicht beurteilbar. Das Profil verlangt beide Codings samt display.",
    "input" : [{
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Vital Signs"
        }]
      },
      {
        "context" : "kategorie",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Vital Signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "225908003"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pain score (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "72514-3"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pain severity - 0-10 verbal numeric rating [Score] - Reported"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Schmerz"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 99)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "menge",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Quantity"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zahl"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://unitsofmeasure.org"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "{score}"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "unit",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Punkte"
        }]
      }]
    },
    {
      "name" : "nichtGemessen",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "value.toDecimal() < 0"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "not-performed"
        }]
      }]
    },
    {
      "name" : "nichtBeurteilbar",
      "source" : [{
        "context" : "antwort",
        "type" : "integer",
        "element" : "value",
        "variable" : "zahl",
        "condition" : "value.toDecimal() >= 99"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "d"
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
        }]
      },
      {
        "context" : "d",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    }]
  },
  {
    "name" : "Blutdruck",
    "typeMode" : "none",
    "documentation" : "Blutdruck: -1 nicht gemessen, 999 nicht messbar. value[x] ist am Profil verboten, die Werte stehen in den Komponenten.\r\nEin Sonderwert an einer Komponente steht in component.dataAbsentReason.",
    "input" : [{
      "name" : "gruppe",
      "mode" : "source"
    },
    {
      "name" : "obs",
      "type" : "Observation",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "profil",
      "source" : [{
        "context" : "gruppe"
      }],
      "target" : [{
        "context" : "obs",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"
        }]
      }]
    },
    {
      "name" : "art",
      "source" : [{
        "context" : "gruppe"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "category",
        "variable" : "kategorie"
      },
      {
        "context" : "kategorie",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/observation-category"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "vital-signs"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "gruppe"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "l"
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://loinc.org"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "85354-9"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "s"
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "75367002"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Blutdruck"
        }]
      }]
    },
    {
      "name" : "systolisch",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "feld",
        "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5078') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5210')"
      }],
      "rule" : [{
        "name" : "antwort",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
        }],
        "rule" : [{
          "name" : "wert",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 999)"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8480-6"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271649006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Systolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "value",
            "transform" : "copy",
            "parameter" : [{
              "valueId" : "q"
            }]
          }]
        },
        {
          "name" : "nichtGemessen",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "value.toDecimal() < 0"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8480-6"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271649006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Systolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "dataAbsentReason",
            "variable" : "grund",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "grund",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "d"
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
            }]
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "not-performed"
            }]
          }]
        },
        {
          "name" : "nichtMessbar",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "value.toDecimal() >= 999"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8480-6"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271649006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Systolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "dataAbsentReason",
            "variable" : "grund",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "grund",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "d"
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
            }]
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "unknown"
            }]
          }]
        }]
      }]
    },
    {
      "name" : "diastolisch",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "feld",
        "condition" : "(linkId = '2.16.840.1.113883.2.6.60.9.2.5111') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5234')"
      }],
      "rule" : [{
        "name" : "antwort",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
        }],
        "rule" : [{
          "name" : "wert",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 999)"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8462-4"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271650006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Diastolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "value",
            "transform" : "copy",
            "parameter" : [{
              "valueId" : "q"
            }]
          }]
        },
        {
          "name" : "nichtGemessen",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "value.toDecimal() < 0"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8462-4"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271650006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Diastolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "dataAbsentReason",
            "variable" : "grund",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "grund",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "d"
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
            }]
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "not-performed"
            }]
          }]
        },
        {
          "name" : "nichtMessbar",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "value.toDecimal() >= 999"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "component",
            "variable" : "komponente"
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "code",
            "variable" : "cc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "l"
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://loinc.org"
            }]
          },
          {
            "context" : "l",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "8462-4"
            }]
          },
          {
            "context" : "cc",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "s"
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://snomed.info/sct"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "271650006"
            }]
          },
          {
            "context" : "s",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Diastolic blood pressure (observable entity)"
            }]
          },
          {
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "dataAbsentReason",
            "variable" : "grund",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "grund",
            "contextType" : "variable",
            "element" : "coding",
            "variable" : "d"
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "system",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "http://terminology.hl7.org/CodeSystem/data-absent-reason"
            }]
          },
          {
            "context" : "d",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "unknown"
            }]
          }]
        }]
      }]
    }]
  }]
}

```
