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
  "date" : "2026-12-23T14:32:07+00:00",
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
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Observation nach dem Profil des Befunds\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nBefunde dieses Moduls (Feld im Erstbefund, Gruppe 5074):\r\nBewusstseinslage (5075, im Abschlussbefund 5207)   aktin-pr-prae-bewusstseinslage\r\nNeurologische Auffälligkeiten (5077, Freitext 5102) aktin-pr-prae-neurologische-auffaelligkeit\r\nEKG-Befund (5079)                                   aktin-pr-prae-ekg-befund\r\nAtmung (5089)                                       aktin-pr-prae-atmung\r\nHautbefund (5090)                                   aktin-pr-prae-hautbefund\r\nPsychischer Zustand (5091)                          aktin-pr-prae-psychischer-zustand\r\nKraft je Extremität (5103 bis 5106)                 aktin-pr-prae-extremitaetenbewegung\r\nHerzaktion rhythmisch (5113)                        aktin-pr-prae-herzrhythmus\r\nPupillenweite (5107, 5108, ersatzweise 5092)        aktin-pr-pupillenweite\r\nLichtreaktion (5109, 5110, ersatzweise 5093)        aktin-pr-pupillenreaktion\r\nAnisokorie (Wert von 5092)                          aktin-pr-prae-pupillensymmetrie\r\nEntrundung (Wert von 5107, 5108)                    aktin-pr-prae-pupillenform\r\nPupillen: Die Felder je Seite führen. Die Angabe für beide Augen (5092, 5093) gilt für ein Auge nur, wenn sein Feld\r\nje Seite leer ist. Die Werte „entrundet“ ohne Seite, „Seitendifferenz“, „Sonstige“ und „keine“ als Weite haben keine\r\nAbbildung. Die Transformation meldet sie und läuft weiter. Sie meldet auch, wenn die Angabe für beide Augen einem Feld\r\nje Seite widerspricht. Die Lichtreaktion trägt LOINC-Antwortcodes wie bei der MII.\r\nWoher kommt was:\r\nWO (Anker ist die linkId)   Erstbefund: Gruppe 5074, Zeitpunkt 5095. Abschlussbefund: Gruppe 5206, Zeitpunkt 5222\r\nObservation.code            Konstante des Moduls je Befund (SNOMED CT). Das Profil legt denselben Code fest.\r\nObservation.category        Konstante exam, dazu erstbefund oder abschlussbefund je nach Gruppe\r\nObservation.value[x]        Antwort, übersetzt mit der ConceptMap des Befunds (SNOMED CT).\r\nDer Code der Spezifikation bleibt als weiteres Coding erhalten, ohne Anzeigenamen.\r\nDer Anzeigename der Antwort steht in value.text.\r\nHat ein Code in der ConceptMap kein Ziel, steht nur der Code der Spezifikation im Wert.\r\nObservation.dataAbsentReason  Sonderwerte der Werteliste: -1 = nicht untersucht, 99 = nicht beurteilbar,\r\nüber die zweite Gruppe derselben ConceptMap. Dann entfällt value[x].\r\nObservation.effective[x]    Zeitpunkt der Gruppe (5095, 5222). Fehlt er, gilt QuestionnaireResponse.authored.\r\nObservation.bodySite        Kraft je Extremität und Pupillen: Konstante je Feld\r\nsubject, encounter          Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat\r\nid, fullUrl, Abschnitt      je Observation eine UUID, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt\r\nMehrfach belegbare Felder   je Antwort eine eigene Observation",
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
        "condition" : "item.where((linkId = 'ErsteMesswerteUndBefunde') or (linkId = 'AbschlussBefundeBT')).item.where((linkId = 'Bewusstsein1') or (linkId = 'NeurologischeAuffaelligkeiten1') or (linkId = 'EKGBefund1') or (linkId = 'Atmung1') or (linkId = 'Hautbefunde') or (linkId = 'Psyche1') or (linkId = 'NeurologischeAuffaelligkeitenSonstige1') or (linkId = 'ExtremitaetenbewegungArmRechts1') or (linkId = 'ExtremitaetenbewegungArmLinks1') or (linkId = 'ExtremitaetenbewegungBeinRechts1') or (linkId = 'ExtremitaetenbewegungBeinLinks1') or (linkId = 'HerzfrequenzRhythmisch1') or (linkId = 'Bewusstsein2')).answer.exists() or item.where(linkId = 'ErsteMesswerteUndBefunde').item.where((linkId = 'PupillenweiteRechts1') or (linkId = 'PupillenweiteLinks1')).answer.value.where((code = '01') or (code = '02') or (code = '03') or (code = '04') or (code = '-1') or (code = '99')).exists() or item.where(linkId = 'ErsteMesswerteUndBefunde').item.where((linkId = 'LichtreaktionRechts1') or (linkId = 'LichtreaktionLinks1')).answer.value.where((code = '00') or (code = '01') or (code = '02') or (code = '-1') or (code = '99')).exists() or item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'Pupillenweite1').answer.value.where(code = '04').exists() or (item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'Pupillenweite1').answer.value.where((code = '01') or (code = '02') or (code = '03') or (code = '-1') or (code = '99')).exists() and (item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'PupillenweiteRechts1').answer.empty() or item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'PupillenweiteLinks1').answer.empty())) or (item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'Lichtreaktion1').answer.value.where((code = '00') or (code = '01') or (code = '02') or (code = '-1') or (code = '99')).exists() and (item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'LichtreaktionRechts1').answer.empty() or item.where(linkId = 'ErsteMesswerteUndBefunde').item.where(linkId = 'LichtreaktionLinks1').answer.empty()))"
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
          "name" : "feld5107",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'PupillenweiteRechts1'"
          }],
          "rule" : [{
            "name" : "weite5107",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "(value.code = '01') or (value.code = '02') or (value.code = '03') or (value.code = '-1') or (value.code = '99')"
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
              "name" : "auge",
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
                  "valueString" : "52378001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of right eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenweite",
                "variable" : ["antwort", "obs"]
              }]
            }]
          },
          {
            "name" : "form5107",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "value.code = '04'"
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
              "name" : "auge",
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
                  "valueString" : "52378001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of right eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenform",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Pupillen (5092, 5093, 5107 bis 5110). Die Felder je Seite führen. Die Angabe für beide Augen gilt für ein Auge nur,\r\nwenn sein Feld je Seite leer ist. Vorbild der Zielprofile sind die Pupillenprofile der MII.\r\nPupillenweite rechts (5107)"
        },
        {
          "name" : "feld5108",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'PupillenweiteLinks1'"
          }],
          "rule" : [{
            "name" : "weite5108",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "(value.code = '01') or (value.code = '02') or (value.code = '03') or (value.code = '-1') or (value.code = '99')"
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
              "name" : "auge",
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
                  "valueString" : "16089004"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of left eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenweite",
                "variable" : ["antwort", "obs"]
              }]
            }]
          },
          {
            "name" : "form5108",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "value.code = '04'"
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
              "name" : "auge",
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
                  "valueString" : "16089004"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of left eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenform",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Pupillenweite links (5108)"
        },
        {
          "name" : "feld5109",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'LichtreaktionRechts1'"
          }],
          "rule" : [{
            "name" : "reaktion5109",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "(value.code = '00') or (value.code = '01') or (value.code = '02') or (value.code = '-1') or (value.code = '99')"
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
              "name" : "auge",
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
                  "valueString" : "52378001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of right eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Lichtreaktion",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Lichtreaktion rechts (5109)"
        },
        {
          "name" : "feld5110",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'LichtreaktionLinks1'"
          }],
          "rule" : [{
            "name" : "reaktion5110",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "(value.code = '00') or (value.code = '01') or (value.code = '02') or (value.code = '-1') or (value.code = '99')"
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
              "name" : "auge",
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
                  "valueString" : "16089004"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of left eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Lichtreaktion",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Lichtreaktion links (5110)"
        },
        {
          "name" : "feld5092",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Pupillenweite1'"
          }],
          "rule" : [{
            "name" : "weite5092rechts",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "((value.code = '01') or (value.code = '02') or (value.code = '03') or (value.code = '-1') or (value.code = '99')) and %gruppe.item.where(linkId = 'PupillenweiteRechts1').answer.empty()"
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
              "name" : "auge",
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
                  "valueString" : "52378001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of right eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenweite",
                "variable" : ["antwort", "obs"]
              }]
            }]
          },
          {
            "name" : "weite5092links",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "((value.code = '01') or (value.code = '02') or (value.code = '03') or (value.code = '-1') or (value.code = '99')) and %gruppe.item.where(linkId = 'PupillenweiteLinks1').answer.empty()"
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
              "name" : "auge",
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
                  "valueString" : "16089004"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of left eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillenweite",
                "variable" : ["antwort", "obs"]
              }]
            }]
          },
          {
            "name" : "symmetrie5092",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "value.code = '04'"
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
              "name" : "auge",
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
                  "valueString" : "67019001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of both eyes"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Pupillensymmetrie",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Pupillenweite ohne Seitenangabe (5092)"
        },
        {
          "name" : "feld5093",
          "source" : [{
            "context" : "gruppe",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Lichtreaktion1'"
          }],
          "rule" : [{
            "name" : "reaktion5093rechts",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "((value.code = '00') or (value.code = '01') or (value.code = '02') or (value.code = '-1') or (value.code = '99')) and %gruppe.item.where(linkId = 'LichtreaktionRechts1').answer.empty()"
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
              "name" : "auge",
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
                  "valueString" : "52378001"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of right eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Lichtreaktion",
                "variable" : ["antwort", "obs"]
              }]
            }]
          },
          {
            "name" : "reaktion5093links",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "variable" : "antwort",
              "condition" : "((value.code = '00') or (value.code = '01') or (value.code = '02') or (value.code = '-1') or (value.code = '99')) and %gruppe.item.where(linkId = 'LichtreaktionLinks1').answer.empty()"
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
              "name" : "auge",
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
                  "valueString" : "16089004"
                }]
              },
              {
                "context" : "c",
                "contextType" : "variable",
                "element" : "display",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "Structure of pupil of left eye"
                }]
              }]
            },
            {
              "name" : "befund",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Lichtreaktion",
                "variable" : ["antwort", "obs"]
              }]
            }]
          }],
          "documentation" : "Lichtreaktion ohne Seitenangabe (5093)"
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
      "documentation" : "Abschnitt Befunde (LOINC 29545-1). Er entsteht nur, wenn aus den Antworten mindestens eine Observation entsteht.\r\nPupillenwerte ohne Abbildung allein erzeugen deshalb keinen Abschnitt."
    },
    {
      "name" : "meldungenPupillen",
      "source" : [{
        "context" : "qr",
        "element" : "item",
        "variable" : "gruppe",
        "condition" : "linkId = 'ErsteMesswerteUndBefunde'"
      }],
      "rule" : [{
        "name" : "meldungenPupillenweiteRechts1",
        "source" : [{
          "context" : "gruppe",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'PupillenweiteRechts1'"
        }],
        "rule" : [{
          "name" : "keine5107",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '00'",
            "logMessage" : "'Pupillenweite je Seite (5107): Der Wert 00 (keine) hat keine Abbildung und wird nicht übernommen.'"
          }]
        }]
      },
      {
        "name" : "meldungenPupillenweiteLinks1",
        "source" : [{
          "context" : "gruppe",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'PupillenweiteLinks1'"
        }],
        "rule" : [{
          "name" : "keine5108",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '00'",
            "logMessage" : "'Pupillenweite je Seite (5108): Der Wert 00 (keine) hat keine Abbildung und wird nicht übernommen.'"
          }]
        }]
      },
      {
        "name" : "meldungenPupillenweite1",
        "source" : [{
          "context" : "gruppe",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'Pupillenweite1'"
        }],
        "rule" : [{
          "name" : "widerspruch5092",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "((value.code = '01') and %gruppe.item.where((linkId = 'PupillenweiteRechts1') or (linkId = 'PupillenweiteLinks1')).answer.value.where((code = '02') or (code = '03')).exists()) or ((value.code = '02') and %gruppe.item.where((linkId = 'PupillenweiteRechts1') or (linkId = 'PupillenweiteLinks1')).answer.value.where((code = '01') or (code = '03')).exists()) or ((value.code = '03') and %gruppe.item.where((linkId = 'PupillenweiteRechts1') or (linkId = 'PupillenweiteLinks1')).answer.value.where((code = '01') or (code = '02')).exists())",
            "logMessage" : "'Pupillenweite (5092, 5107, 5108): Die Angabe für beide Augen und ein Feld je Seite widersprechen sich. Es gilt das Feld je Seite.'"
          }]
        },
        {
          "name" : "entrundet5092",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '05'",
            "logMessage" : "'Pupillenweite (5092): Der Wert 05 (entrundet) nennt keine Seite und wird nicht übernommen.'"
          }]
        },
        {
          "name" : "sonstige5092",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '98'",
            "logMessage" : "'Pupillenweite (5092): Der Wert 98 (Sonstige) hat keine Abbildung und wird nicht übernommen.'"
          }]
        }]
      },
      {
        "name" : "meldungenLichtreaktion1",
        "source" : [{
          "context" : "gruppe",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'Lichtreaktion1'"
        }],
        "rule" : [{
          "name" : "widerspruch5093",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "((value.code = '00') and %gruppe.item.where((linkId = 'LichtreaktionRechts1') or (linkId = 'LichtreaktionLinks1')).answer.value.where((code = '00') or (code = '01')).exists()) or ((value.code = '01') and %gruppe.item.where((linkId = 'LichtreaktionRechts1') or (linkId = 'LichtreaktionLinks1')).answer.value.where((code = '00') or (code = '02')).exists()) or ((value.code = '02') and %gruppe.item.where((linkId = 'LichtreaktionRechts1') or (linkId = 'LichtreaktionLinks1')).answer.value.where((code = '01') or (code = '02')).exists())",
            "logMessage" : "'Lichtreaktion (5093, 5109, 5110): Die Angabe für beide Augen und ein Feld je Seite widersprechen sich. Es gilt das Feld je Seite.'"
          }]
        },
        {
          "name" : "seitendifferenz5093",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '03'",
            "logMessage" : "'Lichtreaktion (5093): Der Wert 03 (Seitendifferenz) hat keine Abbildung und wird nicht übernommen.'"
          }]
        },
        {
          "name" : "sonstige5093",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort",
            "condition" : "value.code = '98'",
            "logMessage" : "'Lichtreaktion (5093): Der Wert 98 (Sonstige) hat keine Abbildung und wird nicht übernommen.'"
          }]
        }]
      }],
      "documentation" : "Meldungen zu den Pupillen. Sie stehen außerhalb des Abschnitts, damit sie auch dann erscheinen, wenn kein Abschnitt entsteht."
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
  },
  {
    "name" : "Pupillenweite",
    "typeMode" : "none",
    "documentation" : "Pupillenweite: ConceptMaps aktin-cm-prae-pupillenweite-seite (Felder je Seite) und aktin-cm-prae-pupillenweite (beide Augen)",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"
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
          "valueString" : "363953003"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Size of pupil (observable entity)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupillenweite"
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
        "name" : "snomedSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "snomedBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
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
        "name" : "grundSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "grundBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Lichtreaktion",
    "typeMode" : "none",
    "documentation" : "Lichtreaktion: ConceptMaps aktin-cm-prae-lichtreaktion-seite und aktin-cm-prae-lichtreaktion, Ziel sind LOINC-Antwortcodes",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"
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
          "valueString" : "45832002"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupil afferent light reaction"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupillenreaktion"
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
        "name" : "loincSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "loincBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion"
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
        "name" : "grundSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "grundBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Pupillensymmetrie",
    "typeMode" : "none",
    "documentation" : "Pupillensymmetrie: Wert „Anisokorie“ der Angabe für beide Augen, über aktin-cm-prae-pupillenweite",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-pupillensymmetrie"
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
          "valueString" : "301942005"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Finding of proportion of pupil (finding)"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupillensymmetrie"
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
        "name" : "snomedSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "snomedBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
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
        "name" : "grundSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "grundBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Pupillenform",
    "typeMode" : "none",
    "documentation" : "Pupillenform: Wert „entrundet“ der Felder je Seite, über aktin-cm-prae-pupillenweite-seite (LOINC-Antwortcode)",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-pupillenform"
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
          "valueString" : "363954009"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "display",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupil shape"
        }]
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "text",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "Pupillenform"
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
        "name" : "snomedSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "snomedBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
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
        "name" : "grundSeite",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      },
      {
        "name" : "grundBeide",
        "source" : [{
          "context" : "wertcode",
          "condition" : "system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite'"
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
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }]
    }]
  }]
}

```
