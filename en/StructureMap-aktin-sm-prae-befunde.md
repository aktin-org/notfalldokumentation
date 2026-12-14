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
  "date" : "2026-12-14T20:37:02+00:00",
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
  "description" : "Modul Befunde: kodierte Befunde des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Befunde, bisher die Bewusstseinslage",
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
    "name" : "AbschnittBefunde",
    "typeMode" : "none",
    "documentation" : "Quelle: QuestionnaireResponse zum Questionnaire\r\nhttp://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll\r\nZiel:   je Antwort eine Observation nach aktin-pr-prae-bewusstseinslage\r\nAufruf: aus dem Hauptskript aktin-sm-prae-episodenzusammenfassung. Das Modul hat keinen eigenen Einstieg.\r\nEs bekommt das Bundle, die Composition und die Verweise auf Person und Einsatz.\r\nEs legt seinen Abschnitt der Composition selbst an, sobald die QuestionnaireResponse Angaben dafür enthält.\r\nWeitere kodierte Befunde (EKG, Haut, Atmung und andere) kommen als Regeln dieses Moduls hinzu.\r\nWoher kommt was (Bewusstseinslage):\r\nWO (Anker ist die linkId)   Erstbefund:      Gruppe 5074, Feld 5075 (Bewusstsein1), Zeitpunkt 5095\r\nAbschlussbefund: Gruppe 5206, Feld 5207 (Bewusstsein2), Zeitpunkt 5222\r\nObservation.code            Konstante des Moduls: SNOMED CT 6942003 Level of consciousness\r\nObservation.category        Konstante exam, dazu erstbefund oder abschlussbefund je nach Gruppe\r\nObservation.value[x]        Antwort, übersetzt mit ConceptMap aktin-cm-prae-bewusstseinslage (SNOMED CT).\r\nDer Code der Spezifikation bleibt als weiteres Coding erhalten.\r\nObservation.dataAbsentReason  Sonderwerte der Werteliste: -1 = nicht untersucht, 99 = nicht beurteilbar,\r\nüber die zweite Gruppe derselben ConceptMap. Dann entfällt value[x].\r\nObservation.effective[x]    Antwort auf das Zeitpunktfeld derselben Gruppe, falls vorhanden\r\nsubject, encounter          Verweise auf die Person und den Einsatz, die das Hauptskript angelegt hat\r\nid, fullUrl, Abschnitt      je Observation eine UUID, fullUrl urn:uuid:<id>, derselbe Verweis im Abschnitt",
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
      "mode" : "target"
    },
    {
      "name" : "einsatz",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "abschnitt",
      "source" : [{
        "context" : "qr",
        "condition" : "item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5074') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5206')).item.where((linkId = '2.16.840.1.113883.2.6.60.9.2.5075') or (linkId = '2.16.840.1.113883.2.6.60.9.2.5207')).answer.exists()"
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
        "name" : "erstbefund",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "befunde",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5074'"
        }],
        "rule" : [{
          "name" : "feld",
          "source" : [{
            "context" : "befunde",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5075'"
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
              "name" : "befundzeitpunkt",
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
                  "valueString" : "erstbefund"
                }]
              }]
            },
            {
              "name" : "zeitFeld",
              "source" : [{
                "context" : "befunde",
                "element" : "item",
                "variable" : "zeitFeld",
                "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5095'"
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
              "name" : "befundFuellen",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Bewusstseinslage",
                "variable" : ["antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        }],
        "documentation" : "Erstbefund: Gruppe 5074, Feld 5075, Zeitpunkt 5095"
      },
      {
        "name" : "abschlussbefund",
        "source" : [{
          "context" : "qr",
          "element" : "item",
          "variable" : "befunde",
          "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5206'"
        }],
        "rule" : [{
          "name" : "feld",
          "source" : [{
            "context" : "befunde",
            "element" : "item",
            "variable" : "feld",
            "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5207'"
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
              "name" : "befundzeitpunkt",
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
              "name" : "zeitFeld",
              "source" : [{
                "context" : "befunde",
                "element" : "item",
                "variable" : "zeitFeld",
                "condition" : "linkId = '2.16.840.1.113883.2.6.60.9.2.5222'"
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
              "name" : "befundFuellen",
              "source" : [{
                "context" : "antwort"
              }],
              "dependent" : [{
                "name" : "Bewusstseinslage",
                "variable" : ["antwort", "obs", "patient", "einsatz"]
              }]
            }]
          }]
        }],
        "documentation" : "Abschlussbefund bei Übergabe: Gruppe 5206, Feld 5207, Zeitpunkt 5222"
      }],
      "documentation" : "Abschnitt Befunde (LOINC 29545-1). Er entsteht nur, wenn eines der Felder dieses Moduls eine Antwort hat."
    }]
  },
  {
    "name" : "Bewusstseinslage",
    "typeMode" : "none",
    "input" : [{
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
      "mode" : "target"
    },
    {
      "name" : "einsatz",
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
      }],
      "documentation" : "Der Code der Beobachtung ist eine Konstante des Moduls. Das Profil legt denselben Code fest."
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
      }],
      "documentation" : "Verweise auf die im selben Lauf angelegten Ressourcen"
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
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "wertcode"
          }]
        }]
      }],
      "documentation" : "Regulärer Wert: SNOMED CT aus der ConceptMap, der Code der Spezifikation bleibt daneben stehen"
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
      }],
      "documentation" : "Sonderwert: kein Wert, stattdessen dataAbsentReason aus der zweiten Gruppe der ConceptMap"
    }]
  }]
}

```
