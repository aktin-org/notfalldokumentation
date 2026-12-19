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
  "description" : "Modul Vitalparameter: Messwerte, Scores und Alter des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Vitalparameter und Scores",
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
  "import" : ["http://aktin.org/fhir/StructureMap/aktin-sm-prae-bausteine"],
  "group" : [{
    "name" : "AbschnittVitalparameter",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Observation nach dem Profil aus translationstests/prio1-konstanten-welle1.md\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nWoher kommt was:\r\nWO (Anker ist die linkId)   Erstbefund:      Gruppe 5074, Zeitpunkt 5095\r\nAbschlussbefund: Gruppe 5206, Zeitpunkt 5222\r\nFelder je Gruppe            Herzfrequenz 5080 | 5212, Atemfrequenz 5081 | 5213, Sauerstoffsättigung 5082 | 5214,\r\nKörpertemperatur 5088 (nur Erstbefund), Blutdruck 5078 und 5111 | 5210 und 5234,\r\nGCS 5076 | 5208 mit den Komponenten 5096 bis 5101 (nur Erstbefund), Schmerz 5084 | 5215\r\nObservation.code            Konstanten des Profils (LOINC, SNOMED CT)\r\nObservation.category        zuerst die Kategorie des Profils, danach erstbefund oder abschlussbefund je nach Gruppe\r\nObservation.value[x]        Quantity der Antwort. GCS und Schmerz kommen als Zahl und werden zur Quantity.\r\nObservation.dataAbsentReason  Sonderwerte der Felder (-1 nicht gemessen, 99 oder 999 nicht beurteilbar oder nicht messbar,\r\n99.9 bei der Temperatur). Dann entfällt value[x]. Verglichen wird mit < und >=, nicht mit = und !=:\r\nDie R4-Engine wertet 'value != -1' für -1 als wahr, und 'value = -1' für -1.0 als falsch.\r\nObservation.effective[x]    Zeitpunkt der Gruppe (5095, 5222). Fehlt er, gilt QuestionnaireResponse.authored.\r\nsubject, encounter          Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat\r\nid, fullUrl, Abschnitt      je Observation eine UUID, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt",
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
        "condition" : "item.where((linkId = 'ErsteMesswerteUndBefunde') or (linkId = 'AbschlussBefundeBT')).item.where((linkId = 'GlasgowComaScale1') or (linkId = 'GlasgowComaScale2') or (linkId = 'SystolischerBlutdruck1') or (linkId = 'SystolischerBlutdruck2') or (linkId = 'DiastolischerBlutdruck1') or (linkId = 'DiastolischerBlutdruck2') or (linkId = 'Herzfrequenz1') or (linkId = 'Herzfrequenz2') or (linkId = 'Atemfrequenz1') or (linkId = 'Atemfrequenz2') or (linkId = 'Sauerstoffsaettigung1') or (linkId = 'Sauerstoffsaettigung2') or (linkId = 'Schmerzempfinden1') or (linkId = 'Schmerzempfinden2') or (linkId = 'Temperatur') or (linkId = 'Rekapillarisierungszeit') or (linkId = 'Schmerzerleben') or (linkId = 'Blutzuckerwert1') or (linkId = 'BlutzuckerEinheit') or (linkId = 'EtCO2Wert1') or (linkId = 'SauerstoffsaettigungRaumluft1') or (linkId = 'SauerstoffsaettigungRaumluft2') or (linkId = 'qSOFA') or (linkId = 'NEWS2Score')).answer.exists() or item.where(linkId = 'Patientendaten').item.where(linkId = 'Alter').answer.exists() or item.where(linkId = 'AbschlussBefundeBTAV').item.where(linkId = 'Blutzuckerwert2').answer.exists()"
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
          "condition" : "(linkId = 'ErsteMesswerteUndBefunde') or (linkId = 'AbschlussBefundeBT')"
        }],
        "rule" : [{
          "name" : "herzfrequenz",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = 'Herzfrequenz1') or (linkId = 'Herzfrequenz2')"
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
            "condition" : "(linkId = 'Atemfrequenz1') or (linkId = 'Atemfrequenz2')"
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
            "condition" : "(linkId = 'Sauerstoffsaettigung1') or (linkId = 'Sauerstoffsaettigung2')"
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
            "condition" : "linkId = 'Temperatur'"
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
            "condition" : "(linkId = 'GlasgowComaScale1') or (linkId = 'GlasgowComaScale2')"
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
              "name" : "komponenten",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "GcsKomponenten",
                "variable" : ["gruppe", "obs"]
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
            "condition" : "(linkId = 'Schmerzempfinden1') or (linkId = 'Schmerzempfinden2')"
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
          "name" : "etco2",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'EtCO2Wert1'"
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
                "name" : "Etco2",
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
          }],
          "documentation" : "Welle 1, zweite Hälfte: Messwerte und Scores"
        },
        {
          "name" : "rekapillarisierungszeit",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Rekapillarisierungszeit'"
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
                "name" : "Rekapillarisierungszeit",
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
          "name" : "spo2Raumluft",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "(linkId = 'SauerstoffsaettigungRaumluft1') or (linkId = 'SauerstoffsaettigungRaumluft2')"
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
                "name" : "Spo2Raumluft",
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
          "name" : "schmerzTolerabel",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Schmerzerleben'"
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
                "name" : "SchmerzTolerabel",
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
          "name" : "qsofa",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'qSOFA'"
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
                "name" : "Qsofa",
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
          "name" : "news2",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'NEWS2Score'"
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
                "name" : "News2",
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
          "name" : "blutzucker",
          "source" : [{
            "context" : "gruppe",
            "condition" : "item.where(linkId = 'Blutzuckerwert1').answer.exists()"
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
              "name" : "Blutzucker",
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
          "documentation" : "Blutzucker (erster Wert): Wert aus 5086, Einheit aus 5087"
        },
        {
          "name" : "blutdruck",
          "source" : [{
            "context" : "gruppe",
            "condition" : "item.where((linkId = 'SystolischerBlutdruck1') or (linkId = 'SystolischerBlutdruck2') or (linkId = 'DiastolischerBlutdruck1') or (linkId = 'DiastolischerBlutdruck2')).answer.exists()"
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
      },
      {
        "name" : "patientendaten",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "kapitel",
          "condition" : "linkId = 'Patientendaten'"
        }],
        "rule" : [{
          "name" : "alter",
          "source" : [{
            "context" : "kapitel",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Alter'"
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
                "name" : "Alter",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "KopfAlter",
                "variable" : ["qr", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "sicherheit",
              "source" : [{
                "context" : "kapitel",
                "element" : "item",
                "variable" : "sicherheit",
                "condition" : "linkId = 'ValiditaetAlter'"
              }],
              "rule" : [{
                "name" : "sicherheitAntwort",
                "source" : [{
                  "context" : "sicherheit",
                  "element" : "answer",
                  "variable" : "sicherheitAntwort"
                }],
                "rule" : [{
                  "name" : "erweiterung",
                  "source" : [{
                    "context" : "sicherheitAntwort",
                    "type" : "Coding",
                    "element" : "value",
                    "variable" : "wertcode",
                    "condition" : "(code = '01') or (code = '02')"
                  }],
                  "target" : [{
                    "context" : "obs",
                    "contextType" : "variable",
                    "element" : "extension",
                    "variable" : "ext"
                  },
                  {
                    "context" : "ext",
                    "contextType" : "variable",
                    "element" : "url",
                    "transform" : "copy",
                    "parameter" : [{
                      "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-alter-sicherheit"
                    }]
                  },
                  {
                    "context" : "ext",
                    "contextType" : "variable",
                    "element" : "value",
                    "variable" : "c",
                    "transform" : "create",
                    "parameter" : [{
                      "valueString" : "Coding"
                    }]
                  }],
                  "dependent" : [{
                    "name" : "CodingOhneAnzeige",
                    "variable" : ["wertcode", "c"]
                  }]
                },
                {
                  "name" : "unbekannterCode",
                  "source" : [{
                    "context" : "sicherheitAntwort",
                    "type" : "Coding",
                    "element" : "value",
                    "variable" : "wertcode",
                    "condition" : "(code != '01') and (code != '02')",
                    "logMessage" : "'Alter (5053): Antwortcode weder 01 noch 02, die Angabe gesichert oder geschaetzt wird nicht uebernommen'"
                  }]
                }]
              }]
            },
            {
              "name" : "ohneSicherheit",
              "source" : [{
                "context" : "kapitel",
                "condition" : "item.where(linkId = 'ValiditaetAlter').answer.empty()",
                "logMessage" : "'Alter (5052) ohne Angabe gesichert oder geschaetzt (5053): die Observation traegt keine Extension'"
              }]
            }]
          }]
        }],
        "documentation" : "Alter (Gruppe Patientendaten 5051, Feld 5052): ohne Befundzeitpunkt"
      },
      {
        "name" : "abschlussbefundAmbulant",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "kapitel",
          "condition" : "linkId = 'AbschlussBefundeBTAV'"
        }],
        "rule" : [{
          "name" : "blutzuckerLetzterWert",
          "source" : [{
            "context" : "kapitel",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Blutzuckerwert2'"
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
                "name" : "BlutzuckerLetzterWert",
                "variable" : ["antwort", "obs"]
              }]
            },
            {
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "KopfAbschluss",
                "variable" : ["qr", "antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        }],
        "documentation" : "Blutzucker, letzter Wert (Gruppe 5241, Feld 5242): Befundzeitpunkt abschlussbefund"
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
        "condition" : "linkId = 'ErsteMesswerteUndBefunde'"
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
        "condition" : "linkId = 'AbschlussBefundeBT'"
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
        "condition" : "(linkId = 'ZeitErsteWerte') or (linkId = 'ZeitWerte2')"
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
        "condition" : "item.where((linkId = 'ZeitErsteWerte') or (linkId = 'ZeitWerte2')).answer.empty()"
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
    "name" : "GcsKomponenten",
    "typeMode" : "none",
    "documentation" : "Komponenten der GCS. Nur der Erstbefund kennt sie: Augenöffnen (5096), verbale Reaktion (5097) und die Motorik je Extremität (5098 bis 5101).\r\nDie Observation hat eine Komponente für die Motorik. Sie trägt die beste der vier Angaben, wie es die GCS vorsieht\r\n(„Beste motorische Reaktion“, bei Seitendifferenz die bessere Seite). Die Werteliste ist aufsteigend geordnet: 00 keine bis 05 folgt Aufforderung.\r\nSonderwerte (-1 nicht untersucht, 99 nicht beurteilbar) ergeben eine Komponente mit dataAbsentReason. Bei der Motorik nur, wenn keine reguläre Angabe vorliegt.\r\nDie Variable für den Code der Komponente heißt kc und nicht code: Ein Variablenname code würde in den Bedingungen\r\nder inneren Regeln das Element code des Codings überdecken.",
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
      "name" : "augenFeld",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "feld",
        "condition" : "linkId = 'GCSAugenOeffnen1'"
      }],
      "rule" : [{
        "name" : "augen",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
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
          "variable" : "kc"
        },
        {
          "context" : "kc",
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
            "valueString" : "9267-6"
          }]
        }],
        "rule" : [{
          "name" : "wert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode",
            "condition" : "(code != '-1') and (code != '99')"
          }],
          "target" : [{
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "value",
            "variable" : "wert",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "wert",
            "contextType" : "variable",
            "element" : "coding",
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-augen"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        },
        {
          "name" : "sonderwert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode",
            "condition" : "(code = '-1') or (code = '99')"
          }],
          "target" : [{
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
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-augen"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        }]
      }]
    },
    {
      "name" : "verbalFeld",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "feld",
        "condition" : "linkId = 'GCSVerbaleReaktion1'"
      }],
      "rule" : [{
        "name" : "verbal",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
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
          "variable" : "kc"
        },
        {
          "context" : "kc",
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
            "valueString" : "9270-0"
          }]
        }],
        "rule" : [{
          "name" : "wert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode",
            "condition" : "(code != '-1') and (code != '99')"
          }],
          "target" : [{
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "value",
            "variable" : "wert",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "wert",
            "contextType" : "variable",
            "element" : "coding",
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-verbal"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        },
        {
          "name" : "sonderwert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode",
            "condition" : "(code = '-1') or (code = '99')"
          }],
          "target" : [{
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
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-verbal"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        }]
      }]
    },
    {
      "name" : "motorikFeld",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "listMode" : "first",
        "variable" : "feld",
        "condition" : "((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')) and (answer.value.code = iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '05').exists(), '05', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '04').exists(), '04', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '03').exists(), '03', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '02').exists(), '02', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '01').exists(), '01', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '00').exists(), '00', '-')))))))"
      }],
      "rule" : [{
        "name" : "motorik",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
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
          "variable" : "kc"
        },
        {
          "context" : "kc",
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
            "valueString" : "9268-4"
          }]
        }],
        "rule" : [{
          "name" : "wert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode"
          }],
          "target" : [{
            "context" : "komponente",
            "contextType" : "variable",
            "element" : "value",
            "variable" : "wert",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "wert",
            "contextType" : "variable",
            "element" : "coding",
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-motorik"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        }]
      }],
      "documentation" : "Motorik: das erste der vier Felder, das die beste Angabe trägt"
    },
    {
      "name" : "motorikSonderwertFeld",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "listMode" : "first",
        "variable" : "feld",
        "condition" : "((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')) and (answer.value.code = iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where((code != '-1') and (code != '99')).exists(), '-', iif(%gruppe.item.where((linkId = 'GCSMotorischArmRechts1') or (linkId = 'GCSMotorischArmLinks1') or (linkId = 'GCSMotorischBeinRechts1') or (linkId = 'GCSMotorischBeinLinks1')).answer.value.where(code = '99').exists(), '99', '-1')))"
      }],
      "rule" : [{
        "name" : "motorikSonderwert",
        "source" : [{
          "context" : "feld",
          "element" : "answer",
          "variable" : "antwort"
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
          "variable" : "kc"
        },
        {
          "context" : "kc",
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
            "valueString" : "9268-4"
          }]
        }],
        "rule" : [{
          "name" : "sonderwert",
          "source" : [{
            "context" : "antwort",
            "type" : "Coding",
            "element" : "value",
            "variable" : "wertcode"
          }],
          "target" : [{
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
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "wertcode"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-motorik"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        }]
      }],
      "documentation" : "Motorik ohne reguläre Angabe: nicht beurteilbar (99) geht vor nicht untersucht (-1)"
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
        "condition" : "(linkId = 'SystolischerBlutdruck1') or (linkId = 'SystolischerBlutdruck2')"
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
        "condition" : "(linkId = 'DiastolischerBlutdruck1') or (linkId = 'DiastolischerBlutdruck2')"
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
  },
  {
    "name" : "Etco2",
    "typeMode" : "none",
    "documentation" : "etCO2 unter Beatmung (5094): -1 nicht gemessen, 999 nicht messbar. Das optionale LOINC-Coding 19891-1 setzt das Modul nicht.",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-etco2"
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
          "valueString" : "250790007"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "End tidal carbon dioxide partial pressure"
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
    "name" : "Rekapillarisierungszeit",
    "typeMode" : "none",
    "documentation" : "Rekapillarisierungszeit (5083): -1 nicht gemessen, 11 größer 10 Sekunden (Wert 10 mit comparator >)",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-rekapillarisierungszeit"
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
          "valueString" : "exam"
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
          "valueString" : "15527001"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Capillary filling"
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
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 11)"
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
      "name" : "groesserZehn",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "value.toDecimal() >= 11"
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
          "valueInteger" : 10
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "comparator",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : ">"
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
          "valueString" : "s"
        }]
      },
      {
        "context" : "menge",
        "contextType" : "variable",
        "element" : "unit",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "s"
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
    }]
  },
  {
    "name" : "Spo2Raumluft",
    "typeMode" : "none",
    "documentation" : "SpO₂ bei Raumluft gemessen (5112, 5235): aktin-cs-ja-nein, 01 Ja ergibt true, 02 Nein ergibt false",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-spo2-raumluft"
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
          "valueString" : "exam"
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
          "valueString" : "722742002"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Breathing room air"
        }]
      }]
    },
    {
      "name" : "ja",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "code = '01'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueBoolean" : true
        }]
      }]
    },
    {
      "name" : "nein",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "code = '02'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueBoolean" : false
        }]
      }]
    },
    {
      "name" : "unbekannterCode",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '01') and (code != '02')",
        "logMessage" : "'SpO2 bei Raumluft (5112, 5235): Antwortcode weder 01 noch 02, die Observation hat keinen Wert'"
      }]
    }]
  },
  {
    "name" : "SchmerzTolerabel",
    "typeMode" : "none",
    "documentation" : "Schmerz tolerabel (5085): aktin-cs-tolerabel-nicht-tolerabel, 00 tolerabel ergibt true, 01 nicht tolerabel ergibt false",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-schmerz-tolerabel"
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
        "variable" : "a"
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen"
        }]
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "schmerz-tolerabel"
        }]
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Schmerz tolerabel"
        }]
      }]
    },
    {
      "name" : "ja",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "code = '00'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueBoolean" : true
        }]
      }]
    },
    {
      "name" : "nein",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "code = '01'"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueBoolean" : false
        }]
      }]
    },
    {
      "name" : "unbekannterCode",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '00') and (code != '01')",
        "logMessage" : "'Schmerz tolerabel (5085): Antwortcode weder 00 noch 01, die Observation hat keinen Wert'"
      }]
    }]
  },
  {
    "name" : "Qsofa",
    "typeMode" : "none",
    "documentation" : "qSOFA-Score (5114): 99 nicht errechenbar",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-qsofa"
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
          "valueString" : "96791-9"
        }]
      },
      {
        "context" : "l",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Quick SOFA score"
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
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zahl"
        }]
      }]
    },
    {
      "name" : "nichtErrechenbar",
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
    "name" : "News2",
    "typeMode" : "none",
    "documentation" : "NEWS2-Score (5115): 99 nicht errechenbar",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-news2"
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
        "variable" : "a"
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen"
        }]
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "news2"
        }]
      },
      {
        "context" : "a",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "NEWS2-Score"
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
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zahl"
        }]
      }]
    },
    {
      "name" : "nichtErrechenbar",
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
    "name" : "Blutzucker",
    "typeMode" : "none",
    "documentation" : "Blutzucker, erster Wert (5086) mit der Einheit aus 5087 (01 mg/dL, 02 mmol/L). Fehlt 5087, gilt die Einheit der Antwort.\r\nSonderwerte: -1 nicht gemessen, 997 niedrig (interpretation L), 998 hoch (interpretation H), 999 nicht messbar.\r\nOffen (Entscheidung Igor): Für 997 und 998 gibt es keinen Wert, nur die Interpretation.",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-blutzucker"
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
          "valueString" : "laboratory"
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
          "valueString" : "434912009"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Blood glucose concentration"
        }]
      }]
    },
    {
      "name" : "feld5086",
      "source" : [{
        "context" : "gruppe",
        "element" : "item",
        "variable" : "feld",
        "condition" : "linkId = 'Blutzuckerwert1'"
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
            "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 997)"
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
          }],
          "rule" : [{
            "name" : "zahl",
            "source" : [{
              "context" : "q",
              "element" : "value",
              "variable" : "zahl"
            }],
            "target" : [{
              "context" : "menge",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "zahl"
              }]
            }]
          },
          {
            "name" : "system",
            "source" : [{
              "context" : "q"
            }],
            "target" : [{
              "context" : "menge",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://unitsofmeasure.org"
              }]
            }]
          },
          {
            "name" : "einheit",
            "source" : [{
              "context" : "gruppe",
              "element" : "item",
              "variable" : "einheitFeld",
              "condition" : "linkId = 'BlutzuckerEinheit'"
            }],
            "rule" : [{
              "name" : "einheitAntwort",
              "source" : [{
                "context" : "einheitFeld",
                "element" : "answer",
                "variable" : "einheitAntwort"
              }],
              "rule" : [{
                "name" : "mgdl",
                "source" : [{
                  "context" : "einheitAntwort",
                  "type" : "Coding",
                  "element" : "value",
                  "variable" : "einheit",
                  "condition" : "code = '01'"
                }],
                "target" : [{
                  "context" : "menge",
                  "contextType" : "variable",
                  "element" : "code",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "mg/dL"
                  }]
                },
                {
                  "context" : "menge",
                  "contextType" : "variable",
                  "element" : "unit",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "mg/dl"
                  }]
                }]
              },
              {
                "name" : "mmoll",
                "source" : [{
                  "context" : "einheitAntwort",
                  "type" : "Coding",
                  "element" : "value",
                  "variable" : "einheit",
                  "condition" : "code = '02'"
                }],
                "target" : [{
                  "context" : "menge",
                  "contextType" : "variable",
                  "element" : "code",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "mmol/L"
                  }]
                },
                {
                  "context" : "menge",
                  "contextType" : "variable",
                  "element" : "unit",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "mmol/l"
                  }]
                }]
              }]
            }]
          },
          {
            "name" : "einheitOhneAuswahl",
            "source" : [{
              "context" : "gruppe",
              "condition" : "item.where(linkId = 'BlutzuckerEinheit').answer.empty()"
            }],
            "rule" : [{
              "name" : "codeAusAntwort",
              "source" : [{
                "context" : "q",
                "element" : "code",
                "variable" : "einheitCode"
              }],
              "target" : [{
                "context" : "menge",
                "contextType" : "variable",
                "element" : "code",
                "transform" : "copy",
                "parameter" : [{
                  "valueId" : "einheitCode"
                }]
              }]
            },
            {
              "name" : "unitAusAntwort",
              "source" : [{
                "context" : "q",
                "element" : "unit",
                "variable" : "einheitText"
              }],
              "target" : [{
                "context" : "menge",
                "contextType" : "variable",
                "element" : "unit",
                "transform" : "copy",
                "parameter" : [{
                  "valueId" : "einheitText"
                }]
              }]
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
          "name" : "niedrig",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "(value.toDecimal() >= 997) and (value.toDecimal() < 998)"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "interpretation",
            "variable" : "ip",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "ip",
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
              "valueString" : "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"
            }]
          },
          {
            "context" : "c",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "L"
            }]
          },
          {
            "context" : "c",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "Low"
            }]
          }]
        },
        {
          "name" : "hoch",
          "source" : [{
            "context" : "antwort",
            "type" : "Quantity",
            "element" : "value",
            "variable" : "q",
            "condition" : "(value.toDecimal() >= 998) and (value.toDecimal() < 999)"
          }],
          "target" : [{
            "context" : "obs",
            "contextType" : "variable",
            "element" : "interpretation",
            "variable" : "ip",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "CodeableConcept"
            }]
          },
          {
            "context" : "ip",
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
              "valueString" : "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"
            }]
          },
          {
            "context" : "c",
            "contextType" : "variable",
            "element" : "code",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "H"
            }]
          },
          {
            "context" : "c",
            "contextType" : "variable",
            "element" : "display",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "High"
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
  },
  {
    "name" : "BlutzuckerLetzterWert",
    "typeMode" : "none",
    "documentation" : "Blutzucker, letzter Wert (5242): Einheit aus der Antwort. Sonderwerte wie beim ersten Wert.",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-blutzucker"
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
          "valueString" : "laboratory"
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
          "valueString" : "434912009"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Blood glucose concentration"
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
        "condition" : "(value.toDecimal() >= 0) and (value.toDecimal() < 997)"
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
      "name" : "niedrig",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 997) and (value.toDecimal() < 998)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "interpretation",
        "variable" : "ip",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "ip",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "L"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Low"
        }]
      }]
    },
    {
      "name" : "hoch",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q",
        "condition" : "(value.toDecimal() >= 998) and (value.toDecimal() < 999)"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "interpretation",
        "variable" : "ip",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      },
      {
        "context" : "ip",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "H"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "High"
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
    "name" : "Alter",
    "typeMode" : "none",
    "documentation" : "Alter (5052): Wert und Einheit wie in der Antwort. Das Profil kennt keinen Befundzeitpunkt. Die Angabe 5053 (gesichert oder geschätzt) steht als Extension aktin-xt-prae-alter-sicherheit an der Observation; die Extension ist im Leitfaden noch anzulegen (VI-25).",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-alter"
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
          "valueString" : "424144002"
        }]
      },
      {
        "context" : "s",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Current chronological age"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Quantity",
        "element" : "value",
        "variable" : "q"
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
    }]
  },
  {
    "name" : "KopfAlter",
    "typeMode" : "none",
    "documentation" : "Kopf der Observation Alter: Zeitbezug ist der Zeitpunkt des Erstbefunds (5095), ersatzweise authored",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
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
      "name" : "befunde",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "befunde",
        "condition" : "linkId = 'ErsteMesswerteUndBefunde'"
      }],
      "rule" : [{
        "name" : "zeitFeld",
        "source" : [{
          "context" : "befunde",
          "element" : "item",
          "variable" : "zeitFeld",
          "condition" : "linkId = 'ZeitErsteWerte'"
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
      }]
    },
    {
      "name" : "zeitErsatz",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'ZeitErsteWerte').answer.empty()"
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
      }]
    }]
  },
  {
    "name" : "KopfAbschluss",
    "typeMode" : "none",
    "documentation" : "Kopf der Observation Blutzucker (letzter Wert): Befundzeitpunkt abschlussbefund, Zeitbezug 5222 aus Gruppe 5206, ersatzweise authored",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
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
      "name" : "abschlussbefund",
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
      "name" : "befunde",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "befunde",
        "condition" : "linkId = 'AbschlussBefundeBT'"
      }],
      "rule" : [{
        "name" : "zeitFeld",
        "source" : [{
          "context" : "befunde",
          "element" : "item",
          "variable" : "zeitFeld",
          "condition" : "linkId = 'ZeitWerte2'"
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
      }]
    },
    {
      "name" : "zeitErsatz",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where(linkId = 'AbschlussBefundeBT').item.where(linkId = 'ZeitWerte2').answer.empty()"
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
      }]
    }]
  }]
}

```
