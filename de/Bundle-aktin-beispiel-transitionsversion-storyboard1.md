# Beispiel Storyboard 1: Distorsion Sprunggelenk (Transitionsversion) - AKTIN Notfalldokumentation v2.0.0

## Beispiel Bundle: Beispiel Storyboard 1: Distorsion Sprunggelenk (Transitionsversion)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "aktin-beispiel-transitionsversion-storyboard1",
  "meta" : {
    "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:92bbb8c7-8c4e-474a-91e3-bb241e390703"
  },
  "type" : "document",
  "timestamp" : "2024-01-17T17:35:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:f95acac2-ba54-4183-9273-1d62d2101704",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "SB1Composition",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_SB1Composition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Composition SB1Composition</b></p><a name=\"SB1Composition\"> </a><a name=\"hcSB1Composition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.html\">Composition (Episodenzusammenfassung Notaufnahmeregister)</a></p></div><p><b>status</b>: Final</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 97663-9}\">Emergency medicine Emergency department Discharge summary</span></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>date</b>: 2024-01-17 17:35:00+0100</p><p><b>author</b>: Notaufnahme Beispielklinikum München</p><p><b>title</b>: Episodenzusammenfassung Notaufnahmeregister</p></div>"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "97663-9",
          "display" : "Emergency medicine Emergency department Discharge summary"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "date" : "2024-01-17T17:35:00+01:00",
      "author" : [{
        "display" : "Notaufnahme Beispielklinikum München"
      }],
      "title" : "Episodenzusammenfassung Notaufnahmeregister",
      "section" : [{
        "title" : "Zuweisung",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11293-8",
            "display" : "Type of Referral source"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Selbstvorstellung am 17.01.2024 um 16:03 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:d7cb7f46-8c45-4f2b-840f-107ed88570df"
        }]
      },
      {
        "title" : "Transportmittel",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11459-5",
            "display" : "Transport mode EMS system"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Kein Transportmittel des Gesundheitswesens, Begleitung durch einen Vereinskollegen</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:c472ed03-27df-4ffd-8a4e-ac1e28bfaca9"
        }]
      },
      {
        "title" : "Ersteinschätzung",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11283-9",
            "display" : "Acuity assessment [Function] at First encounter"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System: grün. Präsentationsdiagramm: Extremitätenprobleme</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:d8f39255-8bc4-4d32-9e33-4cd83d05ed86"
        },
        {
          "reference" : "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a"
        }]
      },
      {
        "title" : "Notfallanamnese",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "10164-2",
            "display" : "History of Present illness Narrative"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Distorsionstrauma des linken Fußes beim Fußballtraining, Unfall durch Umknicken. Leitsymptom: Verletzung untere Extremität (CEDIS 557). Anamnese durch den Unfallchirurgen um 16:32 Uhr: keine Vorerkrankungen, keine regelmäßigen Medikamente.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:c44771f1-bcc1-5053-af03-ecd5a276e642"
        },
        {
          "reference" : "urn:uuid:74f1f118-cdeb-5a77-a7f6-714dfd5776fb"
        },
        {
          "reference" : "urn:uuid:3ea194f6-0f6d-51c1-9c7e-b3f21357faad"
        }]
      },
      {
        "title" : "Beschwerden bei Vorstellung",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "46239-0",
            "display" : "Chief complaint+Reason for visit Narrative"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verletzung des linken Fußes beim Fußballtraining. Leitsymptom: Verletzung untere Extremität (CEDIS 557)</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:6fbeb385-df95-4c59-b653-a7c10da0f6b5"
        }]
      },
      {
        "title" : "Vitalparameter/Scores",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8716-3",
            "display" : "Vital signs"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 12/min, Herzfrequenz 80/min, Blutdruck 130/89 mmHg</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:9c10c63b-4952-4944-b23b-91d4b1f858fa"
        },
        {
          "reference" : "urn:uuid:ebe8d390-6fbb-48b1-9381-b9635dd11f07"
        },
        {
          "reference" : "urn:uuid:2029edb9-c71f-49ff-a195-e0d9096af687"
        }]
      },
      {
        "title" : "Diagnostik",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "30954-2",
            "display" : "Relevant diagnostic tests/laboratory data Narrative"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">CT Sprunggelenk links um 16:50 Uhr: Ausschluss einer Fraktur</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:23d2270a-591c-4bca-a66a-562b117555f9"
        }]
      },
      {
        "title" : "Prozeduren und Maßnahmen",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "29554-3",
            "display" : "Procedure Narrative"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Anlage einer Sprunggelenkorthese um 17:14 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:1bca7dde-6574-4c4e-af44-b13ee8cdb265"
        }]
      },
      {
        "title" : "Informationen zur medikamentösen Therapie",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "87232-5",
            "display" : "Medication administration.brief"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Diclofenac, Ibuprofen</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:cf855a7b-ab4c-4a10-b436-dd14c2dac8e5"
        },
        {
          "reference" : "urn:uuid:86840c75-fc93-4379-95c8-cf937e8e1f7e"
        }]
      },
      {
        "title" : "Abschlussdiagnosen",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11300-1",
            "display" : "ED diagnosis"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">S93.48 Distorsion oberes Sprunggelenk, Ligamentum fibulotalare anterius, inkomplett</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:90201801-9ad0-4f6a-b4ef-3b27e660916a"
        }]
      },
      {
        "title" : "Weiteres Procedere",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "18776-5",
            "display" : "Plan of care note"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Entlassung in die hausärztliche Versorgung um 17:35 Uhr</div>"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "SB1Patient",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_SB1Patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient SB1Patient</b></p><a name=\"SB1Patient\"> </a><a name=\"hcSB1Patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-patient.html\">Patient (AKTIN)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">Krankenversichertennummer/T123456789</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\">80636 </td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "MR"
          }]
        },
        "system" : "https://krankenhaus.example/sid/pid",
        "value" : "4711"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://fhir.de/CodeSystem/identifier-type-de-basis",
            "code" : "KVZ10"
          }]
        },
        "system" : "http://fhir.de/sid/gkv/kvid-10",
        "value" : "T123456789"
      }],
      "gender" : "male",
      "birthDate" : "1996-05-31",
      "address" : [{
        "postalCode" : "80636"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "SB1Aufenthalt",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_SB1Aufenthalt\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter SB1Aufenthalt</b></p><a name=\"SB1Aufenthalt\"> </a><a name=\"hcSB1Aufenthalt\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-aufenthalt.html\">Aufenthalt (AKTIN)</a></p></div><p><b>identifier</b>: Episodennummer/E-2024-0117-01, Fallnummer/F-2024-0117</p><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB\">ActCode: AMB</a> (ambulatory)</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/Kontaktebene abteilungskontakt}\">Abteilungskontakt</span></p><p><b>serviceType</b>: <span title=\"Codes:{http://snomed.info/sct 4525004}\">Emergency department patient visit (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>period</b>: 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</p><h3>Hospitalizations</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>AdmitSource</b></td><td><b>DischargeDisposition</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass N}\">Notfall</span></td><td><span title=\"Codes:{http://snomed.info/sct 183515008}\">Referral to physician (procedure)</span></td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
            "code" : "EPI",
            "display" : "Episodennummer"
          }]
        },
        "system" : "https://krankenhaus.example/sid/episode",
        "value" : "E-2024-0117-01"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "VN"
          }]
        },
        "system" : "https://krankenhaus.example/sid/fallnr",
        "value" : "F-2024-0117"
      }],
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "AMB"
      },
      "type" : [{
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/Kontaktebene",
          "code" : "abteilungskontakt",
          "display" : "Abteilungskontakt"
        }]
      }],
      "serviceType" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "4525004",
          "display" : "Emergency department patient visit (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "period" : {
        "start" : "2024-01-17T16:03:00+01:00",
        "end" : "2024-01-17T17:35:00+01:00"
      },
      "hospitalization" : {
        "admitSource" : {
          "coding" : [{
            "system" : "http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass",
            "code" : "N",
            "display" : "Notfall"
          }]
        },
        "dischargeDisposition" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "183515008",
            "display" : "Referral to physician (procedure)"
          }]
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:41e464cc-a7f0-49df-8b4e-687906b07c9a",
    "resource" : {
      "resourceType" : "Coverage",
      "id" : "SB1Kostentraeger",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-kostentrager"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Coverage_SB1Kostentraeger\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Coverage SB1Kostentraeger</b></p><a name=\"SB1Kostentraeger\"> </a><a name=\"hcSB1Kostentraeger\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-kostentrager.html\">Kostenträger (AKTIN)</a></p></div><p><b>status</b>: Active</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/versicherungsart-de-basis GKV}\">gesetzliche Krankenversicherung</span></p><p><b>subscriber</b>: Identifier: NamingSystemKVID/T123456789</p><p><b>beneficiary</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>payor</b>: Beispielkasse (Identifier: ArgeIkIknr/109999999)</p></div>"
      },
      "status" : "active",
      "type" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/versicherungsart-de-basis",
          "code" : "GKV"
        }]
      },
      "subscriber" : {
        "identifier" : {
          "system" : "http://fhir.de/sid/gkv/kvid-10",
          "value" : "T123456789"
        }
      },
      "beneficiary" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "payor" : [{
        "identifier" : {
          "system" : "http://fhir.de/sid/arge-ik/iknr",
          "value" : "109999999"
        },
        "display" : "Beispielkasse"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:d7cb7f46-8c45-4f2b-840f-107ed88570df",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Zuweisung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Zuweisung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Zuweisung</b></p><a name=\"SB1Zuweisung\"> </a><a name=\"hcSB1Zuweisung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-zuweisung.html\">Zuweisung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11293-8}\">Type of Referral source</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:03:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 183877003}\">Private referral (procedure)</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11293-8",
          "display" : "Type of Referral source"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:03:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "183877003",
          "display" : "Private referral (procedure)"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:c472ed03-27df-4ffd-8a4e-ac1e28bfaca9",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Transportmittel",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Transportmittel\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Transportmittel</b></p><a name=\"SB1Transportmittel\"> </a><a name=\"hcSB1Transportmittel\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-transportmittel.html\">Transportmittel (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424483007}\">Transportation details (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:03:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 260413007}\">None (qualifier value)</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "424483007",
          "display" : "Transportation details (observable entity)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:03:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "260413007",
          "display" : "None (qualifier value)"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:d8f39255-8bc4-4d32-9e33-4cd83d05ed86",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Ersteinschaetzung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Ersteinschaetzung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Ersteinschaetzung</b></p><a name=\"SB1Ersteinschaetzung\"> </a><a name=\"hcSB1Ersteinschaetzung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.html\">Ergebnis der Ersteinschätzung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 273887006}, {http://loinc.org 75616-3}\">Triage index (assessment scale)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:23:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA21587-3}\">Less urgent</span></p><p><b>method</b>: <span title=\"Codes:{http://snomed.info/sct 713009001}\">Manchester Triage System (assessment scale)</span></p><p><b>hasMember</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-f4123637-cf28-4c0f-9ad8-3557d06f420a\">Observation Manchester Triage System (observable entity)</a></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "273887006",
          "display" : "Triage index (assessment scale)"
        },
        {
          "system" : "http://loinc.org",
          "code" : "75616-3",
          "display" : "Generic five level triage system"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:23:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA21587-3",
          "display" : "Less urgent"
        }]
      },
      "method" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "713009001",
          "display" : "Manchester Triage System (assessment scale)"
        }]
      },
      "hasMember" : [{
        "reference" : "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Manchester",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Manchester\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Manchester</b></p><a name=\"SB1Manchester\"> </a><a name=\"hcSB1Manchester\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-manchester-triage-system.html\">Manchester Triage System (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 1255867001}\">Manchester Triage System (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:23:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem 4}\">normal - grün - 90 Minuten</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-1269489004}\">MTS-Präsentationsdiagramm</span></p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram 17}\">Extremitätenprobleme</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-49499008}\">MTS-Indikatoren ROT</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-25876001}\">MTS-Indikatoren ORANGE</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-103391001}\">MTS-Indikatoren GELB</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-394848005}\">MTS-Indikatoren GRÜN</span></p></blockquote></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "1255867001",
          "display" : "Manchester Triage System (observable entity)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:23:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem",
          "code" : "4",
          "display" : "normal - grün - 90 Minuten"
        }]
      },
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
            "code" : "SCTPOCC-1269489004",
            "display" : "MTS-Präsentationsdiagramm"
          }]
        },
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram",
            "code" : "17",
            "display" : "Extremitätenprobleme"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
            "code" : "SCTPOCC-49499008",
            "display" : "MTS-Indikatoren ROT"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
            "code" : "SCTPOCC-25876001",
            "display" : "MTS-Indikatoren ORANGE"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
            "code" : "SCTPOCC-103391001",
            "display" : "MTS-Indikatoren GELB"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
            "code" : "SCTPOCC-394848005",
            "display" : "MTS-Indikatoren GRÜN"
          }]
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:6fbeb385-df95-4c59-b653-a7c10da0f6b5",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB1Cedis",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB1Cedis\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB1Cedis</b></p><a name=\"SB1Cedis\"> </a><a name=\"hcSB1Cedis\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.html\">Beschwerden bei Vorstellung CEDIS (AKTIN)</a></p></div><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30 557}\">Verletzung untere Extremität</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>onset</b>: 2024-01-17 15:45:00+0100</p><p><b>note</b>: </p><blockquote><div><p>Distorsionstrauma linker Fuß beim Fußballtraining. Keine Vorerkrankungen, keine regelmäßigen Medikamente.</p>\n</div></blockquote></div>"
      },
      "code" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30",
          "code" : "557",
          "display" : "Verletzung untere Extremität"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "onsetDateTime" : "2024-01-17T15:45:00+01:00",
      "note" : [{
        "text" : "Distorsionstrauma linker Fuß beim Fußballtraining. Keine Vorerkrankungen, keine regelmäßigen Medikamente."
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:9c10c63b-4952-4944-b23b-91d4b1f858fa",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Atemfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Atemfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Atemfrequenz</b></p><a name=\"SB1Atemfrequenz\"> </a><a name=\"hcSB1Atemfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html\">Atemfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9279-1}\">Atemfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:21:00+0100</p><p><b>value</b>: 12 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9279-1"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:21:00+01:00",
      "valueQuantity" : {
        "value" : 12,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:ebe8d390-6fbb-48b1-9381-b9635dd11f07",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Herzfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Herzfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Herzfrequenz</b></p><a name=\"SB1Herzfrequenz\"> </a><a name=\"hcSB1Herzfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html\">Herzfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8867-4}\">Herzfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:21:00+0100</p><p><b>value</b>: 80 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8867-4"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:21:00+01:00",
      "valueQuantity" : {
        "value" : 80,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:2029edb9-c71f-49ff-a195-e0d9096af687",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Blutdruck",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Blutdruck\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Blutdruck</b></p><a name=\"SB1Blutdruck\"> </a><a name=\"hcSB1Blutdruck\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-blutdruck.html\">Blutdruck</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}\">Blutdruck (Liste) optional mit allen Unterbegriffen</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 16:21:00+0100</p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8480-6}\">Systolischer Blutdruck</span></p><p><b>value</b>: 130 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8462-4}\">Diastolischer Blutdruck</span></p><p><b>value</b>: 89 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "85354-9"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T16:21:00+01:00",
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 130,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8462-4"
          }]
        },
        "valueQuantity" : {
          "value" : 89,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:23d2270a-591c-4bca-a66a-562b117555f9",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB1CTSprunggelenk",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB1CTSprunggelenk\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB1CTSprunggelenk</b></p><a name=\"SB1CTSprunggelenk\"> </a><a name=\"hcSB1CTSprunggelenk\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-wildcard-therapie.html\">Wildcard: Therapie (AKTIN)</a></p></div><p><b>instantiatesUri</b>: <a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18\">https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18</a></p><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 426817008}\">CT Sprunggelenk links</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>performed</b>: 2024-01-17 16:50:00+0100</p></div>"
      },
      "instantiatesUri" : ["https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"],
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "426817008",
          "display" : "Computed tomography of left ankle (procedure)"
        }],
        "text" : "CT Sprunggelenk links"
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "performedDateTime" : "2024-01-17T16:50:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:1bca7dde-6574-4c4e-af44-b13ee8cdb265",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB1Orthese",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB1Orthese\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB1Orthese</b></p><a name=\"SB1Orthese\"> </a><a name=\"hcSB1Orthese\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-wildcard-therapie.html\">Wildcard: Therapie (AKTIN)</a></p></div><p><b>instantiatesUri</b>: <a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18\">https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18</a></p><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 228595003}\">Anlage einer Sprunggelenkorthese</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>performed</b>: 2024-01-17 17:14:00+0100</p></div>"
      },
      "instantiatesUri" : ["https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"],
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "228595003",
          "display" : "Provision of orthosis (procedure)"
        }],
        "text" : "Anlage einer Sprunggelenkorthese"
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "performedDateTime" : "2024-01-17T17:14:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:cf855a7b-ab4c-4a10-b436-dd14c2dac8e5",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "SB1Diclofenac",
      "meta" : {
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_SB1Diclofenac\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration SB1Diclofenac</b></p><a name=\"SB1Diclofenac\"> </a><a name=\"hcSB1Diclofenac\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung\">ISiKMedikationsVerabreichung</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc M01AB05}\">Diclofenac</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 17:14:00+0100</p></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "M01AB05",
          "display" : "diclofenac"
        }],
        "text" : "Diclofenac"
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "context" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T17:14:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:86840c75-fc93-4379-95c8-cf937e8e1f7e",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "SB1Ibuprofen",
      "meta" : {
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_SB1Ibuprofen\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration SB1Ibuprofen</b></p><a name=\"SB1Ibuprofen\"> </a><a name=\"hcSB1Ibuprofen\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung\">ISiKMedikationsVerabreichung</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc M01AE01}\">Ibuprofen</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 17:14:00+0100</p></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "M01AE01",
          "display" : "ibuprofen"
        }],
        "text" : "Ibuprofen"
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "context" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T17:14:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:90201801-9ad0-4f6a-b4ef-3b27e660916a",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB1Diagnose",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB1Diagnose\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB1Diagnose</b></p><a name=\"SB1Diagnose\"> </a><a name=\"hcSB1Diagnose\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-abschlussdiagnose.html\">Abschlussdiagnose (AKTIN)</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>code</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/icd-10-gm S93.48}, {http://snomed.info/sct 52781000087103}\">Distorsion oberes Sprunggelenk, Ligamentum fibulotalare anterius, inkomplett</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>recordedDate</b>: 2024-01-17 17:35:00+0100</p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "code" : {
        "coding" : [{
          "extension" : [{
            "url" : "http://fhir.de/StructureDefinition/seitenlokalisation",
            "valueCoding" : {
              "system" : "http://fhir.kbv.de/CodeSystem/KBV_CS_SFHIR_ICD_SEITENLOKALISATION",
              "code" : "L",
              "display" : "links"
            }
          }],
          "system" : "http://fhir.de/CodeSystem/bfarm/icd-10-gm",
          "version" : "2024",
          "code" : "S93.48",
          "display" : "Verstauchung und Zerrung des oberen Sprunggelenkes: Sonstige Teile"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "52781000087103",
          "display" : "Sprain of anterior talofibular ligament of left ankle (disorder)"
        }],
        "text" : "Distorsion oberes Sprunggelenk, Ligamentum fibulotalare anterius, inkomplett"
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "recordedDate" : "2024-01-17T17:35:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:c44771f1-bcc1-5053-af03-ecd5a276e642",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Unfallursache",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Unfallursache\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Unfallursache</b></p><a name=\"SB1Unfallursache\"> </a><a name=\"hcSB1Unfallursache\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallursache.html\">Unfallursache (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11375-3}\">Injury intent</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 15:45:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA14094-9}\">Unfall</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11375-3",
          "display" : "Injury intent"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T15:45:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA14094-9",
          "display" : "Unintentional"
        }],
        "text" : "Unfall"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:74f1f118-cdeb-5a77-a7f6-714dfd5776fb",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Unfallkinetik",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallkinetik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Unfallkinetik\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Unfallkinetik</b></p><a name=\"SB1Unfallkinetik\"> </a><a name=\"hcSB1Unfallkinetik\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallkinetik.html\">Unfallkinetik (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 67496-0}\">Other injury risk factors NEMSIS</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 15:45:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 74964007}\">Andere: Umknicken beim Fußballtraining</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "67496-0",
          "display" : "Other injury risk factors NEMSIS"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T15:45:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "74964007",
          "display" : "Other (qualifier value)"
        }],
        "text" : "Andere: Umknicken beim Fußballtraining"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:3ea194f6-0f6d-51c1-9c7e-b3f21357faad",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB1Unfallart",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB1Unfallart\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB1Unfallart</b></p><a name=\"SB1Unfallart\"> </a><a name=\"hcSB1Unfallart\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallart-trauma-register.html\">Unfallart TraumaRegister (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11373-8}\">Injury cause</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2\">Anonymous Patient Male, DoB: 1996-05-31 ( Krankenaktennummer: 4711)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard1.html#urn-uuid-5ea648a0-ffec-40c2-9a4d-4b3fef4035c6\">Encounter: identifier = Episodennummer: E-2024-0117-01,Fallnummer: F-2024-0117; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-17 16:03:00+0100 --&gt; 2024-01-17 17:35:00+0100</a></p><p><b>effective</b>: 2024-01-17 15:45:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://hl7.org/fhir/sid/icd-10 X59.9}\">Sonstige - andere Unfallarten</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "11373-8",
          "display" : "Injury cause"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
      },
      "encounter" : {
        "reference" : "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
      },
      "effectiveDateTime" : "2024-01-17T15:45:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://hl7.org/fhir/sid/icd-10",
          "code" : "X59.9",
          "display" : "Exposure to unspecified factor causing other and unspecified injury"
        }],
        "text" : "Sonstige - andere Unfallarten"
      }
    }
  }]
}

```
