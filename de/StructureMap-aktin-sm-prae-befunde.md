# aktin-sm-prae-befunde - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-befunde 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-befunde",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-befunde",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-befunde",
  "status" : "draft",
  "date" : "2026-12-15T11:34:30+00:00",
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
  "description" : "Modul Befunde: kodierte Befunde des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Befunde",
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
    "name" : "AbschnittBefunde",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Observation nach dem Profil des Befunds\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nBefunde dieses Moduls (Feld im Erstbefund, Gruppe 5074):\r\nBewusstseinslage (5075, im Abschlussbefund 5207)   aktin-pr-prae-bewusstseinslage\r\nNeurologische Auffälligkeiten (5077, Freitext 5102) aktin-pr-prae-neurologische-auffaelligkeit\r\nEKG-Befund (5079)                                   aktin-pr-prae-ekg-befund\r\nAtmung (5089)                                       aktin-pr-prae-atmung\r\nHautbefund (5090)                                   aktin-pr-prae-hautbefund\r\nPsychischer Zustand (5091)                          aktin-pr-prae-psychischer-zustand\r\nKraft je Extremität (5103 bis 5106)                 aktin-pr-prae-extremitaetenbewegung\r\nHerzaktion rhythmisch (5113)                        aktin-pr-prae-herzrhythmus\r\nDie Pupillenbefunde (5092, 5093, 5107 bis 5110) folgen, sobald ihr Modell entschieden ist.\r\nWoher kommt was:\r\nWO (Anker ist die linkId)   Erstbefund: Gruppe 5074, Zeitpunkt 5095. Abschlussbefund: Gruppe 5206, Zeitpunkt 5222\r\nObservation.code            Konstante des Moduls je Befund (SNOMED CT). Das Profil legt denselben Code fest.\r\nObservation.category        Konstante exam, dazu erstbefund oder abschlussbefund je nach Gruppe\r\nObservation.value[x]        Antwort, übersetzt mit der ConceptMap des Befunds (SNOMED CT).\r\nDer Code der Spezifikation bleibt als weiteres Coding erhalten, ohne Anzeigenamen.\r\nDer Anzeigename der Antwort steht in value.text.\r\nHat ein Code in der ConceptMap kein Ziel, steht nur der Code der Spezifikation im Wert.\r\nObservation.dataAbsentReason  Sonderwerte der Werteliste: -1 = nicht untersucht, 99 = nicht beurteilbar,\r\nüber die zweite Gruppe derselben ConceptMap. Dann entfällt value[x].\r\nObservation.effective[x]    Zeitpunkt der Gruppe (5095, 5222). Fehlt er, gilt QuestionnaireResponse.authored.\r\nObservation.bodySite        nur Kraft je Extremität: Konstante je Feld\r\nsubject, encounter          Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat\r\nid, fullUrl, Abschnitt      je Observation eine UUID, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt\r\nMehrfach belegbare Felder   je Antwort eine eigene Observation",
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
        "condition" : "item.where((linkId = 'ErsteMesswerteUndBefunde') or (linkId = 'AbschlussBefundeBT')).item.where((linkId = 'Bewusstsein1') or (linkId = 'NeurologischeAuffaelligkeiten1') or (linkId = 'EKGBefund1') or (linkId = 'Atmung1') or (linkId = 'Hautbefunde') or (linkId = 'Psyche1') or (linkId = 'NeurologischeAuffaelligkeitenSonstige1') or (linkId = 'ExtremitaetenbewegungArmRechts1') or (linkId = 'ExtremitaetenbewegungArmLinks1') or (linkId = 'ExtremitaetenbewegungBeinRechts1') or (linkId = 'ExtremitaetenbewegungBeinLinks1') or (linkId = 'HerzfrequenzRhythmisch1') or (linkId = 'Bewusstsein2')).answer.exists()"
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
            "valueString" : "Befunde"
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
            "valueString" : "29545-1"
          }]
        },
        {
          "context" : "c",
          "contextType" : "variable",
          "element" : "display",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Physical findings note"
          }]
        },
        {
          "context" : "code",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Befunde"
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
            "valueString" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Befunde: siehe die strukturierten Einträge dieses Abschnitts.</div>"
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
          "name" : "feld5075",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Bewusstsein1'"
          }],
          "rule" : [{
            "name" : "observation5075",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Bewusstseinslage",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Bewusstseinslage (5075)"
        },
        {
          "name" : "feld5077",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'NeurologischeAuffaelligkeiten1'"
          }],
          "rule" : [{
            "name" : "observation5077",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "NeurologischeAuffaelligkeit",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Neurologische Auffälligkeit (5077)"
        },
        {
          "name" : "feld5079",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'EKGBefund1'"
          }],
          "rule" : [{
            "name" : "observation5079",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "EkgBefund",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "EKG-Befund (5079)"
        },
        {
          "name" : "feld5089",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Atmung1'"
          }],
          "rule" : [{
            "name" : "observation5089",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Atmung",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Atmung (klinisch) (5089)"
        },
        {
          "name" : "feld5090",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Hautbefunde'"
          }],
          "rule" : [{
            "name" : "observation5090",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Hautbefund",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Hautbefund (5090)"
        },
        {
          "name" : "feld5091",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Psyche1'"
          }],
          "rule" : [{
            "name" : "observation5091",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "PsychischerZustand",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Psychischer Zustand (5091)"
        },
        {
          "name" : "feld5103",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ExtremitaetenbewegungArmRechts1'"
          }],
          "rule" : [{
            "name" : "observation5103",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "extremitaet",
              "source" : [{
                "context" : "antwort"
              }],
              "target" : [{
                "context" : "obs",
                "contextType" : "variable",
                "element" : "bodySite",
                "variable" : "ort"
              },
              {
                "context" : "ort",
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
                  "valueString" : "http://snomed.info/sct"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "code",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "6921000"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of right upper limb"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Extremitaetenbewegung",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Kraft der Extremität (5103), Structure of right upper limb"
        },
        {
          "name" : "feld5104",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ExtremitaetenbewegungArmLinks1'"
          }],
          "rule" : [{
            "name" : "observation5104",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "extremitaet",
              "source" : [{
                "context" : "antwort"
              }],
              "target" : [{
                "context" : "obs",
                "contextType" : "variable",
                "element" : "bodySite",
                "variable" : "ort"
              },
              {
                "context" : "ort",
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
                  "valueString" : "http://snomed.info/sct"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "code",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "80768000"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of left upper limb"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Extremitaetenbewegung",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Kraft der Extremität (5104), Structure of left upper limb"
        },
        {
          "name" : "feld5105",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ExtremitaetenbewegungBeinRechts1'"
          }],
          "rule" : [{
            "name" : "observation5105",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "extremitaet",
              "source" : [{
                "context" : "antwort"
              }],
              "target" : [{
                "context" : "obs",
                "contextType" : "variable",
                "element" : "bodySite",
                "variable" : "ort"
              },
              {
                "context" : "ort",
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
                  "valueString" : "http://snomed.info/sct"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "code",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "62175007"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of right lower limb"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Extremitaetenbewegung",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Kraft der Extremität (5105), Structure of right lower limb"
        },
        {
          "name" : "feld5106",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'ExtremitaetenbewegungBeinLinks1'"
          }],
          "rule" : [{
            "name" : "observation5106",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "extremitaet",
              "source" : [{
                "context" : "antwort"
              }],
              "target" : [{
                "context" : "obs",
                "contextType" : "variable",
                "element" : "bodySite",
                "variable" : "ort"
              },
              {
                "context" : "ort",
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
                  "valueString" : "http://snomed.info/sct"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "code",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "32153003"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of left lower limb"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Extremitaetenbewegung",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Kraft der Extremität (5106), Structure of left lower limb"
        },
        {
          "name" : "feld5113",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'HerzfrequenzRhythmisch1'"
          }],
          "rule" : [{
            "name" : "observation5113",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Herzrhythmus",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Herzaktion rhythmisch (5113)"
        },
        {
          "name" : "feld5207",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Bewusstsein2'"
          }],
          "rule" : [{
            "name" : "observation5207",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Bewusstseinslage",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Bewusstseinslage (5207)"
        },
        {
          "name" : "feld5102",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'NeurologischeAuffaelligkeitenSonstige1'"
          }],
          "rule" : [{
            "name" : "observation5102",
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
              "name" : "kopf",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "BefundKopf",
                "variable" : ["qr", "gruppe", "antwort", "obs", "patient", "einsatz"]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "NeurologischeAuffaelligkeitSonstige",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Sonstige neurologische Auffälligkeiten (5102): Freitext, Code 74964007 Other"
        }]
      }],
      "documentation" : "Abschnitt Befunde (LOINC 29545-1). Er entsteht nur, wenn eines der Felder dieses Moduls eine Antwort hat."
    }]
  },
  {
    "name" : "BefundKopf",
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
    "name" : "Bewusstseinslage",
    "typeMode" : "none",
    "documentation" : "Bewusstseinslage: ConceptMap aktin-cm-prae-bewusstseinslage",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bewusstseinslage"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "6942003"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Level of consciousness"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Bewusstseinslage"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "NeurologischeAuffaelligkeit",
    "typeMode" : "none",
    "documentation" : "Neurologische Auffälligkeit: ConceptMap aktin-cm-prae-neurologische-auffaelligkeiten",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-neurologische-auffaelligkeit"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "102957003"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Neurological finding"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Neurologische Auffälligkeit"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode",
          "condition" : "code != '97'"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-neurologische-auffaelligkeiten"
          },
          {
            "valueString" : "Coding"
          }]
        }],
        "documentation" : "Ohne Ziel in der ConceptMap: 97. Dann steht nur der Code der Spezifikation im Wert."
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-neurologische-auffaelligkeiten"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "EkgBefund",
    "typeMode" : "none",
    "documentation" : "EKG-Befund: ConceptMap aktin-cm-prae-ekg-befund",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-ekg-befund"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "271921002"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Electrocardiogram finding"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "EKG-Befund"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-ekg-befund"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-ekg-befund"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Atmung",
    "typeMode" : "none",
    "documentation" : "Atmung (klinisch): ConceptMap aktin-cm-prae-atmung",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-atmung"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "106048009"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Respiratory finding"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Atmung (klinisch)"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-atmung"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-atmung"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Hautbefund",
    "typeMode" : "none",
    "documentation" : "Hautbefund: ConceptMap aktin-cm-prae-hautbefund",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-hautbefund"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "106076001"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Skin finding"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Hautbefund"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-hautbefund"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-hautbefund"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "PsychischerZustand",
    "typeMode" : "none",
    "documentation" : "Psychischer Zustand: ConceptMap aktin-cm-prae-psychischer-zustand",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-psychischer-zustand"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "363870007"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Mental state, behavior / psychosocial function observable"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Psychischer Zustand"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-psychischer-zustand"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-psychischer-zustand"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Extremitaetenbewegung",
    "typeMode" : "none",
    "documentation" : "Kraft der Extremität: ConceptMap aktin-cm-prae-extremitaetenbewegung",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-extremitaetenbewegung"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "271708004"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Finding of power of skeletal muscle"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Kraft der Extremität"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode",
        "condition" : "(code != '-1') and (code != '99')"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-extremitaetenbewegung"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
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
        "context" : "obs",
        "contextType" : "variable",
        "element" : "dataAbsentReason",
        "variable" : "grund",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "grund",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "grund",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-extremitaetenbewegung"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Herzrhythmus",
    "typeMode" : "none",
    "documentation" : "Herzaktion rhythmisch: ConceptMap aktin-cm-prae-herzrhythmus",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-herzrhythmus"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "364074009"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Regularity of heart rhythm"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Herzaktion rhythmisch"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode"
      }],
      "target" : [{
        "context" : "obs",
        "contextType" : "variable",
        "element" : "value",
        "variable" : "wert",
        "transform" : "create",
        "parameter" : [{
          "valueString" : "CodeableConcept"
        }]
      }],
      "rule" : [{
        "name" : "snomed",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-herzrhythmus"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "coding",
          "variable" : "c"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "anzeigename",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "wert",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "anzeige"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "NeurologischeAuffaelligkeitSonstige",
    "typeMode" : "none",
    "documentation" : "Sonstige neurologische Auffälligkeiten: Freitext im Wert, Code 74964007 Other",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-neurologische-auffaelligkeit"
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "102957003"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Neurological finding"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Neurologische Auffälligkeit"
        }]
      }]
    },
    {
      "name" : "wert",
      "source" : [{
        "context" : "antwort",
        "element" : "value",
        "variable" : "freitext"
      }],
      "target" : [{
        "context" : "obs",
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
        "variable" : "c"
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "http://snomed.info/sct"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "74964007"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Other"
        }]
      },
      {
        "context" : "wert",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "freitext"
        }]
      }]
    }]
  }]
}

```
