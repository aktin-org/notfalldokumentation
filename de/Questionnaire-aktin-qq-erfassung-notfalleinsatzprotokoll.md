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
    "linkId" : "Strukturdaten",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten",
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
      "linkId" : "Protokolltyp",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Protokolltyp",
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
      "linkId" : "Standortkennung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Standortkennung",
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
        "linkId" : "Standortkennung-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "ProjektID",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.ProjektID",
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
      "linkId" : "Leitstelle",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Leitstelle",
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
      "linkId" : "Softwarekennung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.Softwarekennung",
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
      "linkId" : "EinsatzNr",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.EinsatzNr",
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
      "linkId" : "PatNr",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.PatNr",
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
      "linkId" : "AuftrNr",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Strukturdaten.AuftrNr",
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
    "linkId" : "RettungstechnischeDaten",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten",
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
      "linkId" : "Primaerschluessel",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Primaerschluessel",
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
      "linkId" : "EinsatzArt",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzArt",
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
      "linkId" : "Gemeindeschluessel",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Gemeindeschluessel",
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
        "linkId" : "Gemeindeschluessel-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999998 = Einsatzort im Ausland; 99999999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Postleitzahl",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Postleitzahl",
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
        "linkId" : "Postleitzahl-help",
        "text" : "Sonderwerte: -1 = nicht dokumentiert; 99999 = nicht bekannt",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "GeoEinsatzort",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.GeoEinsatzort",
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
      "linkId" : "EinsatzortTyp",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzortTyp",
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
      "linkId" : "RDTransport",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RDTransport",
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
      "linkId" : "AerztlBegleit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlBegleit",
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
      "linkId" : "NotarztNachgefordert",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztNachgefordert",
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
      "linkId" : "TNANachgefordert",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TNANachgefordert",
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
      "linkId" : "KeinTranspMitPat",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspMitPat",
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
      "linkId" : "KeinTranspOhnePat",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KeinTranspOhnePat",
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
      "linkId" : "DokRM",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.DokRM",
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
      "linkId" : "BeteilRM",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.BeteilRM",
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
      "linkId" : "AerztlQualifikation",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AerztlQualifikation",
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
      "linkId" : "StatusPersonal",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.StatusPersonal",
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
      "linkId" : "EinsatzOrtName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzOrtName",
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
      "linkId" : "EinsatzStrasseName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.EinsatzStrasseName",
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
      "linkId" : "KollapsBeobachtet",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.KollapsBeobachtet",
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
      "linkId" : "AnkunftVorRettungsdienst",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AnkunftVorRettungsdienst",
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
      "linkId" : "NotarztName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.NotarztName",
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
      "linkId" : "AssistenzName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.AssistenzName",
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
      "linkId" : "TeamName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.TeamName",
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
      "linkId" : "RufnameFahrzeug",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.RufnameFahrzeug",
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
      "linkId" : "FehleinsatzGrund",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.FehleinsatzGrund",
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
      "linkId" : "Dokumentierend",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RettungstechnischeDaten.Dokumentierend",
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
    "linkId" : "ZeitenEinsatzablauf",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf",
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
      "linkId" : "Einsatzdatum",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Einsatzdatum",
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
      "linkId" : "SymptombeginnVor24h",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnVor24h",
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
      "linkId" : "Symptombeginn",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.Symptombeginn",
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
      "linkId" : "SymptombeginnGesichert",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.SymptombeginnGesichert",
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
      "linkId" : "ZeitNotfallmeldung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitNotfallmeldung",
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
      "linkId" : "ZeitAlarm",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAlarm",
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
      "linkId" : "ZeitAusruecken",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAusruecken",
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
      "linkId" : "ZeitAnkunftEinsatzort",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftEinsatzort",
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
      "linkId" : "ZeitAnkunftPatientPatientenkontakt",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt",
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
      "linkId" : "ZeitTransportbeginn",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitTransportbeginn",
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
      "linkId" : "ZeitEintreffenTransportziel",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEintreffenTransportziel",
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
      "linkId" : "ZeitUebergabePatient",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitUebergabePatient",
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
      "linkId" : "ZeitEinsatzende",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ZeitenEinsatzablauf.ZeitEinsatzende",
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
    "linkId" : "Patientendaten",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten",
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
      "linkId" : "Alter",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Alter",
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
      "linkId" : "ValiditaetAlter",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.ValiditaetAlter",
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
      "linkId" : "Geschlecht",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Geschlecht",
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
      "linkId" : "PatName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatName",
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
      "linkId" : "PatPseudonym",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatPseudonym",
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
      "linkId" : "PatVorname",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatVorname",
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
      "linkId" : "PatGebDat",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.PatGebDat",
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
      "linkId" : "GebDatGeschaetzt",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.GebDatGeschaetzt",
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
      "linkId" : "Strasse",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Strasse",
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
      "linkId" : "Plz",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Plz",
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
      "linkId" : "Ort",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ort",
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
      "linkId" : "Kasse",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Kasse",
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
      "linkId" : "KasseNr",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.KasseNr",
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
      "linkId" : "VersNr",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VersNr",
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
      "linkId" : "Notfallgeschehen",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Notfallgeschehen",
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
      "linkId" : "BMIunter40",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.BMIunter40",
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
      "linkId" : "Versorgungssituation",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Versorgungssituation",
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
      "linkId" : "AntikoagulanzienVorEreignis",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.AntikoagulanzienVorEreignis",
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
      "linkId" : "Ersthelfermassnahmen",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Ersthelfermassnahmen",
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
      "linkId" : "Dialysepflichtigkeit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Dialysepflichtigkeit",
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
      "linkId" : "Infektiositaet",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.Infektiositaet",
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
      "linkId" : "VitalProblem",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Patientendaten.VitalProblem",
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
    "linkId" : "ErsteMesswerteUndBefunde",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde",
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
      "linkId" : "Bewusstsein1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Bewusstsein1",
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
      "linkId" : "GlasgowComaScale1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GlasgowComaScale1",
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
        "linkId" : "GlasgowComaScale1-help",
        "text" : "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "NeurologischeAuffaelligkeiten1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1",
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
      "linkId" : "SystolischerBlutdruck1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SystolischerBlutdruck1",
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
        "linkId" : "SystolischerBlutdruck1-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "EKGBefund1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EKGBefund1",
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
      "linkId" : "Herzfrequenz1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Herzfrequenz1",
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
        "linkId" : "Herzfrequenz1-help",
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
      "linkId" : "Atemfrequenz1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atemfrequenz1",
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
        "linkId" : "Atemfrequenz1-help",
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
      "linkId" : "Sauerstoffsaettigung1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Sauerstoffsaettigung1",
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
        "linkId" : "Sauerstoffsaettigung1-help",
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
      "linkId" : "Rekapillarisierungszeit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Rekapillarisierungszeit",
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
        "linkId" : "Rekapillarisierungszeit-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 11 = größer 10 Sekunden",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Schmerzempfinden1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzempfinden1",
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
        "linkId" : "Schmerzempfinden1-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Schmerzerleben",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Schmerzerleben",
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
      "linkId" : "Blutzuckerwert1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Blutzuckerwert1",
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
        "linkId" : "Blutzuckerwert1-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "BlutzuckerEinheit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.BlutzuckerEinheit",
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
      "linkId" : "Temperatur",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Temperatur",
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
        "linkId" : "Temperatur-help",
        "text" : "Sonderwerte: -1.0 = nicht gemessen; 99.9 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Atmung1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Atmung1",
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
      "linkId" : "Hautbefunde",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Hautbefunde",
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
      "linkId" : "Psyche1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Psyche1",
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
      "linkId" : "Pupillenweite1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Pupillenweite1",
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
      "linkId" : "Lichtreaktion1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.Lichtreaktion1",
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
      "linkId" : "EtCO2Wert1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.EtCO2Wert1",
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
        "linkId" : "EtCO2Wert1-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "ZeitErsteWerte",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ZeitErsteWerte",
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
      "linkId" : "GCSAugenOeffnen1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSAugenOeffnen1",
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
      "linkId" : "GCSVerbaleReaktion1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSVerbaleReaktion1",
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
      "linkId" : "GCSMotorischArmRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmRechts1",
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
      "linkId" : "GCSMotorischArmLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischArmLinks1",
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
      "linkId" : "GCSMotorischBeinRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinRechts1",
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
      "linkId" : "GCSMotorischBeinLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.GCSMotorischBeinLinks1",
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
      "linkId" : "NeurologischeAuffaelligkeitenSonstige1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeitenSonstige1",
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
      "linkId" : "ExtremitaetenbewegungArmRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmRechts1",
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
      "linkId" : "ExtremitaetenbewegungArmLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmLinks1",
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
      "linkId" : "ExtremitaetenbewegungBeinRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinRechts1",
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
      "linkId" : "ExtremitaetenbewegungBeinLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinLinks1",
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
      "linkId" : "PupillenweiteRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteRechts1",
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
      "linkId" : "PupillenweiteLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.PupillenweiteLinks1",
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
      "linkId" : "LichtreaktionRechts1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionRechts1",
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
      "linkId" : "LichtreaktionLinks1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.LichtreaktionLinks1",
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
      "linkId" : "DiastolischerBlutdruck1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.DiastolischerBlutdruck1",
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
        "linkId" : "DiastolischerBlutdruck1-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "SauerstoffsaettigungRaumluft1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.SauerstoffsaettigungRaumluft1",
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
      "linkId" : "HerzfrequenzRhythmisch1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.HerzfrequenzRhythmisch1",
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
      "linkId" : "qSOFA",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.qSOFA",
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
        "linkId" : "qSOFA-help",
        "text" : "Sonderwerte: 99 = nicht errechenbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "NEWS2Score",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErsteMesswerteUndBefunde.NEWS2Score",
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
        "linkId" : "NEWS2Score-help",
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
    "linkId" : "ErstbefundeVerlegung",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung",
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
      "linkId" : "VBeatmung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmung",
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
      "linkId" : "VBeatmungDetail",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VBeatmungDetail",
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
      "linkId" : "KatecholaminPflicht",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminPflicht",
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
      "linkId" : "KatecholaminTherapie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.KatecholaminTherapie",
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
      "linkId" : "FortlaufendSedierung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.FortlaufendSedierung",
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
      "linkId" : "VigilanzMinderung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.VigilanzMinderung",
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
      "linkId" : "InvasivBlutdruck",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.InvasivBlutdruck",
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
      "linkId" : "SpezDevices",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.SpezDevices",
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
      "linkId" : "AnzahlPerfusor",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ErstbefundeVerlegung.AnzahlPerfusor",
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
    "linkId" : "EinschaetzungVerlegungsarzt",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt",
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
      "linkId" : "IndikationArztbegleitung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationArztbegleitung",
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
      "linkId" : "ZDringlichkeit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.ZDringlichkeit",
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
      "linkId" : "IndikationIT",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinschaetzungVerlegungsarzt.IndikationIT",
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
    "linkId" : "Diagnosen",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen",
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
      "linkId" : "Diagnose",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Diagnose",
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
      "linkId" : "DiagnoseSonstige_ZNS",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeZNS",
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
      "linkId" : "DiagnoseSonstige_HerzKreislauf",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeHerzKreislauf",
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
      "linkId" : "DiagnoseSonstige_Atmung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAtmung",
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
      "linkId" : "DiagnoseSonstige_Abdomen",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeAbdomen",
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
      "linkId" : "DiagnoseSonstige_Psychiatrie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePsychiatrie",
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
      "linkId" : "DiagnoseSonstige_Stoffwechsel",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeStoffwechsel",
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
      "linkId" : "DiagnoseSonstige_Paediatrie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigePaediatrie",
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
      "linkId" : "DiagnoseSonstige_Gynaekologie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeGynaekologie",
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
      "linkId" : "DiagnoseSonstige_Sonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.DiagnoseSonstigeSonstige",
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
      "linkId" : "Heimbeatmung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimbeatmung",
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
      "linkId" : "Heimsauerstoff",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Heimsauerstoff",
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
      "linkId" : "Erstdiagnosen",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Diagnosen.Erstdiagnosen",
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
    "linkId" : "VerletzungenDetails",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails",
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
      "linkId" : "Verletzungsmuster",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Verletzungsmuster",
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
      "linkId" : "Unfallursache",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallursache",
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
      "linkId" : "Unfallmechanismus",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallmechanismus",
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
      "linkId" : "Unfallhergang",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang",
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
      "linkId" : "HelmPat",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.HelmPat",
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
      "linkId" : "Penetrierend",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Penetrierend",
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
      "linkId" : "Instabil",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Instabil",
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
      "linkId" : "SensomotorDefizit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.SensomotorDefizit",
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
      "linkId" : "Amputation",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Amputation",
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
      "linkId" : "Unfallhergang2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.Unfallhergang2",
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
      "linkId" : "VerletzungenSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.VerletzungenSonstige",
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
      "linkId" : "GewaltSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.VerletzungenDetails.GewaltSonstige",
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
    "linkId" : "Scores",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores",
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
      "linkId" : "NACAScore",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.NACAScore",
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
      "linkId" : "MNACAScore",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Scores.MNACAScore",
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
    "linkId" : "RDMassnahmen",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen",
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
      "linkId" : "Airway",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway",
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
      "linkId" : "Atemunterst",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Atemunterst",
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
      "linkId" : "CirculationZugang",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang",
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
      "linkId" : "SpezMassn",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SpezMassn",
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
      "linkId" : "EKG12Kanal",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EKG12Kanal",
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
      "linkId" : "Medizintechnik",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Medizintechnik",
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
      "linkId" : "LagTrans",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.LagTrans",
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
      "linkId" : "DurchfHeilkundlMassn",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassn",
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
      "linkId" : "Behandlungspfad",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Behandlungspfad",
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
      "linkId" : "Airway2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Airway2",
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
      "linkId" : "EndotrachealGroesse",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.EndotrachealGroesse",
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
      "linkId" : "SauerstoffgabeLiterMin",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.SauerstoffgabeLiterMin",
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
      "linkId" : "IntubationVersuchAnzahl",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.IntubationVersuchAnzahl",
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
      "linkId" : "CirculationZugang2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.CirculationZugang2",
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
      "linkId" : "GefaesszugangEintrag",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag",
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
        "linkId" : "ZugangArt",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArt",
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
        "linkId" : "ZugangArtSonstige",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangArtSonstige",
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
        "linkId" : "ZugangOrt",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrt",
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
        "linkId" : "ZugangOrtSonstige",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangOrtSonstige",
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
        "linkId" : "ZugangSeite",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangSeite",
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
        "linkId" : "ZugangGroesse",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesse",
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
        "linkId" : "ZugangGroesseSonstige",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangGroesseSonstige",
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
        "linkId" : "ZugangAnzahl",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.GefaesszugangEintrag.ZugangAnzahl",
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
      "linkId" : "ZugangErschwert",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.ZugangErschwert",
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
      "linkId" : "Beatmung",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.Beatmung",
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
      "linkId" : "BeatmungFiO2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungFiO2",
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
      "linkId" : "BeatmungAF",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAF",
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
      "linkId" : "BeatmungAMV",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungAMV",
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
      "linkId" : "BeatmungPEEP",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPEEP",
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
      "linkId" : "BeatmungPmax",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.BeatmungPmax",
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
      "linkId" : "DefiArtGeraet",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiArtGeraet",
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
      "linkId" : "DefiSchockZ1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockZ1",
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
      "linkId" : "DefiSchockAnzahl",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockAnzahl",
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
      "linkId" : "DefiSchockEnergie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DefiSchockEnergie",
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
      "linkId" : "MassnahmenWeitere",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenWeitere",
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
      "linkId" : "MassnahmenLagerungSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenLagerungSonstige",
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
      "linkId" : "MassnahmenSpritzenpumpenAnzahl",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSpritzenpumpenAnzahl",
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
      "linkId" : "MassnahmenSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.MassnahmenSonstige",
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
      "linkId" : "DurchfHeilkundlMassnText",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.RDMassnahmen.DurchfHeilkundlMassnText",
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
    "linkId" : "MedikamentoeseTherapie",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie",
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
      "linkId" : "MedikamentengabeEintrag",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag",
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
        "linkId" : "Medikamentengabe",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe",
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
        "linkId" : "MedikamentengabeDosis",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.MedikamentengabeEintrag.MedikamentengabeDosis",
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
      "linkId" : "InfusionsgabeEintrag",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag",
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
        "linkId" : "Infusionsgabe",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe",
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
        "linkId" : "InfusionsgabeMenge",
        "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.InfusionsgabeEintrag.InfusionsgabeMenge",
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
      "linkId" : "Lysetherapie",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.Lysetherapie",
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
      "linkId" : "LysetherapieBeginn",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.MedikamentoeseTherapie.LysetherapieBeginn",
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
    "linkId" : "AbschlussBefundeBT",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT",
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
      "linkId" : "Bewusstsein2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bewusstsein2",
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
      "linkId" : "GlasgowComaScale2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GlasgowComaScale2",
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
        "linkId" : "GlasgowComaScale2-help",
        "text" : "Sonderwerte: -1 = nicht untersucht; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "NeurologischeAuffaelligkeiten2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeiten2",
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
      "linkId" : "SystolischerBlutdruck2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SystolischerBlutdruck2",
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
        "linkId" : "SystolischerBlutdruck2-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "EKGBefund2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.EKGBefund2",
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
      "linkId" : "Herzfrequenz2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Herzfrequenz2",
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
        "linkId" : "Herzfrequenz2-help",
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
      "linkId" : "Atemfrequenz2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atemfrequenz2",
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
        "linkId" : "Atemfrequenz2-help",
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
      "linkId" : "Sauerstoffsaettigung2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Sauerstoffsaettigung2",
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
        "linkId" : "Sauerstoffsaettigung2-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Schmerzempfinden2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Schmerzempfinden2",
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
        "linkId" : "Schmerzempfinden2-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 99 = nicht beurteilbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "Atmung2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Atmung2",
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
      "linkId" : "Psyche2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Psyche2",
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
      "linkId" : "Pupillenweite2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Pupillenweite2",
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
      "linkId" : "Lichtreaktion2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Lichtreaktion2",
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
      "linkId" : "SoSiTransport",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SoSiTransport",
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
      "linkId" : "OrtPatUeberg",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUeberg",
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
      "linkId" : "ZeitWerte2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ZeitWerte2",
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
      "linkId" : "NeurologieVerlauf",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologieVerlauf",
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
      "linkId" : "GCSWert2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.GCSWert2",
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
      "linkId" : "NeurologischeAuffaelligkeitenSonstige2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.NeurologischeAuffaelligkeitenSonstige2",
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
      "linkId" : "ExtremitaetenbewegungArmRechts2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmRechts2",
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
      "linkId" : "ExtremitaetenbewegungArmLinks2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungArmLinks2",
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
      "linkId" : "ExtremitaetenbewegungBeinRechts2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinRechts2",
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
      "linkId" : "ExtremitaetenbewegungBeinLinks2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.ExtremitaetenbewegungBeinLinks2",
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
      "linkId" : "PupillenweiteRechts2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteRechts2",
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
      "linkId" : "PupillenweiteLinks2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.PupillenweiteLinks2",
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
      "linkId" : "LichtreaktionRechts2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionRechts2",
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
      "linkId" : "LichtreaktionLinks2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.LichtreaktionLinks2",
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
      "linkId" : "DiastolischerBlutdruck2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.DiastolischerBlutdruck2",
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
        "linkId" : "DiastolischerBlutdruck2-help",
        "text" : "Sonderwerte: -1 = nicht gemessen; 999 = nicht messbar",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "SauerstoffsaettigungRaumluft2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.SauerstoffsaettigungRaumluft2",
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
      "linkId" : "HerzfrequenzRhythmisch2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.HerzfrequenzRhythmisch2",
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
      "linkId" : "OrtPatUebergSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.OrtPatUebergSonstige",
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
      "linkId" : "UebergVerzoegert",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergVerzoegert",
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
      "linkId" : "UebergName",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.UebergName",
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
      "linkId" : "Bemerkungen",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBT.Bemerkungen",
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
    "linkId" : "AbschlussBefundeBTAV",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV",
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
      "linkId" : "Blutzuckerwert2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.Blutzuckerwert2",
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
        "linkId" : "Blutzuckerwert2-help",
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
      "linkId" : "EtCO2Wert2",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.AbschlussBefundeBTAV.EtCO2Wert2",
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
        "linkId" : "EtCO2Wert2-help",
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
    "linkId" : "Zielklinik",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik",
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
      "linkId" : "NummerZK",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.NummerZK",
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
        "linkId" : "NummerZK-help",
        "text" : "Sonderwerte: 000009998 = sonstige Zielklinik; 000009999 = anderes Transportziel (z.B. Arztpraxis)",
        "type" : "display"
      }]
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden",
        "valueBoolean" : false
      }],
      "linkId" : "AnmeldungPatient",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungPatient",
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
      "linkId" : "AnmeldungWo",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWo",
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
      "linkId" : "AnmeldungWoSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.AnmeldungWoSonstige",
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
      "linkId" : "Transportziel",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Zielklinik.Transportziel",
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
    "linkId" : "EinsatzBesonderheiten",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten",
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
      "linkId" : "Einsatzbesonderheiten",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.Einsatzbesonderheiten",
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
      "linkId" : "PreEmergencyStatus",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.EinsatzBesonderheiten.PreEmergencyStatus",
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
    "linkId" : "Reanimation",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation",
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
      "linkId" : "Reanimationssituation",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.Reanimation.Reanimationssituation",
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
    "linkId" : "ReanimationDetails",
    "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails",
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
      "linkId" : "Reanimationstechnik",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.Reanimationstechnik",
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
      "linkId" : "URKRSTST",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.URKRSTST",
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
      "linkId" : "SPORT",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.SPORT",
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
      "linkId" : "ZEOFR",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZEOFR",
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
      "linkId" : "ZCKB",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCKB",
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
      "linkId" : "ZCHDM",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCHDM",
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
      "linkId" : "ZCDEFI",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZCDEFI",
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
      "linkId" : "ZHDM",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZHDM",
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
      "linkId" : "ZDEFI1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZDEFI1",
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
      "linkId" : "ZROSC1",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZROSC1",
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
      "linkId" : "ROSC",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ROSC",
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
      "linkId" : "KHAUF",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KHAUF",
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
      "linkId" : "ZTOD",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ZTOD",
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
      "linkId" : "ReanimationJa",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationJa",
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
      "linkId" : "ReanimationFeedback",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationFeedback",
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
      "linkId" : "ReanimationTelefon",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationTelefon",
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
      "linkId" : "ReanimationNein",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNein",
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
      "linkId" : "ReanimationNeinSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ReanimationNeinSonstige",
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
      "linkId" : "UrsacheSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.UrsacheSonstige",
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
      "linkId" : "KollapsBeobachtetSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.KollapsBeobachtetSonstige",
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
      "linkId" : "BeginnHDMSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.BeginnHDMSonstige",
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
      "linkId" : "ErsteDefiSonstige",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.ErsteDefiSonstige",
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
      "linkId" : "TodInfo",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodInfo",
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
      "linkId" : "TodArt",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodArt",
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
      "linkId" : "TodZeit",
      "definition" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll#aktin-lm-erfassung-notfalleinsatzprotokoll.ReanimationDetails.TodZeit",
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
