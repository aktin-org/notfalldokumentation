# aktin-sm-prae-verdachtsdiagnosen - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-verdachtsdiagnosen 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-verdachtsdiagnosen",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-verdachtsdiagnosen",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-verdachtsdiagnosen",
  "status" : "draft",
  "date" : "2026-12-23T15:05:07+00:00",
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
  "description" : "Modul Verdachtsdiagnosen: je Verdachtsdiagnose des Notfalleinsatzes eine Condition im Abschnitt Verdachtsdiagnosen",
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
    "url" : "http://hl7.org/fhir/StructureDefinition/Condition",
    "mode" : "target",
    "alias" : "Condition"
  }],
  "import" : ["http://aktin.org/fhir/StructureMap/aktin-sm-prae-bausteine"],
  "group" : [{
    "name" : "AbschnittVerdachtsdiagnosen",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Condition nach aktin-pr-prae-verdachtsdiagnose\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nWoher kommt was:\r\nWO (Anker ist die linkId)     Gruppe 5130, Feld 5131 (Verdachtsdiagnosen), mehrfach belegbar\r\nCondition.code                Antwort als Coding der Spezifikation ohne Anzeigenamen, der Anzeigename der Antwort als Text.\r\nDie ConceptMap aktin-cm-prae-verdachtsdiagnosen (unter fachlichem Review) wird noch nicht angewendet.\r\nCondition.severity            nur bei den Codes 2001 bis 2914 (Region mit Schweregrad), über die ConceptMap\r\naktin-cm-prae-verdachtsdiagnosen-schweregrad. Die übrigen Codes haben keinen Schweregrad.\r\nCondition.verificationStatus  Konstante provisional\r\nCondition.recordedDate        Zeitpunkt Erstbefund (Gruppe 5074, Feld 5095). Fehlt er, gilt QuestionnaireResponse.authored.\r\nCondition.onset[x]            Zeitpunkt Symptombeginn (Gruppe 5037, Feld 5040), nur an der ersten Verdachtsdiagnose\r\nExtensions                    Symptombeginn gesichert oder geschätzt (5041) und länger als 24 Stunden (5039),\r\nebenfalls nur an der ersten Verdachtsdiagnose\r\nsubject, encounter            Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat",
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
        "condition" : "item.where(linkId = 'Diagnosen').item.where(linkId = 'Diagnose').answer.exists()"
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
            "valueString" : "Verdachtsdiagnosen"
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
            "valueString" : "67666-8"
          }]
        },
        {
          "context" : "c",
          "contextType" : "variable",
          "element" : "display",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "EMS situation Narrative NEMSIS"
          }]
        },
        {
          "context" : "code",
          "contextType" : "variable",
          "element" : "text",
          "transform" : "copy",
          "parameter" : [{
            "valueString" : "Verdachtsdiagnosen"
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
            "valueString" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verdachtsdiagnosen: siehe die strukturierten Einträge dieses Abschnitts.</div>"
          }]
        }]
      },
      {
        "name" : "diagnosen",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "diagnosen",
          "condition" : "linkId = 'Diagnosen'"
        }],
        "rule" : [{
          "name" : "feld",
          "source" : [{
            "context" : "diagnosen",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = 'Diagnose'"
          }],
          "rule" : [{
            "name" : "ersteDiagnose",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "listMode" : "first",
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
              "variable" : "diagnose",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Condition"
              }]
            },
            {
              "context" : "diagnose",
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
              "name" : "diagnose",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Verdachtsdiagnose",
                "variable" : ["qr", "antwort", "diagnose", "patient", "einsatz"]
              }]
            },
            {
              "name" : "symptombeginn",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Symptombeginn",
                "variable" : ["qr", "diagnose"]
              }]
            }],
            "documentation" : "Die erste Verdachtsdiagnose trägt den Symptombeginn."
          },
          {
            "name" : "weitereDiagnose",
            "source" : [{
              "context" : "feld",
              "element" : "answer",
              "listMode" : "not_first",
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
              "variable" : "diagnose",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Condition"
              }]
            },
            {
              "context" : "diagnose",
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
              "name" : "diagnose",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Verdachtsdiagnose",
                "variable" : ["qr", "antwort", "diagnose", "patient", "einsatz"]
              }]
            }]
          }]
        }]
      }],
      "documentation" : "Abschnitt Verdachtsdiagnosen (LOINC 67666-8). Er entsteht nur, wenn das Feld 5131 eine Antwort hat."
    }]
  },
  {
    "name" : "Verdachtsdiagnose",
    "typeMode" : "none",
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
      "name" : "diagnose",
      "type" : "Condition",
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
        "context" : "diagnose",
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
          "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-verdachtsdiagnose"
        }]
      }]
    },
    {
      "name" : "status",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "diagnose",
        "contextType" : "variable",
        "element" : "verificationStatus",
        "variable" : "status"
      },
      {
        "context" : "status",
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
          "valueString" : "http://terminology.hl7.org/CodeSystem/condition-ver-status"
        }]
      },
      {
        "context" : "c",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "provisional"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode"
      }],
      "target" : [{
        "context" : "diagnose",
        "contextType" : "variable",
        "element" : "code",
        "variable" : "code"
      },
      {
        "context" : "code",
        "contextType" : "variable",
        "element" : "coding",
        "variable" : "c"
      }],
      "rule" : [{
        "name" : "codeDerSpezifikation",
        "source" : [{
          "context" : "wertcode"
        }],
        "dependent" : [{
          "name" : "CodingOhneAnzeige",
          "variable" : ["wertcode", "c"]
        }]
      },
      {
        "name" : "text",
        "source" : [{
          "context" : "wertcode",
          "element" : "display",
          "variable" : "anzeige"
        }],
        "target" : [{
          "context" : "code",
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
      "name" : "schweregradQuelle",
      "source" : [{
        "context" : "antwort",
        "type" : "Coding",
        "element" : "value",
        "variable" : "wertcode"
      }],
      "rule" : [{
        "name" : "schweregrad",
        "source" : [{
          "context" : "wertcode",
          "condition" : "code.startsWith('2')"
        }],
        "target" : [{
          "context" : "diagnose",
          "contextType" : "variable",
          "element" : "severity",
          "variable" : "schwere"
        },
        {
          "context" : "schwere",
          "contextType" : "variable",
          "element" : "coding",
          "transform" : "translate",
          "parameter" : [{
            "valueId" : "wertcode"
          },
          {
            "valueString" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-verdachtsdiagnosen-schweregrad"
          },
          {
            "valueString" : "Coding"
          }]
        }]
      }],
      "documentation" : "Schweregrad: Die Codes 2001 bis 2914 verbinden eine Region mit einem Schweregrad. Nur sie stehen in der ConceptMap."
    },
    {
      "name" : "patient",
      "source" : [{
        "context" : "antwort"
      }],
      "target" : [{
        "context" : "diagnose",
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
        "context" : "diagnose",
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
            "name" : "erstbefund",
            "source" : [{
              "context" : "zeitAntwort",
              "element" : "value",
              "variable" : "zeit"
            }],
            "target" : [{
              "context" : "diagnose",
              "contextType" : "variable",
              "element" : "recordedDate",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "zeit"
              }]
            }]
          }]
        }]
      }],
      "documentation" : "recordedDate: Zeitpunkt Erstbefund (5095), ersatzweise der Zeitpunkt der Dokumentation"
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
          "context" : "diagnose",
          "contextType" : "variable",
          "element" : "recordedDate",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "authored"
          }]
        }]
      }]
    }]
  },
  {
    "name" : "Symptombeginn",
    "typeMode" : "none",
    "documentation" : "Symptombeginn aus den Zeiten des Einsatzablaufs (Gruppe 5037)",
    "input" : [{
      "name" : "qr",
      "type" : "QuestionnaireResponse",
      "mode" : "source"
    },
    {
      "name" : "diagnose",
      "type" : "Condition",
      "mode" : "target"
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
        "name" : "symptombeginnFeld",
        "source" : [{
          "context" : "zeiten",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'Symptombeginn'"
        }],
        "rule" : [{
          "name" : "symptombeginnAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "symptombeginn",
            "source" : [{
              "context" : "antwort",
              "element" : "value",
              "variable" : "beginn"
            }],
            "target" : [{
              "context" : "diagnose",
              "contextType" : "variable",
              "element" : "onset",
              "transform" : "copy",
              "parameter" : [{
                "valueId" : "beginn"
              }]
            }]
          }]
        }]
      },
      {
        "name" : "sicherheitFeld",
        "source" : [{
          "context" : "zeiten",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'SymptombeginnGesichert'"
        }],
        "rule" : [{
          "name" : "sicherheitAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "sicherheit",
            "source" : [{
              "context" : "antwort",
              "type" : "Coding",
              "element" : "value",
              "variable" : "wertcode"
            }],
            "target" : [{
              "context" : "diagnose",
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
                "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-sicherheit"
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
          }]
        }]
      },
      {
        "name" : "vor24hFeld",
        "source" : [{
          "context" : "zeiten",
          "element" : "item",
          "variable" : "feld",
          "condition" : "linkId = 'SymptombeginnVor24h'"
        }],
        "rule" : [{
          "name" : "vor24hAntwort",
          "source" : [{
            "context" : "feld",
            "element" : "answer",
            "variable" : "antwort"
          }],
          "rule" : [{
            "name" : "vor24h",
            "source" : [{
              "context" : "antwort",
              "type" : "Coding",
              "element" : "value",
              "variable" : "wertcode"
            }],
            "target" : [{
              "context" : "diagnose",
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
                "valueString" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-symptombeginn-vor-24h"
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
          }]
        }]
      }]
    }]
  }]
}

```
