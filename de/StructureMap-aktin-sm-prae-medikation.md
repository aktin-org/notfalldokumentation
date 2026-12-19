# aktin-sm-prae-medikation - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-medikation 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-medikation",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-medikation",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-medikation",
  "status" : "draft",
  "date" : "2026-12-19T14:47:36+00:00",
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
  "description" : "Modul Medikation: Medikamenten- und Infusionsgaben als MedicationAdministration, Vorbehandlung als MedicationStatement im Abschnitt Medikation",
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
    "url" : "http://hl7.org/fhir/StructureDefinition/MedicationAdministration",
    "mode" : "target",
    "alias" : "MedicationAdministration"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/MedicationStatement",
    "mode" : "target",
    "alias" : "MedicationStatement"
  }],
  "import" : ["http://aktin.org/fhir/StructureMap/aktin-sm-prae-bausteine"],
  "group" : [{
    "name" : "AbschnittMedikation",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nGruppe \"Medikamentöse Therapie\" (5199) mit den wiederholbaren Untergruppen\r\n- \"Einzelne Medikamentengabe\" (5281): Medikamente (5200), Dosis (5202)\r\n- \"Einzelne Infusionsgabe\" (5282):    Infusionen (5201), Infusionsmenge (5203)\r\nZiel:   je Untergruppe eine Ressource:\r\n- MedicationAdministration (aktin-pr-prae-medikationsgabe) für Gaben im Einsatz,\r\nzum Beispiel 1001iv = Fentanyl i.v.\r\n- MedicationStatement (aktin-pr-prae-vorbehandlung) für Codes mit der Endung xx\r\n(\"vorbehandelt mit ...\"), zum Beispiel 1097xx.\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nJe Ressource eine UUID als id, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt.\r\nÜbersetzung der Codes:\r\n- Wirkstoff:        ConceptMap aktin-cm-medikamente-wirkstoff (SNOMED CT)\r\n- ATC:              ConceptMap aktin-cm-medikamente-atc\r\n- Applikationsweg:  ConceptMap aktin-cm-medikamente-applikationsweg\r\nDosis und Infusionsmenge sind Freitext und stehen in dosage.text. Ist die Angabe eine Zahl\r\nmit einer der Einheiten ml, mg, g oder µg, steht sie zusätzlich in dosage.dose. Zulässig sind höchstens zwei\r\nNachkommastellen. Eine Zahl mit Punkt oder Komma vor genau drei Ziffern ist mehrdeutig und gilt als nicht lesbar.\r\nAusnahme: Steht vor dem Trenner nur eine Null (0,125 mg), ist die Zahl eindeutig, denn eine Tausendergruppe folgt nie auf eine Null.\r\nDer Code der Spezifikation steht ohne Anzeigenamen im Medikament, der Anzeigename der Antwort in medication.text. Die Zuordnung zum\r\nMedikament ergibt sich aus der Untergruppe, nicht mehr aus der Reihenfolge der Antworten.\r\nZeitbezug einer Gabe ist der Einsatzzeitraum (5043 bis 5049), ersatzweise der Zeitpunkt der Dokumentation.",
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
        "condition" : "item.where(linkId = 'MedikamentoeseTherapie').item.item.answer.where(value.code != '999999').exists()"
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
            "valueString" : "Medikation"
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
            "valueString" : "87232-5"
          }]
        },
        {
          "context" : "c",
          "contextType" : "variable",
          "element" : "display",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Medication administration.brief"
          }]
        },
        {
          "context" : "code",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Medikation"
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
            "valueString" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Medikation: siehe die strukturierten Einträge dieses Abschnitts.</div>"
          }]
        }]
      },
      {
        "name" : "medikamentoeseTherapie",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "kapitel",
          "condition" : "linkId = 'MedikamentoeseTherapie'"
        }],
        "rule" : [{
          "name" : "einzelneGabe",
          "source" : [{
            "context" : "kapitel",
            "element" : "item",
            "variable" : "eintrag",
            "condition" : "(linkId = 'MedikamentengabeEintrag') or (linkId = 'InfusionsgabeEintrag')"
          }],
          "rule" : [{
            "name" : "medikamentOderInfusion",
            "source" : [{
              "context" : "eintrag",
              "element" : "item",
              "variable" : "feld",
              "condition" : "(linkId = 'Medikamentengabe') or (linkId = 'Infusionsgabe')"
            }],
            "rule" : [{
              "name" : "gabe",
              "source" : [{
                "context" : "feld",
                "element" : "answer",
                "variable" : "antwort",
                "condition" : "value.code.endsWith('xx').not() and (value.code != '999999')"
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
                "variable" : "gabe",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "MedicationAdministration"
                }]
              },
              {
                "context" : "gabe",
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
                "name" : "gabeFuellen",
                "source" : [{
                  "context" : "antwort"
                }],
                "dependent" : [{
                  "name" : "Medikationsgabe",
                  "variable" : ["qr", "eintrag", "antwort", "gabe", "patient", "einsatz"]
                }]
              }],
              "documentation" : "Gabe im Einsatz: Code endet nicht auf xx. 999999 (kein Medikament, keine Infusion) ist eine Negativaussage und erzeugt keine Ressource."
            },
            {
              "name" : "vorbehandlung",
              "source" : [{
                "context" : "feld",
                "element" : "answer",
                "variable" : "antwort",
                "condition" : "value.code.endsWith('xx')"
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
                "variable" : "vorbehandlung",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "MedicationStatement"
                }]
              },
              {
                "context" : "vorbehandlung",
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
                "name" : "vorbehandlungFuellen",
                "source" : [{
                  "context" : "antwort"
                }],
                "dependent" : [{
                  "name" : "Vorbehandlung",
                  "variable" : ["qr", "eintrag", "antwort", "vorbehandlung", "patient", "einsatz"]
                }]
              }],
              "documentation" : "Vorbehandlung: Code endet auf xx"
            }],
            "documentation" : "Medikamente (5200) beziehungsweise Infusionen (5201)"
          }],
          "documentation" : "Einzelne Medikamentengabe (5281) und Einzelne Infusionsgabe (5282), je Gabe eine Untergruppe"
        }],
        "documentation" : "Gruppe Medikamentöse Therapie (5199)"
      }],
      "documentation" : "Abschnitt Medikation (LOINC 87232-5). Die Negativaussage 999999 allein erzeugt keinen Abschnitt."
    }]
  },
  {
    "name" : "Medikationsgabe",
    "typeMode" : "none",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "eintrag",
      "mode" : "source"
    },
    {
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "gabe",
      "type" : "MedicationAdministration",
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
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "gabe",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe"
        }]
      }]
    },
    {
      "name" : "status",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "gabe",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "completed"
        }]
      }]
    },
    {
      "name" : "patient",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "gabe",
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
        "context" : "gabe",
        "contextType" : "variable",
        "element" : "context",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "einsatz"
        }]
      }]
    },
    {
      "name" : "einsatzzeitraum",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where(linkId = 'ZeitenEinsatzablauf').item.where(linkId = 'ZeitAlarm').answer.exists() and item.where(linkId = 'ZeitenEinsatzablauf').item.where(linkId = 'ZeitUebergabePatient').answer.exists()"
      }],
      "target" : [{
        "context" : "gabe",
        "contextType" : "variable",
        "element" : "effective",
        "variable" : "zeitraum",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "Period"
        }]
      }],
      "rule" : [{
        "name" : "zeiten",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "zeiten",
          "condition" : "linkId = 'ZeitenEinsatzablauf'"
        }],
        "rule" : [{
          "name" : "beginnFeld",
          "source" : [{
            "context" : "zeiten",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ZeitAlarm'"
          }],
          "rule" : [{
            "name" : "beginnAntwort",
            "source" : [{
              "context" : "feld",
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
          "name" : "endeFeld",
          "source" : [{
            "context" : "zeiten",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ZeitUebergabePatient'"
          }],
          "rule" : [{
            "name" : "endeAntwort",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "zeitAntwort"
            }],
            "rule" : [{
              "name" : "ende",
              "source" : [{
                "context" : "zeitAntwort",
                "element" : "value",
                "variable" : "ende"
              }],
              "target" : [{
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
        }]
      }],
      "documentation" : "Das Protokoll kennt keinen Zeitpunkt je Gabe. Es gilt der Einsatzzeitraum: Alarmierung (5043) bis Patientenübergabe (5049)."
    },
    {
      "name" : "zeitErsatz",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where(linkId = 'ZeitenEinsatzablauf').item.where(linkId = 'ZeitAlarm').answer.empty() or item.where(linkId = 'ZeitenEinsatzablauf').item.where(linkId = 'ZeitUebergabePatient').answer.empty()"
      }],
      "rule" : [{
        "name" : "zeitpunkt",
        "source" : [{
          "context" : "qr",
          "element" : "authored",
          "variable" : "zeit"
        }],
        "target" : [{
          "context" : "gabe",
          "contextType" : "variable",
          "element" : "effective",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "zeit"
          }]
        }]
      }],
      "documentation" : "Ersatzregel: Fehlt eine der beiden Zeiten, gilt der Zeitpunkt der Dokumentation."
    },
    {
      "name" : "medikament",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "code"
      }],
      "target" : [{
        "context" : "gabe",
        "contextType" : "variable",
        "element" : "medication",
        "variable" : "medikament",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["code", "c"]
        }]
      },
      {
        "name" : "wirkstoff",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "code"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-wirkstoff"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "atc",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "code"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-atc"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "text",
        "source" : [{
          "context" : "code",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
        }]
      }],
      "documentation" : "Medikament: ursprünglicher Code der Spezifikation plus Wirkstoff (SNOMED CT) und ATC-Code aus den ConceptMaps"
    },
    {
      "name" : "dosierung",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "gabe",
        "contextType" : "variable",
        "element" : "dosage",
        "variable" : "dosierung"
      }],
      "rule" : [{
        "name" : "weg",
        "source" : [{
          "context" : "antwort",
          "type" : "Coding",
          "element" : "value",
          "variable" : "code"
        }],
        "target" : [{
          "context" : "dosierung",
          "contextType" : "variable",
          "element" : "route",
          "variable" : "weg",
          "transform" : "create",
          "parameter" : [{
            "valueString" : "CodeableConcept"
          }]
        }],
        "rule" : [{
          "name" : "applikationsweg",
          "source" : [{
            "context" : "code"
          }],
          "target" : [{
            "context" : "weg",
            "contextType" : "variable",
            "element" : "coding",
            "transform" : "translate",
            "parameter" : [{
              "valueId" : "code"
            },
            {
              "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-applikationsweg"
            },
            {
              "valueString" : "Coding"
            }]
          }]
        }]
      },
      {
        "name" : "dosisOderMenge",
        "source" : [{
          "context" : "eintrag",
          "element" : "item",
          "variable" : "angabe",
          "condition" : "(linkId = 'MedikamentengabeDosis') or (linkId = 'InfusionsgabeMenge')"
        }],
        "rule" : [{
          "name" : "dosisAntwort",
          "source" : [{
            "context" : "angabe",
            "element" : "answer",
            "variable" : "wert"
          }],
          "rule" : [{
            "name" : "dosisText",
            "source" : [{
              "context" : "wert",
              "element" : "value",
              "variable" : "text"
            }],
            "target" : [{
              "context" : "dosierung",
              "contextType" : "variable",
              "element" : "text",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "text"
              }]
            }]
          },
          {
            "name" : "dosisInMl",
            "source" : [{
              "context" : "wert",
              "condition" : "value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(ml|mL|ML) *$')"
            }],
            "target" : [{
              "context" : "dosierung",
              "contextType" : "variable",
              "element" : "dose",
              "variable" : "dosis"
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "wert"
              },
              {
                "valueString" : "value.replaceMatches('[^0-9.,]', '').replace(',', '.').toDecimal()"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "unit",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "ml"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://unitsofmeasure.org"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "mL"
              }]
            }],
            "documentation" : "Ist die Angabe eine Zahl mit einer der Einheiten ml, mg, g oder µg, steht sie zusätzlich als Menge in dosage.dose."
          },
          {
            "name" : "dosisInMg",
            "source" : [{
              "context" : "wert",
              "condition" : "value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(mg|MG) *$')"
            }],
            "target" : [{
              "context" : "dosierung",
              "contextType" : "variable",
              "element" : "dose",
              "variable" : "dosis"
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "wert"
              },
              {
                "valueString" : "value.replaceMatches('[^0-9.,]', '').replace(',', '.').toDecimal()"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "unit",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "mg"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://unitsofmeasure.org"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "mg"
              }]
            }]
          },
          {
            "name" : "dosisInG",
            "source" : [{
              "context" : "wert",
              "condition" : "value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(g|G) *$')"
            }],
            "target" : [{
              "context" : "dosierung",
              "contextType" : "variable",
              "element" : "dose",
              "variable" : "dosis"
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "wert"
              },
              {
                "valueString" : "value.replaceMatches('[^0-9.,]', '').replace(',', '.').toDecimal()"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "unit",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "g"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://unitsofmeasure.org"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "g"
              }]
            }]
          },
          {
            "name" : "dosisInMikrogramm",
            "source" : [{
              "context" : "wert",
              "condition" : "value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(µg|ug|mcg) *$')"
            }],
            "target" : [{
              "context" : "dosierung",
              "contextType" : "variable",
              "element" : "dose",
              "variable" : "dosis"
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "wert"
              },
              {
                "valueString" : "value.replaceMatches('[^0-9.,]', '').replace(',', '.').toDecimal()"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "unit",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "µg"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "http://unitsofmeasure.org"
              }]
            },
            {
              "context" : "dosis",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "ug"
              }]
            }]
          }]
        },
        {
          "name" : "dosisMehrdeutig",
          "source" : [{
            "context" : "angabe",
            "element" : "answer",
            "variable" : "wert",
            "condition" : "value.matches('^ *([1-9][0-9]*|0[0-9]+)[.,][0-9]{3}([.,][0-9]+)? *[^0-9 ].*$')",
            "logMessage" : "'Dosis oder Infusionsmenge (5202, 5203): Zahl mit Punkt oder Komma vor genau drei Ziffern ist mehrdeutig (Tausendertrennung oder Dezimalstelle), die Angabe steht nur als Text in der Dosierung'"
          }],
          "documentation" : "Eine Zahl mit Punkt oder Komma vor genau drei Ziffern ist mehrdeutig: „1.000 ml“ kann einen Liter oder einen Milliliter meinen.\r\nDas Modul rät nicht. Die Angabe gilt als nicht lesbar und bekommt eine eigene Meldung."
        },
        {
          "name" : "dosisNurText",
          "source" : [{
            "context" : "angabe",
            "element" : "answer",
            "variable" : "wert",
            "condition" : "value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(ml|mL|ML|mg|MG|g|G|µg|ug|mcg) *$').not() and value.matches('^ *([1-9][0-9]*|0[0-9]+)[.,][0-9]{3}([.,][0-9]+)? *[^0-9 ].*$').not()",
            "logMessage" : "'Dosis oder Infusionsmenge (5202, 5203): nicht als Zahl mit Einheit lesbar, die Angabe steht nur als Text in der Dosierung'"
          }]
        }]
      },
      {
        "name" : "dosisFehlt",
        "source" : [{
          "context" : "eintrag",
          "condition" : "item.where((linkId = 'MedikamentengabeDosis') or (linkId = 'InfusionsgabeMenge')).answer.empty()",
          "logMessage" : "'Dosis oder Infusionsmenge (5202, 5203) fehlt: Die Dosierung trägt den Applikationsweg und die Angabe, dass die Menge unbekannt ist'"
        }],
        "documentation" : "FHIR R4 verlangt dosage.dose oder dosage.rate, sobald dosage vorhanden ist (mad-1). Der Applikationsweg steht in dosage.\r\nFehlt eine lesbare Menge, trägt dosage.dose deshalb nur die Angabe, dass der Wert unbekannt ist."
      },
      {
        "name" : "dosisUnbekannt",
        "source" : [{
          "context" : "eintrag",
          "condition" : "item.where((linkId = 'MedikamentengabeDosis') or (linkId = 'InfusionsgabeMenge')).answer.where(value.matches('^ *([0-9]+([.,][0-9]{1,2})?|0[.,][0-9]{3}) *(ml|mL|ML|mg|MG|g|G|µg|ug|mcg) *$')).empty()"
        }],
        "target" : [{
          "context" : "dosierung",
          "contextType" : "variable",
          "element" : "dose",
          "variable" : "dosis"
        },
        {
          "context" : "dosis",
          "contextType" : "variable",
          "element" : "extension",
          "variable" : "grund"
        },
        {
          "context" : "grund",
          "contextType" : "variable",
          "element" : "url",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
          }]
        },
        {
          "context" : "grund",
          "contextType" : "variable",
          "element" : "value",
          "variable" : "unbekannt",
          "transform" : "create",
          "parameter" : [{
            "valueString" : "code"
          }]
        },
        {
          "context" : "unbekannt",
          "contextType" : "variable",
          "element" : "value",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "unknown"
          }]
        }]
      }],
      "documentation" : "Dosierung: Applikationsweg aus demselben Code, Dosis (5202) oder Infusionsmenge (5203) aus derselben Untergruppe"
    }]
  },
  {
    "name" : "Vorbehandlung",
    "typeMode" : "none",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "eintrag",
      "mode" : "source"
    },
    {
      "name" : "antwort",
      "mode" : "source"
    },
    {
      "name" : "vorbehandlung",
      "type" : "MedicationStatement",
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
      "name" : "profil",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "vorbehandlung",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-vorbehandlung"
        }]
      }]
    },
    {
      "name" : "status",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "vorbehandlung",
        "contextType" : "variable",
        "element" : "status",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }]
    },
    {
      "name" : "patient",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "vorbehandlung",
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
        "context" : "vorbehandlung",
        "contextType" : "variable",
        "element" : "context",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "einsatz"
        }]
      }]
    },
    {
      "name" : "dokumentiertAm",
      "source" : [{
        "context" : "qr",
        "element" : "authored",
        "variable" : "zeit"
      }],
      "target" : [{
        "context" : "vorbehandlung",
        "contextType" : "variable",
        "element" : "dateAsserted",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "zeit"
        }]
      }]
    },
    {
      "name" : "zeitpunktUnbekannt",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "vorbehandlung",
        "contextType" : "variable",
        "element" : "effective",
        "variable" : "zeitpunkt",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "dateTime"
        }]
      },
      {
        "context" : "zeitpunkt",
        "contextType" : "variable",
        "element" : "extension",
        "variable" : "grund"
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "url",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
        }]
      },
      {
        "context" : "grund",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "unbekannt",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "code"
        }]
      },
      {
        "context" : "unbekannt",
        "contextType" : "variable",
        "element" : "value",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "unknown"
        }]
      }],
      "documentation" : "Ein Zeitpunkt der Vorbehandlung ist nicht dokumentiert: effective[x] mit data-absent-reason"
    },
    {
      "name" : "medikament",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "code"
      }],
      "target" : [{
        "context" : "vorbehandlung",
        "contextType" : "variable",
        "element" : "medication",
        "variable" : "medikament",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["code", "c"]
        }]
      },
      {
        "name" : "wirkstoff",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "code"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-wirkstoff"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "atc",
        "source" : [{
          "context" : "code"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "code"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-atc"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "text",
        "source" : [{
          "context" : "code",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "medikament",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
        }]
      }],
      "documentation" : "Medikament: ursprünglicher Code der Spezifikation plus Wirkstoffgruppe (SNOMED CT) und ATC-Code aus den ConceptMaps, kein Applikationsweg"
    },
    {
      "name" : "dosisOderMenge",
      "source" : [{
        "context" : "eintrag",
        "element" : "item",
        "variable" : "angabe",
        "condition" : "(linkId = 'MedikamentengabeDosis') or (linkId = 'InfusionsgabeMenge')"
      }],
      "rule" : [{
        "name" : "dosisAntwort",
        "source" : [{
          "context" : "angabe",
          "element" : "answer",
          "variable" : "wert"
        }],
        "target" : [{
          "context" : "vorbehandlung",
          "contextType" : "variable",
          "element" : "dosage",
          "variable" : "dosierung"
        }],
        "rule" : [{
          "name" : "dosisText",
          "source" : [{
            "context" : "wert",
            "element" : "value",
            "variable" : "text"
          }],
          "target" : [{
            "context" : "dosierung",
            "contextType" : "variable",
            "element" : "text",
            "transform" : "copy",
            "parameter" : [{
              "valueId" : "text"
            }]
          }]
        }]
      }],
      "documentation" : "Dosis oder Menge aus derselben Untergruppe, falls dokumentiert"
    }]
  }]
}

```
