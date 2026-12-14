# Erfassung Notfalleinsatzprotokoll 7.1 - AKTIN Notfalldokumentation v2.0.0

## Questionnaire: Erfassung Notfalleinsatzprotokoll (DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1) 

*  [Baumansicht](#tabs-tree) 
*  [Beispielanzeige](#tabs-sample) 
*  [Formularlogik](#tabs-logic) 

### Diesen Fragebogen testen

### Antworten zu diesem Fragebogen

* [Auszug einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll mit den Angaben, aus denen die präklinische Episodenzusammenfassung aktin-beispiel-prae-storyboard2 entsteht. Der Auszug enthält nicht alle Pflichtfelder des Questionnaire und trägt deshalb den Status in-progress.](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md)



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "aktin-qq-erfassung-notfalleinsatzprotokoll",
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.24.1"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_Erfassung_Notfalleinsatzprotokoll",
  "title" : "Erfassung Notfalleinsatzprotokoll (DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1)",
  "status" : "draft",
  "experimental" : false,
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
  "description" : "Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Datensatz: DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Abgeleitet aus der ART-DECOR-Transaktion „Erfassung Notfalleinsatzprotokoll“ (2.16.840.1.113883.2.6.60.9.4.13).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "item" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5001",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Strukturdaten",
      "display" : "Strukturdaten"
    }],
    "text" : "Strukturdaten",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5002",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Protokolltyp",
        "display" : "Protokolltyp (NA/RD)"
      }],
      "text" : "Protokolltyp (NA/RD)",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-protokolltyp"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5003",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Standortkennung",
        "display" : "Standort Rettungsmittel (AGS)"
      }],
      "text" : "Standort Rettungsmittel (AGS)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5003-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5004",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ProjektID",
        "display" : "Projekt-ID"
      }],
      "text" : "Projekt-ID",
      "type" : "string",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5005",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Leitstelle",
        "display" : "Heimatleitstelle"
      }],
      "text" : "Heimatleitstelle",
      "type" : "string",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5006",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Softwarekennung",
        "display" : "Dokumentationssoftware und Version"
      }],
      "text" : "Dokumentationssoftware und Version",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5007",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EinsatzNr",
        "display" : "Einsatznummer"
      }],
      "text" : "Einsatznummer",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5008",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PatNr",
        "display" : "Patientennummer"
      }],
      "text" : "Patientennummer",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5009",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AuftrNr",
        "display" : "Auftragsnummer"
      }],
      "text" : "Auftragsnummer",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5010",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "RettungstechnischeDaten",
      "display" : "Rettungstechnische Daten"
    }],
    "text" : "Rettungstechnische Daten",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5011",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Primaerschluessel",
        "display" : "Primärschlüssel (Auftragsnummer Leitstelle)"
      }],
      "text" : "Primärschlüssel (Auftragsnummer Leitstelle)",
      "type" : "string",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5012",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EinsatzArt",
        "display" : "Einsatzart"
      }],
      "text" : "Einsatzart",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-einsatzart"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5013",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Gemeindeschluessel",
        "display" : "Gemeindeschlüssel Einsatzort"
      }],
      "text" : "Gemeindeschlüssel Einsatzort",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5013-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999998 = Einsatzort im Ausland; 99999999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5014",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Postleitzahl",
        "display" : "Postleitzahl Einsatzort"
      }],
      "text" : "Postleitzahl Einsatzort",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5014-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5015",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GeoEinsatzort",
        "display" : "Geokoordinaten Einsatzort"
      }],
      "text" : "Geokoordinaten Einsatzort",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5016",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EinsatzortTyp",
        "display" : "Art des Einsatzortes"
      }],
      "text" : "Art des Einsatzortes",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beschreibung-des-einsatzortes"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5017",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "RDTransport",
        "display" : "Transportierendes Rettungsmittel"
      }],
      "text" : "Transportierendes Rettungsmittel",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-rettungsdienstlicher-transport"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5018",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AerztlBegleit",
        "display" : "Ärztliche Transportbegleitung"
      }],
      "text" : "Ärztliche Transportbegleitung",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-aerztliche-transportbegleitung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5019",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NotarztNachgefordert",
        "display" : "Notarzt nachgefordert"
      }],
      "text" : "Notarzt nachgefordert",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5020",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "TNANachgefordert",
        "display" : "Telenotarzt nachgefordert"
      }],
      "text" : "Telenotarzt nachgefordert",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5021",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KeinTranspMitPat",
        "display" : "Kein Transport trotz Patientenkontakt"
      }],
      "text" : "Kein Transport trotz Patientenkontakt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5022",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KeinTranspOhnePat",
        "display" : "Kein Transport ohne Patientenkontakt"
      }],
      "text" : "Kein Transport ohne Patientenkontakt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5023",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DokRM",
        "display" : "Dokumentierendes Rettungsmittel"
      }],
      "text" : "Dokumentierendes Rettungsmittel",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-typ-des-dokumentierenden-rettungsmittels"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5024",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeteilRM",
        "display" : "Beteiligte Rettungsmittel"
      }],
      "text" : "Beteiligte Rettungsmittel",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5025",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AerztlQualifikation",
        "display" : "Ärztliche Qualifikation"
      }],
      "text" : "Ärztliche Qualifikation",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5026",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "StatusPersonal",
        "display" : "Qualifikation Personal"
      }],
      "text" : "Qualifikation Personal",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-status-des-personals"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5027",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EinsatzOrtName",
        "display" : "Einsatzort (Ort)"
      }],
      "text" : "Einsatzort (Ort)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5028",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EinsatzStrasseName",
        "display" : "Einsatzort (Straße)"
      }],
      "text" : "Einsatzort (Straße)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 100
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5029",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KollapsBeobachtet",
        "display" : "Kollaps beobachtet"
      }],
      "text" : "Kollaps beobachtet",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5030",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AnkunftVorRettungsdienst",
        "display" : "Notarzt vor Rettungsdienst eingetroffen"
      }],
      "text" : "Notarzt vor Rettungsdienst eingetroffen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5031",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NotarztName",
        "display" : "Name Notärztin oder Notarzt"
      }],
      "text" : "Name Notärztin oder Notarzt",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 100
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5032",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AssistenzName",
        "display" : "Name Assistenz"
      }],
      "text" : "Name Assistenz",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 100
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5033",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "TeamName",
        "display" : "Weitere Teammitglieder"
      }],
      "text" : "Weitere Teammitglieder",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 100
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5034",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "RufnameFahrzeug",
        "display" : "Funkrufname Fahrzeug"
      }],
      "text" : "Funkrufname Fahrzeug",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5035",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "FehleinsatzGrund",
        "display" : "Grund Fehleinsatz"
      }],
      "text" : "Grund Fehleinsatz",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-fehleinsatz"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5036",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Dokumentierend",
        "display" : "Dokumentierende Person"
      }],
      "text" : "Dokumentierende Person",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 100
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5037",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "ZeitenEinsatzablauf",
      "display" : "Zeiten Einsatzablauf"
    }],
    "text" : "Zeiten Einsatzablauf",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5038",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Einsatzdatum",
        "display" : "Einsatzdatum"
      }],
      "text" : "Einsatzdatum",
      "type" : "date",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5039",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SymptombeginnVor24h",
        "display" : "Symptombeginn länger als 24 h"
      }],
      "text" : "Symptombeginn länger als 24 h",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unbekannt-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5040",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Symptombeginn",
        "display" : "Zeitpunkt Symptombeginn"
      }],
      "text" : "Zeitpunkt Symptombeginn",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5041",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SymptombeginnGesichert",
        "display" : "Symptombeginn gesichert oder geschätzt"
      }],
      "text" : "Symptombeginn gesichert oder geschätzt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5042",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitNotfallmeldung",
        "display" : "Eingang Notruf"
      }],
      "text" : "Eingang Notruf",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5043",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitAlarm",
        "display" : "Alarmierung"
      }],
      "text" : "Alarmierung",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5044",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitAusruecken",
        "display" : "Ausrücken (Status 3)"
      }],
      "text" : "Ausrücken (Status 3)",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5045",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitAnkunftEinsatzort",
        "display" : "Ankunft Einsatzort (Status 4)"
      }],
      "text" : "Ankunft Einsatzort (Status 4)",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5046",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitAnkunftPatientPatientenkontakt",
        "display" : "Ankunft beim Patienten"
      }],
      "text" : "Ankunft beim Patienten",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5047",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitTransportbeginn",
        "display" : "Transportbeginn (Status 7)"
      }],
      "text" : "Transportbeginn (Status 7)",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5048",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitEintreffenTransportziel",
        "display" : "Ankunft Transportziel (Status 8)"
      }],
      "text" : "Ankunft Transportziel (Status 8)",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5049",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitUebergabePatient",
        "display" : "Patientenübergabe"
      }],
      "text" : "Patientenübergabe",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5050",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitEinsatzende",
        "display" : "Einsatzende"
      }],
      "text" : "Einsatzende",
      "type" : "dateTime",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5051",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Patientendaten",
      "display" : "Patientendaten"
    }],
    "text" : "Patientendaten",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "a"
        }
      },
      {
        "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-minQuantity",
        "valueQuantity" : {
          "value" : 0,
          "system" : "http://unitsofmeasure.org",
          "code" : "a"
        }
      },
      {
        "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-maxQuantity",
        "valueQuantity" : {
          "value" : 125,
          "system" : "http://unitsofmeasure.org",
          "code" : "a"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5052",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Alter",
        "display" : "Alter"
      }],
      "text" : "Alter",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5053",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ValiditaetAlter",
        "display" : "Alter gesichert oder geschätzt"
      }],
      "text" : "Alter gesichert oder geschätzt",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-gesichert-geschaetzt"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5054",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Geschlecht",
        "display" : "Geschlecht"
      }],
      "text" : "Geschlecht",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-geschlecht-des-patienten"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5055",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PatName",
        "display" : "Nachname"
      }],
      "text" : "Nachname",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5056",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PatPseudonym",
        "display" : "Pseudonym verwendet"
      }],
      "text" : "Pseudonym verwendet",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5057",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PatVorname",
        "display" : "Vorname"
      }],
      "text" : "Vorname",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5058",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PatGebDat",
        "display" : "Geburtsdatum"
      }],
      "text" : "Geburtsdatum",
      "type" : "date",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5059",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GebDatGeschaetzt",
        "display" : "Geburtsdatum geschätzt"
      }],
      "text" : "Geburtsdatum geschätzt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5060",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Strasse",
        "display" : "Wohnadresse Straße"
      }],
      "text" : "Wohnadresse Straße",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 100
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5061",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Plz",
        "display" : "Wohnadresse Postleitzahl"
      }],
      "text" : "Wohnadresse Postleitzahl",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 10
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5062",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Ort",
        "display" : "Wohnadresse Ort"
      }],
      "text" : "Wohnadresse Ort",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5063",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Kasse",
        "display" : "Krankenkasse"
      }],
      "text" : "Krankenkasse",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 50
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5064",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KasseNr",
        "display" : "Kassennummer"
      }],
      "text" : "Kassennummer",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5065",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VersNr",
        "display" : "Versichertennummer"
      }],
      "text" : "Versichertennummer",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5066",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Notfallgeschehen",
        "display" : "Notfallgeschehen und Anamnese"
      }],
      "text" : "Notfallgeschehen und Anamnese",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 2000
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5067",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BMIunter40",
        "display" : "BMI unter 40"
      }],
      "text" : "BMI unter 40",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5068",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Versorgungssituation",
        "display" : "Versorgungssituation vor dem Notfall"
      }],
      "text" : "Versorgungssituation vor dem Notfall",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-versorgungssituation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5069",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AntikoagulanzienVorEreignis",
        "display" : "Antikoagulation vor dem Notfall"
      }],
      "text" : "Antikoagulation vor dem Notfall",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-antikoagulanzien-vor-dem-notfallereignis"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5070",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Ersthelfermassnahmen",
        "display" : "Ersthelfermaßnahmen"
      }],
      "text" : "Ersthelfermaßnahmen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ersthelfermassnahmen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5071",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Dialysepflichtigkeit",
        "display" : "Dialysepflicht"
      }],
      "text" : "Dialysepflicht",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5072",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Infektiositaet",
        "display" : "Bekannte Infektiosität"
      }],
      "text" : "Bekannte Infektiosität",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5073",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VitalProblem",
        "display" : "Vitale Probleme (cABCDE)"
      }],
      "text" : "Vitale Probleme (cABCDE)",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-vitale-probleme-nach-abcde"
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5074",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "ErsteMesswerteUndBefunde",
      "display" : "Erste Messwerte und Befunde"
    }],
    "text" : "Erste Messwerte und Befunde",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5075",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Bewusstsein1",
        "display" : "Bewusstseinslage"
      }],
      "text" : "Bewusstseinslage",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5076",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GlasgowComaScale1",
        "display" : "GCS"
      }],
      "text" : "GCS",
      "type" : "integer",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5076-help",
        "text" : "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5077",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NeurologischeAuffaelligkeiten1",
        "display" : "Neurologische Auffälligkeiten"
      }],
      "text" : "Neurologische Auffälligkeiten",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5078",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SystolischerBlutdruck1",
        "display" : "Blutdruck systolisch"
      }],
      "text" : "Blutdruck systolisch",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5078-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5079",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EKGBefund1",
        "display" : "EKG-Befund"
      }],
      "text" : "EKG-Befund",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5080",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Herzfrequenz1",
        "display" : "Herzfrequenz"
      }],
      "text" : "Herzfrequenz",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5080-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5081",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Atemfrequenz1",
        "display" : "Atemfrequenz"
      }],
      "text" : "Atemfrequenz",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5081-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "%"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5082",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Sauerstoffsaettigung1",
        "display" : "Sauerstoffsättigung (SpO₂)"
      }],
      "text" : "Sauerstoffsättigung (SpO₂)",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5082-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "s"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5083",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Rekapillarisierungszeit",
        "display" : "Rekapillarisierungszeit"
      }],
      "text" : "Rekapillarisierungszeit",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5083-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 11 = größer 10 Sekunden",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5084",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Schmerzempfinden1",
        "display" : "Schmerz (NRS)"
      }],
      "text" : "Schmerz (NRS)",
      "type" : "integer",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5084-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5085",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Schmerzerleben",
        "display" : "Schmerz tolerabel"
      }],
      "text" : "Schmerz tolerabel",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-tolerabel-nicht-tolerabel"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mg/dL"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mmol/L"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces",
        "valueInteger" : 1
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5086",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Blutzuckerwert1",
        "display" : "Blutzucker"
      }],
      "text" : "Blutzucker",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5086-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5087",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BlutzuckerEinheit",
        "display" : "Einheit Blutzucker"
      }],
      "text" : "Einheit Blutzucker",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mg-dl-mmol-l"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "Cel"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces",
        "valueInteger" : 1
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5088",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Temperatur",
        "display" : "Körpertemperatur"
      }],
      "text" : "Körpertemperatur",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5088-help",
        "text" : "Sonderwerte: -1.0 = nicht gemessen; 99.9 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5089",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Atmung1",
        "display" : "Atmung (klinisch)"
      }],
      "text" : "Atmung (klinisch)",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5090",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Hautbefunde",
        "display" : "Hautbefund"
      }],
      "text" : "Hautbefund",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-hautbefunde"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5091",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Psyche1",
        "display" : "Psychischer Zustand"
      }],
      "text" : "Psychischer Zustand",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5092",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Pupillenweite1",
        "display" : "Pupillenweite"
      }],
      "text" : "Pupillenweite",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-pupillenweite"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5093",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Lichtreaktion1",
        "display" : "Lichtreaktion"
      }],
      "text" : "Lichtreaktion",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5094",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EtCO2Wert1",
        "display" : "etCO₂ unter Beatmung"
      }],
      "text" : "etCO₂ unter Beatmung",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5094-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5095",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitErsteWerte",
        "display" : "Zeitpunkt Erstbefund"
      }],
      "text" : "Zeitpunkt Erstbefund",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5096",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSAugenOeffnen1",
        "display" : "GCS Augenöffnen"
      }],
      "text" : "GCS Augenöffnen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-augen-oeffnen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5097",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSVerbaleReaktion1",
        "display" : "GCS verbale Reaktion"
      }],
      "text" : "GCS verbale Reaktion",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-verbale-reaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5098",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSMotorischArmRechts1",
        "display" : "GCS Motorik Arm rechts"
      }],
      "text" : "GCS Motorik Arm rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5099",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSMotorischArmLinks1",
        "display" : "GCS Motorik Arm links"
      }],
      "text" : "GCS Motorik Arm links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5100",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSMotorischBeinRechts1",
        "display" : "GCS Motorik Bein rechts"
      }],
      "text" : "GCS Motorik Bein rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5101",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSMotorischBeinLinks1",
        "display" : "GCS Motorik Bein links"
      }],
      "text" : "GCS Motorik Bein links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5102",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NeurologischeAuffaelligkeitenSonstige1",
        "display" : "Sonstige neurologische Auffälligkeiten"
      }],
      "text" : "Sonstige neurologische Auffälligkeiten",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5103",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungArmRechts1",
        "display" : "Kraft Arm rechts"
      }],
      "text" : "Kraft Arm rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5104",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungArmLinks1",
        "display" : "Kraft Arm links"
      }],
      "text" : "Kraft Arm links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5105",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungBeinRechts1",
        "display" : "Kraft Bein rechts"
      }],
      "text" : "Kraft Bein rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5106",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungBeinLinks1",
        "display" : "Kraft Bein links"
      }],
      "text" : "Kraft Bein links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5107",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PupillenweiteRechts1",
        "display" : "Pupillenweite rechts"
      }],
      "text" : "Pupillenweite rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5108",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PupillenweiteLinks1",
        "display" : "Pupillenweite links"
      }],
      "text" : "Pupillenweite links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5109",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LichtreaktionRechts1",
        "display" : "Lichtreaktion rechts"
      }],
      "text" : "Lichtreaktion rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5110",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LichtreaktionLinks1",
        "display" : "Lichtreaktion links"
      }],
      "text" : "Lichtreaktion links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5111",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiastolischerBlutdruck1",
        "display" : "Blutdruck diastolisch"
      }],
      "text" : "Blutdruck diastolisch",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5111-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5112",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SauerstoffsaettigungRaumluft1",
        "display" : "SpO₂ bei Raumluft gemessen"
      }],
      "text" : "SpO₂ bei Raumluft gemessen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5113",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "HerzfrequenzRhythmisch1",
        "display" : "Herzaktion rhythmisch"
      }],
      "text" : "Herzaktion rhythmisch",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5114",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "qSOFA",
        "display" : "qSOFA-Score"
      }],
      "text" : "qSOFA-Score",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5114-help",
        "text" : "Sonderwerte: 99 = nicht errechenbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5115",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NEWS2Score",
        "display" : "NEWS2-Score"
      }],
      "text" : "NEWS2-Score",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5115-help",
        "text" : "Sonderwerte: 99 = nicht errechenbar",
        "type" : "display"
      }]
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5116",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "ErstbefundeVerlegung",
      "display" : "Erstbefunde Verlegung"
    }],
    "text" : "Erstbefunde Verlegung",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5117",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VBeatmung",
        "display" : "Beatmung bei Verlegung"
      }],
      "text" : "Beatmung bei Verlegung",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5118",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VBeatmungDetail",
        "display" : "Differenzierte Beatmung (FiO₂ > 0,4)"
      }],
      "text" : "Differenzierte Beatmung (FiO₂ > 0,4)",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5119",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KatecholaminPflicht",
        "display" : "Katecholaminpflichtig"
      }],
      "text" : "Katecholaminpflichtig",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5120",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KatecholaminTherapie",
        "display" : "Mehr als ein Katecholamin"
      }],
      "text" : "Mehr als ein Katecholamin",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5121",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "FortlaufendSedierung",
        "display" : "Laufende Sedierung oder Narkose"
      }],
      "text" : "Laufende Sedierung oder Narkose",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5122",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VigilanzMinderung",
        "display" : "Vigilanzminderung (GCS < 9)"
      }],
      "text" : "Vigilanzminderung (GCS < 9)",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5123",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "InvasivBlutdruck",
        "display" : "Invasive Blutdruckmessung"
      }],
      "text" : "Invasive Blutdruckmessung",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5124",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SpezDevices",
        "display" : "Spezielle Devices"
      }],
      "text" : "Spezielle Devices",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-spezielle-devices"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
        "valueInteger" : 0
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
        "valueInteger" : 9
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5125",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AnzahlPerfusor",
        "display" : "Anzahl Perfusoren"
      }],
      "text" : "Anzahl Perfusoren",
      "type" : "integer",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5126",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "EinschaetzungVerlegungsarzt",
      "display" : "Einschätzung ärztliche Verlegungsbegleitung"
    }],
    "text" : "Einschätzung ärztliche Verlegungsbegleitung",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5127",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "IndikationArztbegleitung",
        "display" : "Indikation Arztbegleitung"
      }],
      "text" : "Indikation Arztbegleitung",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5128",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZDringlichkeit",
        "display" : "Zeitliche Dringlichkeit"
      }],
      "text" : "Zeitliche Dringlichkeit",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zeitliche-dringlichkeit"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5129",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "IndikationIT",
        "display" : "Indikation Intensivtransport"
      }],
      "text" : "Indikation Intensivtransport",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-indikation-intensivtransport"
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5130",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Diagnosen",
      "display" : "Diagnosen"
    }],
    "text" : "Diagnosen",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5131",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Diagnose",
        "display" : "Verdachtsdiagnosen"
      }],
      "text" : "Verdachtsdiagnosen",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5132",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_ZNS",
        "display" : "Sonstige Diagnose ZNS"
      }],
      "text" : "Sonstige Diagnose ZNS",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5133",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_HerzKreislauf",
        "display" : "Sonstige Diagnose Herz-Kreislauf"
      }],
      "text" : "Sonstige Diagnose Herz-Kreislauf",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5134",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Atmung",
        "display" : "Sonstige Diagnose Atmung"
      }],
      "text" : "Sonstige Diagnose Atmung",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5135",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Abdomen",
        "display" : "Sonstige Diagnose Abdomen"
      }],
      "text" : "Sonstige Diagnose Abdomen",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5136",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Psychiatrie",
        "display" : "Sonstige Diagnose Psychiatrie"
      }],
      "text" : "Sonstige Diagnose Psychiatrie",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5137",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Stoffwechsel",
        "display" : "Sonstige Diagnose Stoffwechsel"
      }],
      "text" : "Sonstige Diagnose Stoffwechsel",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5138",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Paediatrie",
        "display" : "Sonstige Diagnose Pädiatrie"
      }],
      "text" : "Sonstige Diagnose Pädiatrie",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5139",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Gynaekologie",
        "display" : "Sonstige Diagnose Gynäkologie"
      }],
      "text" : "Sonstige Diagnose Gynäkologie",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5140",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiagnoseSonstige_Sonstige",
        "display" : "Sonstige Diagnose, übrige"
      }],
      "text" : "Sonstige Diagnose, übrige",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5141",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Heimbeatmung",
        "display" : "Heimbeatmung"
      }],
      "text" : "Heimbeatmung",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5142",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Heimsauerstoff",
        "display" : "Heimsauerstoff"
      }],
      "text" : "Heimsauerstoff",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5143",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Erstdiagnosen",
        "display" : "Erstdiagnosen (Freitext)"
      }],
      "text" : "Erstdiagnosen (Freitext)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 500
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5144",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "VerletzungenDetails",
      "display" : "Verletzungen im Detail"
    }],
    "text" : "Verletzungen im Detail",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5145",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Verletzungsmuster",
        "display" : "Verletzungsmuster"
      }],
      "text" : "Verletzungsmuster",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-verletzungsmuster"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5146",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Unfallursache",
        "display" : "Unfallursache"
      }],
      "text" : "Unfallursache",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unfallursache"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5147",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Unfallmechanismus",
        "display" : "Unfallmechanismus"
      }],
      "text" : "Unfallmechanismus",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unfallmechanismus"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5148",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Unfallhergang",
        "display" : "Unfallhergang"
      }],
      "text" : "Unfallhergang",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unfallhergang"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5149",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "HelmPat",
        "display" : "Helm getragen"
      }],
      "text" : "Helm getragen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unbekannt-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5150",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Penetrierend",
        "display" : "Penetrierende Verletzung"
      }],
      "text" : "Penetrierende Verletzung",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-penetrierende-verletzung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5151",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Instabil",
        "display" : "Instabile Verletzung"
      }],
      "text" : "Instabile Verletzung",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-instabile-verletzung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5152",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SensomotorDefizit",
        "display" : "Sensomotorisches Defizit"
      }],
      "text" : "Sensomotorisches Defizit",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-sensomotorisches-defizit"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5153",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Amputation",
        "display" : "Amputation"
      }],
      "text" : "Amputation",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-amputation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5154",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Unfallhergang2",
        "display" : "Unfallart (Zusatz)"
      }],
      "text" : "Unfallart (Zusatz)",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-unfallart"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5155",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "VerletzungenSonstige",
        "display" : "Sonstige Verletzung"
      }],
      "text" : "Sonstige Verletzung",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5156",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GewaltSonstige",
        "display" : "Sonstige Gewalteinwirkung"
      }],
      "text" : "Sonstige Gewalteinwirkung",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5157",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Scores",
      "display" : "Scores"
    }],
    "text" : "Scores",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5158",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NACAScore",
        "display" : "NACA-Score"
      }],
      "text" : "NACA-Score",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-naca-score"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5159",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MNACAScore",
        "display" : "M-NACA-Score (berechnet)"
      }],
      "text" : "M-NACA-Score (berechnet)",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-m-naca-score"
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5160",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "RDMassnahmen",
      "display" : "Rettungsdienstliche Maßnahmen"
    }],
    "text" : "Rettungsdienstliche Maßnahmen",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5161",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Airway",
        "display" : "Atemwegsmaßnahmen"
      }],
      "text" : "Atemwegsmaßnahmen",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-airway-massnahmen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5162",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Atemunterst",
        "display" : "Atemunterstützung und Beatmung"
      }],
      "text" : "Atemunterstützung und Beatmung",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-atemunterstuetzung-beatmung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5163",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "CirculationZugang",
        "display" : "Gefäßzugang"
      }],
      "text" : "Gefäßzugang",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-medikamentenzugang"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5164",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SpezMassn",
        "display" : "Spezielle Maßnahmen"
      }],
      "text" : "Spezielle Maßnahmen",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-spezielle-massnahmen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5165",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EKG12Kanal",
        "display" : "12-Kanal-EKG"
      }],
      "text" : "12-Kanal-EKG",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-12-kanal-ekg"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5166",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Medizintechnik",
        "display" : "Medizintechnik"
      }],
      "text" : "Medizintechnik",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-medizintechnik"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5167",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LagTrans",
        "display" : "Lagerung und Rettungstechnik"
      }],
      "text" : "Lagerung und Rettungstechnik",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lagerungs-und-rettungstechnik"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5168",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DurchfHeilkundlMassn",
        "display" : "Eigenverantwortliche heilkundliche Maßnahmen"
      }],
      "text" : "Eigenverantwortliche heilkundliche Maßnahmen",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5169",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Behandlungspfad",
        "display" : "Behandlungspfad"
      }],
      "text" : "Behandlungspfad",
      "type" : "string",
      "required" : false,
      "repeats" : true,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5170",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Airway2",
        "display" : "Atemwegsmaßnahmen (Detail)"
      }],
      "text" : "Atemwegsmaßnahmen (Detail)",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-airway-massnahmen2"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces",
        "valueInteger" : 1
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5171",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EndotrachealGroesse",
        "display" : "Tubusgröße"
      }],
      "text" : "Tubusgröße",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "L/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces",
        "valueInteger" : 1
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5172",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SauerstoffgabeLiterMin",
        "display" : "Sauerstoff (l/min)"
      }],
      "text" : "Sauerstoff (l/min)",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
        "valueInteger" : 0
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
        "valueInteger" : 99
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5173",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "IntubationVersuchAnzahl",
        "display" : "Anzahl Intubationsversuche"
      }],
      "text" : "Anzahl Intubationsversuche",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5174",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "CirculationZugang2",
        "display" : "Vorhandene Zugänge"
      }],
      "text" : "Vorhandene Zugänge",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-circulation-zugang2"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5283",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GefaesszugangEintrag",
        "display" : "Einzelner Gefäßzugang"
      }],
      "text" : "Einzelner Gefäßzugang",
      "type" : "group",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5175",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangArt",
          "display" : "Art Gefäßzugang"
        }],
        "text" : "Art Gefäßzugang",
        "type" : "choice",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-art"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5176",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangArtSonstige",
          "display" : "Art Gefäßzugang, sonstige"
        }],
        "text" : "Art Gefäßzugang, sonstige",
        "type" : "string",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "maxLength" : 50
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5177",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangOrt",
          "display" : "Ort Gefäßzugang"
        }],
        "text" : "Ort Gefäßzugang",
        "type" : "choice",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-ort"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5178",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangOrtSonstige",
          "display" : "Ort Gefäßzugang, sonstiger"
        }],
        "text" : "Ort Gefäßzugang, sonstiger",
        "type" : "string",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "maxLength" : 50
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5179",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangSeite",
          "display" : "Seite Gefäßzugang"
        }],
        "text" : "Seite Gefäßzugang",
        "type" : "choice",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-seite"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5180",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangGroesse",
          "display" : "Größe Gefäßzugang"
        }],
        "text" : "Größe Gefäßzugang",
        "type" : "choice",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-groesse"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5181",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangGroesseSonstige",
          "display" : "Größe Gefäßzugang, sonstige"
        }],
        "text" : "Größe Gefäßzugang, sonstige",
        "type" : "string",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "maxLength" : 50
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
          "valueInteger" : 0
        },
        {
          "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
          "valueInteger" : 99
        },
        {
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5182",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "ZugangAnzahl",
          "display" : "Anzahl Gefäßzugänge"
        }],
        "text" : "Anzahl Gefäßzugänge",
        "type" : "integer",
        "required" : false,
        "repeats" : false,
        "readOnly" : false
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5183",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZugangErschwert",
        "display" : "Zugang erschwert"
      }],
      "text" : "Zugang erschwert",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zugang-erschwert"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5184",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Beatmung",
        "display" : "Beatmungsform"
      }],
      "text" : "Beatmungsform",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beatmung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5185",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeatmungFiO2",
        "display" : "FiO₂ maximal"
      }],
      "text" : "FiO₂ maximal",
      "type" : "decimal",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5186",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeatmungAF",
        "display" : "Beatmungsfrequenz maximal"
      }],
      "text" : "Beatmungsfrequenz maximal",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "L/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5187",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeatmungAMV",
        "display" : "Atemminutenvolumen maximal"
      }],
      "text" : "Atemminutenvolumen maximal",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mbar"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5188",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeatmungPEEP",
        "display" : "PEEP maximal"
      }],
      "text" : "PEEP maximal",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mbar"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5189",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeatmungPmax",
        "display" : "Spitzendruck maximal"
      }],
      "text" : "Spitzendruck maximal",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5190",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DefiArtGeraet",
        "display" : "Art des Defibrillators"
      }],
      "text" : "Art des Defibrillators",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-defi-geraeteart"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5191",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DefiSchockZ1",
        "display" : "Zeitpunkt erster Schock"
      }],
      "text" : "Zeitpunkt erster Schock",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
        "valueInteger" : 0
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
        "valueInteger" : 99
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5192",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DefiSchockAnzahl",
        "display" : "Anzahl Schocks"
      }],
      "text" : "Anzahl Schocks",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "J"
        }
      },
      {
        "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-minQuantity",
        "valueQuantity" : {
          "value" : 10,
          "system" : "http://unitsofmeasure.org",
          "code" : "J"
        }
      },
      {
        "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-maxQuantity",
        "valueQuantity" : {
          "value" : 500,
          "system" : "http://unitsofmeasure.org",
          "code" : "J"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5193",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DefiSchockEnergie",
        "display" : "Energie maximal"
      }],
      "text" : "Energie maximal",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5194",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MassnahmenWeitere",
        "display" : "Weitere Maßnahmen"
      }],
      "text" : "Weitere Maßnahmen",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-weitere-massnahmen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5195",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MassnahmenLagerungSonstige",
        "display" : "Lagerung, sonstige"
      }],
      "text" : "Lagerung, sonstige",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
        "valueInteger" : 0
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
        "valueInteger" : 99
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5196",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MassnahmenSpritzenpumpenAnzahl",
        "display" : "Anzahl Spritzenpumpen"
      }],
      "text" : "Anzahl Spritzenpumpen",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5197",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MassnahmenSonstige",
        "display" : "Sonstige Maßnahmen"
      }],
      "text" : "Sonstige Maßnahmen",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5198",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DurchfHeilkundlMassnText",
        "display" : "Heilkundliche Maßnahmen (Freitext)"
      }],
      "text" : "Heilkundliche Maßnahmen (Freitext)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5199",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "MedikamentoeseTherapie",
      "display" : "Medikamentöse Therapie"
    }],
    "text" : "Medikamentöse Therapie",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5281",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "MedikamentengabeEintrag",
        "display" : "Einzelne Medikamentengabe"
      }],
      "text" : "Einzelne Medikamentengabe",
      "type" : "group",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5200",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "Medikamentengabe",
          "display" : "Medikamente"
        }],
        "text" : "Medikamente",
        "type" : "choice",
        "required" : true,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-medikamente"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5202",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "MedikamentengabeDosis",
          "display" : "Dosis"
        }],
        "text" : "Dosis",
        "type" : "string",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "maxLength" : 20
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5282",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "InfusionsgabeEintrag",
        "display" : "Einzelne Infusionsgabe"
      }],
      "text" : "Einzelne Infusionsgabe",
      "type" : "group",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5201",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "Infusionsgabe",
          "display" : "Infusionen"
        }],
        "text" : "Infusionen",
        "type" : "choice",
        "required" : true,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-infusionen"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
          "valueBoolean" : false
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5203",
        "code" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
          "code" : "InfusionsgabeMenge",
          "display" : "Infusionsmenge"
        }],
        "text" : "Infusionsmenge",
        "type" : "string",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "maxLength" : 20
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5204",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Lysetherapie",
        "display" : "Lysetherapie"
      }],
      "text" : "Lysetherapie",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ersthelfermassnahmen-2"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5205",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LysetherapieBeginn",
        "display" : "Beginn Lysetherapie"
      }],
      "text" : "Beginn Lysetherapie",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5206",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "AbschlussBefundeBT",
      "display" : "Abschlussbefunde bei Transport"
    }],
    "text" : "Abschlussbefunde bei Transport",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5207",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Bewusstsein2",
        "display" : "Bewusstseinslage"
      }],
      "text" : "Bewusstseinslage",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5208",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GlasgowComaScale2",
        "display" : "GCS"
      }],
      "text" : "GCS",
      "type" : "integer",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5208-help",
        "text" : "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5209",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NeurologischeAuffaelligkeiten2",
        "display" : "Neurologische Auffälligkeiten"
      }],
      "text" : "Neurologische Auffälligkeiten",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5210",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SystolischerBlutdruck2",
        "display" : "Blutdruck systolisch"
      }],
      "text" : "Blutdruck systolisch",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5210-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5211",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EKGBefund2",
        "display" : "EKG-Befund"
      }],
      "text" : "EKG-Befund",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5212",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Herzfrequenz2",
        "display" : "Herzfrequenz"
      }],
      "text" : "Herzfrequenz",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5212-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "/min"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5213",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Atemfrequenz2",
        "display" : "Atemfrequenz"
      }],
      "text" : "Atemfrequenz",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5213-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "%"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5214",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Sauerstoffsaettigung2",
        "display" : "Sauerstoffsättigung (SpO₂)"
      }],
      "text" : "Sauerstoffsättigung (SpO₂)",
      "type" : "quantity",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5214-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5215",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Schmerzempfinden2",
        "display" : "Schmerz (NRS)"
      }],
      "text" : "Schmerz (NRS)",
      "type" : "integer",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5215-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5216",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Atmung2",
        "display" : "Atmung (klinisch)"
      }],
      "text" : "Atmung (klinisch)",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5217",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Psyche2",
        "display" : "Psychischer Zustand"
      }],
      "text" : "Psychischer Zustand",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5218",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Pupillenweite2",
        "display" : "Pupillenweite"
      }],
      "text" : "Pupillenweite",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-pupillenweite"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5219",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Lichtreaktion2",
        "display" : "Lichtreaktion"
      }],
      "text" : "Lichtreaktion",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5220",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SoSiTransport",
        "display" : "Sondersignal bei Transport"
      }],
      "text" : "Sondersignal bei Transport",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5221",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "OrtPatUeberg",
        "display" : "Übergabeort"
      }],
      "text" : "Übergabeort",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ort-patienten-uebergabe"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5222",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZeitWerte2",
        "display" : "Zeitpunkt Abschlussbefund"
      }],
      "text" : "Zeitpunkt Abschlussbefund",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5223",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NeurologieVerlauf",
        "display" : "Neurologischer Verlauf"
      }],
      "text" : "Neurologischer Verlauf",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-neurologie-verlauf"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/minValue",
        "valueInteger" : 3
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxValue",
        "valueInteger" : 15
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5224",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "GCSWert2",
        "display" : "GCS-Summe"
      }],
      "text" : "GCS-Summe",
      "type" : "integer",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5225",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NeurologischeAuffaelligkeitenSonstige2",
        "display" : "Sonstige neurologische Auffälligkeiten"
      }],
      "text" : "Sonstige neurologische Auffälligkeiten",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5226",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungArmRechts2",
        "display" : "Kraft Arm rechts"
      }],
      "text" : "Kraft Arm rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5227",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungArmLinks2",
        "display" : "Kraft Arm links"
      }],
      "text" : "Kraft Arm links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5228",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungBeinRechts2",
        "display" : "Kraft Bein rechts"
      }],
      "text" : "Kraft Bein rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5229",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ExtremitaetenbewegungBeinLinks2",
        "display" : "Kraft Bein links"
      }],
      "text" : "Kraft Bein links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5230",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PupillenweiteRechts2",
        "display" : "Pupillenweite rechts"
      }],
      "text" : "Pupillenweite rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5231",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PupillenweiteLinks2",
        "display" : "Pupillenweite links"
      }],
      "text" : "Pupillenweite links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5232",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LichtreaktionRechts2",
        "display" : "Lichtreaktion rechts"
      }],
      "text" : "Lichtreaktion rechts",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5233",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "LichtreaktionLinks2",
        "display" : "Lichtreaktion links"
      }],
      "text" : "Lichtreaktion links",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5234",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "DiastolischerBlutdruck2",
        "display" : "Blutdruck diastolisch"
      }],
      "text" : "Blutdruck diastolisch",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5234-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5235",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SauerstoffsaettigungRaumluft2",
        "display" : "SpO₂ bei Raumluft gemessen"
      }],
      "text" : "SpO₂ bei Raumluft gemessen",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5236",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "HerzfrequenzRhythmisch2",
        "display" : "Herzaktion rhythmisch"
      }],
      "text" : "Herzaktion rhythmisch",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5237",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "OrtPatUebergSonstige",
        "display" : "Übergabeort, sonstiger"
      }],
      "text" : "Übergabeort, sonstiger",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5238",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "UebergVerzoegert",
        "display" : "Übergabe verzögert"
      }],
      "text" : "Übergabe verzögert",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5239",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "UebergName",
        "display" : "Übernehmende Person"
      }],
      "text" : "Übernehmende Person",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 75
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5240",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Bemerkungen",
        "display" : "Bemerkungen"
      }],
      "text" : "Bemerkungen",
      "type" : "text",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5241",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "AbschlussBefundeBTAV",
      "display" : "Abschlussbefunde bei Transport und ambulanter Versorgung"
    }],
    "text" : "Abschlussbefunde bei Transport und ambulanter Versorgung",
    "type" : "group",
    "required" : false,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mg/dL"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mmol/L"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces",
        "valueInteger" : 1
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5242",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Blutzuckerwert2",
        "display" : "Blutzucker (letzter Wert)"
      }],
      "text" : "Blutzucker (letzter Wert)",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5242-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-unitOption",
        "valueCoding" : {
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5243",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "EtCO2Wert2",
        "display" : "etCO₂ (letzter Wert)"
      }],
      "text" : "etCO₂ (letzter Wert)",
      "type" : "quantity",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5243-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5244",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Zielklinik",
      "display" : "Zielklinik"
    }],
    "text" : "Zielklinik",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5245",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "NummerZK",
        "display" : "Kennung Zielklinik"
      }],
      "text" : "Kennung Zielklinik",
      "type" : "string",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl",
          "valueCodeableConcept" : {
            "coding" : [{
              "system" : "http://hl7.org/fhir/questionnaire-item-control",
              "code" : "help",
              "display" : "Help-Button"
            }]
          }
        }],
        "linkId" : "2.16.840.1.113883.2.6.60.9.2.5245-help",
        "text" : "Sonderwerte: 000009998 = sonstige Zielklinik; 000009999 = anderes Transportziel (z.B. Arztpraxis)",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5246",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AnmeldungPatient",
        "display" : "Voranmeldung erfolgt"
      }],
      "text" : "Voranmeldung erfolgt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5247",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AnmeldungWo",
        "display" : "Voranmeldung bei Ressource"
      }],
      "text" : "Voranmeldung bei Ressource",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-anmeldung-wo"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5248",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "AnmeldungWoSonstige",
        "display" : "Voranmeldung, sonstige Ressource"
      }],
      "text" : "Voranmeldung, sonstige Ressource",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5249",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Transportziel",
        "display" : "Transportziel (Freitext)"
      }],
      "text" : "Transportziel (Freitext)",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5250",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "EinsatzBesonderheiten",
      "display" : "Einsatzbesonderheiten"
    }],
    "text" : "Einsatzbesonderheiten",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5251",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Einsatzbesonderheiten",
        "display" : "Einsatzbesonderheiten"
      }],
      "text" : "Einsatzbesonderheiten",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-einsatzbesonderheiten"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5252",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "PreEmergencyStatus",
        "display" : "Zustand vor dem Notfall"
      }],
      "text" : "Zustand vor dem Notfall",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-zustand-vor-eintritt-des-notfalls"
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5253",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "Reanimation",
      "display" : "Reanimation"
    }],
    "text" : "Reanimation",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5254",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Reanimationssituation",
        "display" : "Reanimationssituation"
      }],
      "text" : "Reanimationssituation",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der"
    }]
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
      "valueBoolean" : false
    }],
    "linkId" : "2.16.840.1.113883.2.6.60.9.2.5255",
    "code" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
      "code" : "ReanimationDetails",
      "display" : "Reanimation im Detail"
    }],
    "text" : "Reanimation im Detail",
    "type" : "group",
    "required" : true,
    "repeats" : false,
    "readOnly" : false,
    "item" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5256",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "Reanimationstechnik",
        "display" : "Reanimationstechnik"
      }],
      "text" : "Reanimationstechnik",
      "type" : "choice",
      "required" : true,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-reanimationstechnik"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5257",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "URKRSTST",
        "display" : "Vermutete Ursache Kreislaufstillstand"
      }],
      "text" : "Vermutete Ursache Kreislaufstillstand",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-vermutete-ursache-des-kreislaufstillstandes"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5258",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "SPORT",
        "display" : "Zusammenhang mit Sport"
      }],
      "text" : "Zusammenhang mit Sport",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5259",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZEOFR",
        "display" : "Eintreffen First Responder"
      }],
      "text" : "Eintreffen First Responder",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5260",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZCKB",
        "display" : "Kollaps beobachtet durch"
      }],
      "text" : "Kollaps beobachtet durch",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-kollaps-beobachtet-durch"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5261",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZCHDM",
        "display" : "Herzdruckmassage begonnen durch"
      }],
      "text" : "Herzdruckmassage begonnen durch",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-beginn-der-herzdruckmassage-durch"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5262",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZCDEFI",
        "display" : "Erste Defibrillation durch"
      }],
      "text" : "Erste Defibrillation durch",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-erste-defibrillation-durch"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5263",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZHDM",
        "display" : "Beginn Herzdruckmassage"
      }],
      "text" : "Beginn Herzdruckmassage",
      "type" : "dateTime",
      "required" : true,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5264",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZDEFI1",
        "display" : "Zeitpunkt erste Defibrillation"
      }],
      "text" : "Zeitpunkt erste Defibrillation",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5265",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZROSC1",
        "display" : "Zeitpunkt erster ROSC"
      }],
      "text" : "Zeitpunkt erster ROSC",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5266",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ROSC",
        "display" : "ROSC erreicht"
      }],
      "text" : "ROSC erreicht",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-niemals-rosc-jemals-rosc"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5267",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KHAUF",
        "display" : "Zustand bei Klinikaufnahme"
      }],
      "text" : "Zustand bei Klinikaufnahme",
      "type" : "choice",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-patientenzustand-bei-krankenhausaufnahme"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5268",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ZTOD",
        "display" : "Ende der Reanimationsmaßnahmen"
      }],
      "text" : "Ende der Reanimationsmaßnahmen",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5269",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ReanimationJa",
        "display" : "Reanimationsverlauf"
      }],
      "text" : "Reanimationsverlauf",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-reanimation-ja"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5270",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ReanimationFeedback",
        "display" : "Feedbacksystem eingesetzt"
      }],
      "text" : "Feedbacksystem eingesetzt",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5271",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ReanimationTelefon",
        "display" : "Telefonreanimation"
      }],
      "text" : "Telefonreanimation",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5272",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ReanimationNein",
        "display" : "Grund keine Reanimation"
      }],
      "text" : "Grund keine Reanimation",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-reanimation-nein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5273",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ReanimationNeinSonstige",
        "display" : "Grund keine Reanimation, sonstiger"
      }],
      "text" : "Grund keine Reanimation, sonstiger",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5274",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "UrsacheSonstige",
        "display" : "Ursache, sonstige"
      }],
      "text" : "Ursache, sonstige",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5275",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "KollapsBeobachtetSonstige",
        "display" : "Kollaps beobachtet durch, sonstige"
      }],
      "text" : "Kollaps beobachtet durch, sonstige",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5276",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "BeginnHDMSonstige",
        "display" : "Herzdruckmassage begonnen durch, sonstige"
      }],
      "text" : "Herzdruckmassage begonnen durch, sonstige",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5277",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "ErsteDefiSonstige",
        "display" : "Erste Defibrillation durch, sonstige"
      }],
      "text" : "Erste Defibrillation durch, sonstige",
      "type" : "string",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "maxLength" : 200
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5278",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "TodInfo",
        "display" : "Todesumstände"
      }],
      "text" : "Todesumstände",
      "type" : "choice",
      "required" : false,
      "repeats" : true,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-tod-info"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5279",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "TodArt",
        "display" : "Todesart"
      }],
      "text" : "Todesart",
      "type" : "choice",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-natuerlich-unklar-nicht-natuerlich"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "2.16.840.1.113883.2.6.60.9.2.5280",
      "code" : [{
        "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
        "code" : "TodZeit",
        "display" : "Todeszeitpunkt"
      }],
      "text" : "Todeszeitpunkt",
      "type" : "dateTime",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    }]
  }]
}

```
