# Beispiel Storyboard 3: Fahrradsturz (Transitionsversion, Entwurf ohne klinische Prüfung) - AKTIN Notfalldokumentation v2.0.0

## Beispiel Bundle: Beispiel Storyboard 3: Fahrradsturz (Transitionsversion, Entwurf ohne klinische Prüfung)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "aktin-beispiel-transitionsversion-storyboard3",
  "meta" : {
    "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:3c1b8282-cf5e-5041-85e1-26327ab0a875"
  },
  "type" : "document",
  "timestamp" : "2024-06-08T17:40:00+02:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:457c95aa-24ba-543c-b2c0-304d9678b9a2",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "SB3Composition",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_SB3Composition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Composition SB3Composition</b></p><a name=\"SB3Composition\"> </a><a name=\"hcSB3Composition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.html\">Composition (Episodenzusammenfassung Notaufnahmeregister)</a></p></div><p><b>status</b>: Final</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 97663-9}\">Emergency medicine Emergency department Discharge summary</span></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>date</b>: 2024-06-08 17:40:00+0200</p><p><b>author</b>: Notaufnahme Beispielklinikum</p><p><b>title</b>: Episodenzusammenfassung Notaufnahmeregister</p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "date" : "2024-06-08T17:40:00+02:00",
      "author" : [{
        "display" : "Notaufnahme Beispielklinikum"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Zuweisung durch den Rettungsdienst</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:e9cceb13-9d1a-5020-9aea-c2e19e65c1de"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Rettungswagen mit medizinischer Begleitung, Ankunft 14:58 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7"
        },
        {
          "reference" : "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b"
        }]
      },
      {
        "title" : "Zusatzmodule",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11516-2",
            "display" : "Physician Episode of care medical records"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System um 15:03 Uhr: gelb. Präsentationsdiagramm: Extremitätenprobleme</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:fe67faaa-27e9-5890-806e-03505ab9ce63"
        },
        {
          "reference" : "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Sturz mit dem Fahrrad gegen 14:05 Uhr auf ebener Strecke, Abstützen mit der ausgestreckten rechten Hand. Kein Kopfanprall, Helm getragen. Keine Vorerkrankungen, keine regelmäßigen Medikamente. Präklinisch 7,5 mg Piritramid i.v., 500 ml Vollelektrolytlösung und Schienung des rechten Unterarms.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:6c00af80-078f-5b65-82f9-8faacca2b520"
        },
        {
          "reference" : "urn:uuid:647fc30f-81c6-5abc-8aeb-75cf16f046da"
        },
        {
          "reference" : "urn:uuid:7b575ad3-2b78-5ae4-9536-ce2036eceb75"
        },
        {
          "reference" : "urn:uuid:a70f8daa-b3ec-5981-b1ba-7eeee0913b6c"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Schmerzen, Schwellung und Fehlstellung des rechten Handgelenks. Leitsymptom: Verletzung obere Extremität (CEDIS 556)</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:ece1f442-f017-5909-a84f-9f6d36a668e2"
        }]
      },
      {
        "title" : "Allergien",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "48765-2",
            "display" : "Allergies and adverse reactions Document"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Keine Allergien bekannt</div>"
        }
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 16/min, SpO2 98 %, Blutdruck 126/78 mmHg, Herzfrequenz 82/min, GCS 15, Schmerz 4 von 10</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:106cd97d-f113-5e25-9197-270b4eb67c23"
        },
        {
          "reference" : "urn:uuid:559743f0-f250-5547-9bae-11378558e62f"
        },
        {
          "reference" : "urn:uuid:2bfccc85-53ee-5c36-95c1-ebc36de33cbd"
        },
        {
          "reference" : "urn:uuid:dee5d967-ea20-5ab3-8b13-8f8530de2e88"
        },
        {
          "reference" : "urn:uuid:cc22856e-9393-5ff0-9f1b-809309b91b78"
        },
        {
          "reference" : "urn:uuid:985f0677-6b27-5078-b7e4-663d14f2112d"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Röntgen Handgelenk rechts in zwei Ebenen um 15:25 Uhr: dislozierte distale Radiusfraktur (Extensionsfraktur), keine Gelenkbeteiligung. Retentionskontrolle im Gips um 16:55 Uhr: achsgerechte Stellung.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:70583511-5f8a-5211-8cb5-936b3fc306de"
        },
        {
          "reference" : "urn:uuid:85cf007c-324e-5f27-ab27-dbbf8f3895cb"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Geschlossene Reposition in Bruchspaltanästhesie um 16:20 Uhr, Anlage einer dorsalen Unterarmgipsschiene um 16:35 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:87cac2aa-c6d3-51e4-9f38-ffa4e696e888"
        },
        {
          "reference" : "urn:uuid:c2e4085f-aea5-574b-a7e7-5a076094f045"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Metamizol 1 g i.v. um 15:10 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:30302a68-2bf6-51d0-84c5-bfe61feb13d9"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">S52.51 distale Radiusfraktur rechts, Extensionsfraktur</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:14460c34-a428-562f-b75a-cae5d338cd05"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Entlassung nach Hause um 17:40 Uhr. Wiedervorstellung in der unfallchirurgischen Sprechstunde zur Röntgenkontrolle und Entscheidung über das weitere Vorgehen.</div>"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "SB3Patient",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_SB3Patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient SB3Patient</b></p><a name=\"SB3Patient\"> </a><a name=\"hcSB3Patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-patient.html\">Patient (AKTIN)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">Krankenversichertennummer/R987654321</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\">80999 </td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "MR"
          }]
        },
        "system" : "https://krankenhaus.example/sid/pid",
        "value" : "5301"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://fhir.de/CodeSystem/identifier-type-de-basis",
            "code" : "KVZ10"
          }]
        },
        "system" : "http://fhir.de/sid/gkv/kvid-10",
        "value" : "R987654321"
      }],
      "gender" : "female",
      "birthDate" : "1989-05-03",
      "address" : [{
        "postalCode" : "80999"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "SB3Aufenthalt",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_SB3Aufenthalt\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter SB3Aufenthalt</b></p><a name=\"SB3Aufenthalt\"> </a><a name=\"hcSB3Aufenthalt\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-aufenthalt.html\">Aufenthalt (AKTIN)</a></p></div><p><b>identifier</b>: Episodennummer/E-2024-0608-03, Fallnummer/F-2024-0608</p><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB\">ActCode: AMB</a> (ambulatory)</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/Kontaktebene abteilungskontakt}\">Abteilungskontakt</span></p><p><b>serviceType</b>: <span title=\"Codes:{http://snomed.info/sct 4525004}\">Emergency department patient visit (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>episodeOfCare</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-0b5a5274-33ed-5f31-adaa-cbb7e6d18ae6\">EpisodeOfCare: identifier = Einsatznummer: 2024-0608-R-0212; status = finished; period = 2024-06-08 14:12:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>period</b>: 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</p><h3>Hospitalizations</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>AdmitSource</b></td><td><b>DischargeDisposition</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass N}\">Notfall</span></td><td><span title=\"Codes:{http://snomed.info/sct 183515008}\">Entlassung nach Hause mit Wiedervorstellung in der unfallchirurgischen Sprechstunde</span></td></tr></table></div>"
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
        "value" : "E-2024-0608-03"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "VN"
          }]
        },
        "system" : "https://krankenhaus.example/sid/fallnr",
        "value" : "F-2024-0608"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "episodeOfCare" : [{
        "reference" : "urn:uuid:0b5a5274-33ed-5f31-adaa-cbb7e6d18ae6"
      }],
      "period" : {
        "start" : "2024-06-08T14:58:00+02:00",
        "end" : "2024-06-08T17:40:00+02:00"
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
          }],
          "text" : "Entlassung nach Hause mit Wiedervorstellung in der unfallchirurgischen Sprechstunde"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:e3ae4ea4-894d-5571-9caa-ce1a1ce020e6",
    "resource" : {
      "resourceType" : "Coverage",
      "id" : "SB3Kostentraeger",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-kostentrager"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Coverage_SB3Kostentraeger\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Coverage SB3Kostentraeger</b></p><a name=\"SB3Kostentraeger\"> </a><a name=\"hcSB3Kostentraeger\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-kostentrager.html\">Kostenträger (AKTIN)</a></p></div><p><b>status</b>: Active</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/versicherungsart-de-basis GKV}\">gesetzliche Krankenversicherung</span></p><p><b>subscriber</b>: Identifier: NamingSystemKVID/R987654321</p><p><b>beneficiary</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>payor</b>: Beispielkasse (Identifier: ArgeIkIknr/109999999)</p></div>"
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
          "value" : "R987654321"
        }
      },
      "beneficiary" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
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
    "fullUrl" : "urn:uuid:e9cceb13-9d1a-5020-9aea-c2e19e65c1de",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Zuweisung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Zuweisung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Zuweisung</b></p><a name=\"SB3Zuweisung\"> </a><a name=\"hcSB3Zuweisung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-zuweisung.html\">Zuweisung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11293-8}\">Type of Referral source</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:58:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 397721007}\">Referral by emergency services (procedure)</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:58:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "397721007",
          "display" : "Referral by emergency services (procedure)"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Transportmittel",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Transportmittel\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Transportmittel</b></p><a name=\"SB3Transportmittel\"> </a><a name=\"hcSB3Transportmittel\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-transportmittel.html\">Transportmittel (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424483007}\">Transportation details (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:58:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 44613004}\">Ground transport ambulance (physical object)</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:58:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "44613004",
          "display" : "Ground transport ambulance (physical object)"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Begleitung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-medizinische-begleitung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Begleitung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Begleitung</b></p><a name=\"SB3Begleitung\"> </a><a name=\"hcSB3Begleitung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-medizinische-begleitung.html\">Medizinische Begleitung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424483007}\">Transportation details (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:58:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 715933006}\">Provision of medical patient escort (procedure)</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:58:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "715933006",
          "display" : "Provision of medical patient escort (procedure)"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:fe67faaa-27e9-5890-806e-03505ab9ce63",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Ersteinschaetzung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Ersteinschaetzung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Ersteinschaetzung</b></p><a name=\"SB3Ersteinschaetzung\"> </a><a name=\"hcSB3Ersteinschaetzung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.html\">Ergebnis der Ersteinschätzung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 273887006}, {http://loinc.org 75616-3}\">Triage index (assessment scale)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA21544-4}\">Urgent</span></p><p><b>method</b>: <span title=\"Codes:{http://snomed.info/sct 713009001}\">Manchester Triage System (assessment scale)</span></p><p><b>hasMember</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-d42a2236-cc8f-58e5-bb21-cc49bef8f63d\">Observation Manchester Triage System (observable entity)</a></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA21544-4",
          "display" : "Urgent"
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
        "reference" : "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Manchester",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Manchester\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Manchester</b></p><a name=\"SB3Manchester\"> </a><a name=\"hcSB3Manchester\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-manchester-triage-system.html\">Manchester Triage System (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 1255867001}\">Manchester Triage System (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem 3}\">dringend - gelb - 30 Minuten</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-1269489004}\">MTS-Präsentationsdiagramm</span></p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram 17}\">Extremitätenprobleme</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-49499008}\">MTS-Indikatoren ROT</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-25876001}\">MTS-Indikatoren ORANGE</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-103391001}\">MTS-Indikatoren GELB</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-394848005}\">MTS-Indikatoren GRÜN</span></p></blockquote></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem",
          "code" : "3",
          "display" : "dringend - gelb - 30 Minuten"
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
    "fullUrl" : "urn:uuid:ece1f442-f017-5909-a84f-9f6d36a668e2",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB3Cedis",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB3Cedis\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB3Cedis</b></p><a name=\"SB3Cedis\"> </a><a name=\"hcSB3Cedis\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.html\">Beschwerden bei Vorstellung CEDIS (AKTIN)</a></p></div><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30 556}\">Verletzung obere Extremität</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>onset</b>: 2024-06-08 14:05:00+0200</p><p><b>note</b>: </p><blockquote><div><p>Sturz mit dem Fahrrad auf die ausgestreckte rechte Hand. Handgelenk rechts geschwollen und fehlgestellt. Präklinisch Piritramid und Schienung.</p>\n</div></blockquote></div>"
      },
      "code" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30",
          "code" : "556",
          "display" : "Verletzung obere Extremität"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "onsetDateTime" : "2024-06-08T14:05:00+02:00",
      "note" : [{
        "text" : "Sturz mit dem Fahrrad auf die ausgestreckte rechte Hand. Handgelenk rechts geschwollen und fehlgestellt. Präklinisch Piritramid und Schienung."
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:6c00af80-078f-5b65-82f9-8faacca2b520",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Unfallursache",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Unfallursache\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Unfallursache</b></p><a name=\"SB3Unfallursache\"> </a><a name=\"hcSB3Unfallursache\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallursache.html\">Unfallursache (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11375-3}\">Injury intent</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:05:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA14094-9}\">Unfall</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:05:00+02:00",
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
    "fullUrl" : "urn:uuid:647fc30f-81c6-5abc-8aeb-75cf16f046da",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Unfallkinetik",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallkinetik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Unfallkinetik\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Unfallkinetik</b></p><a name=\"SB3Unfallkinetik\"> </a><a name=\"hcSB3Unfallkinetik\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallkinetik.html\">Unfallkinetik (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 67496-0}\">Other injury risk factors NEMSIS</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:05:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 33036003}\">Ebenerdiger Sturz</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:05:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "33036003",
          "display" : "Fall on same level (event)"
        }],
        "text" : "Ebenerdiger Sturz"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:7b575ad3-2b78-5ae4-9536-ce2036eceb75",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Fahrzeug",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Fahrzeug\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Fahrzeug</b></p><a name=\"SB3Fahrzeug\"> </a><a name=\"hcSB3Fahrzeug\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-fahrzeug-des-verunfallten.html\">Fahrzeug des Verunfallten (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen FLN-140}\">Fahrzeug des Verunfallten</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:05:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 31493009}\">Fahrrad</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen",
          "code" : "FLN-140",
          "display" : "Fahrzeug des Verunfallten"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:05:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "31493009",
          "display" : "Pedal cycle, device (physical object)"
        }],
        "text" : "Fahrrad"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:a70f8daa-b3ec-5981-b1ba-7eeee0913b6c",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Unfallart",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Unfallart\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Unfallart</b></p><a name=\"SB3Unfallart\"> </a><a name=\"hcSB3Unfallart\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-unfallart-trauma-register.html\">Unfallart TraumaRegister (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11373-8}\">Injury cause</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 14:05:00+0200</p><p><b>value</b>: <span title=\"Codes:{http://hl7.org/fhir/sid/icd-10 V19}\">Verkehr – Fahrrad</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T14:05:00+02:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://hl7.org/fhir/sid/icd-10",
          "code" : "V19",
          "display" : "Pedal cycle rider injured in other and unspecified transport accidents"
        }],
        "text" : "Verkehr – Fahrrad"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:106cd97d-f113-5e25-9197-270b4eb67c23",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Atemfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Atemfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Atemfrequenz</b></p><a name=\"SB3Atemfrequenz\"> </a><a name=\"hcSB3Atemfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html\">Atemfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9279-1}\">Atemfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: 16 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueQuantity" : {
        "value" : 16,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:559743f0-f250-5547-9bae-11378558e62f",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Sauerstoffsaettigung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Sauerstoffsaettigung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Sauerstoffsaettigung</b></p><a name=\"SB3Sauerstoffsaettigung\"> </a><a name=\"hcSB3Sauerstoffsaettigung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.html\">Pulsoximetrische Sauerstoffsättigung</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2708-6}\">Sauerstoffsättigung in arteriellem Blut</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: 98 %<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code% = '%')</span></p></div>"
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
          "code" : "2708-6"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueQuantity" : {
        "value" : 98,
        "unit" : "%",
        "system" : "http://unitsofmeasure.org",
        "code" : "%"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:2bfccc85-53ee-5c36-95c1-ebc36de33cbd",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Blutdruck",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Blutdruck\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Blutdruck</b></p><a name=\"SB3Blutdruck\"> </a><a name=\"hcSB3Blutdruck\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-blutdruck.html\">Blutdruck</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}\">Blutdruck (Liste) optional mit allen Unterbegriffen</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8480-6}\">Systolischer Blutdruck</span></p><p><b>value</b>: 126 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8462-4}\">Diastolischer Blutdruck</span></p><p><b>value</b>: 78 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 126,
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
          "value" : 78,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:dee5d967-ea20-5ab3-8b13-8f8530de2e88",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Herzfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Herzfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Herzfrequenz</b></p><a name=\"SB3Herzfrequenz\"> </a><a name=\"hcSB3Herzfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html\">Herzfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8867-4}\">Herzfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: 82 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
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
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueQuantity" : {
        "value" : 82,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:cc22856e-9393-5ff0-9f1b-809309b91b78",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3GCS",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3GCS\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3GCS</b></p><a name=\"SB3GCS\"> </a><a name=\"hcSB3GCS\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html\">Glasgow Coma Scale (GCS)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9269-2}\">Glasgow coma score total</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: 15 Punkte<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code1 = '1')</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9267-6}\">Glasgow coma score eye opening</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6556-0}\">Eyes open spontaneously</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9270-0}\">Glasgow coma score verbal</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6561-0}\">Oriented</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9268-4}\">Glasgow coma score motor</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6567-7}\">Obeys commands</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "survey"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9269-2"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueQuantity" : {
        "value" : 15,
        "unit" : "Punkte",
        "system" : "http://unitsofmeasure.org",
        "code" : "1"
      },
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "9267-6"
          }]
        },
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "LA6556-0",
            "display" : "Eyes open spontaneously"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "9270-0"
          }]
        },
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "LA6561-0",
            "display" : "Oriented"
          }]
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "9268-4"
          }]
        },
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "LA6567-7",
            "display" : "Obeys commands"
          }]
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:985f0677-6b27-5078-b7e4-663d14f2112d",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB3Schmerz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB3Schmerz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB3Schmerz</b></p><a name=\"SB3Schmerz\"> </a><a name=\"hcSB3Schmerz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-schmerz.html\">Schmerzmessung</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 225908003}, {http://loinc.org 72514-3}\">Pain score (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:03:00+0200</p><p><b>value</b>: 4 Punkte<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code{score} = '{score}')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs",
          "display" : "Vital Signs"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "225908003",
          "display" : "Pain score (observable entity)"
        },
        {
          "system" : "http://loinc.org",
          "code" : "72514-3",
          "display" : "Pain severity - 0-10 verbal numeric rating [Score] - Reported"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:03:00+02:00",
      "valueQuantity" : {
        "value" : 4,
        "unit" : "Punkte",
        "system" : "http://unitsofmeasure.org",
        "code" : "{score}"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:70583511-5f8a-5211-8cb5-936b3fc306de",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB3RoentgenHandgelenk",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-roentgen"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB3RoentgenHandgelenk\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB3RoentgenHandgelenk</b></p><a name=\"SB3RoentgenHandgelenk\"> </a><a name=\"hcSB3RoentgenHandgelenk\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-roentgen.html\">Röntgen (AKTIN)</a></p></div><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363680008}\">Radiographic imaging procedure (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>performed</b>: 2024-06-08 15:25:00+0200</p><p><b>bodySite</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion obere-extremitaet}\">Handgelenk rechts in zwei Ebenen</span></p></div>"
      },
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363680008",
          "display" : "Radiographic imaging procedure (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "performedDateTime" : "2024-06-08T15:25:00+02:00",
      "bodySite" : [{
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion",
          "code" : "obere-extremitaet",
          "display" : "Obere Extremität"
        }],
        "text" : "Handgelenk rechts in zwei Ebenen"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:85cf007c-324e-5f27-ab27-dbbf8f3895cb",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB3RoentgenKontrolle",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-roentgen"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB3RoentgenKontrolle\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB3RoentgenKontrolle</b></p><a name=\"SB3RoentgenKontrolle\"> </a><a name=\"hcSB3RoentgenKontrolle\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-roentgen.html\">Röntgen (AKTIN)</a></p></div><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363680008}\">Radiographic imaging procedure (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>performed</b>: 2024-06-08 16:55:00+0200</p><p><b>bodySite</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion obere-extremitaet}\">Retentionskontrolle Handgelenk rechts im Gips</span></p></div>"
      },
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363680008",
          "display" : "Radiographic imaging procedure (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "performedDateTime" : "2024-06-08T16:55:00+02:00",
      "bodySite" : [{
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion",
          "code" : "obere-extremitaet",
          "display" : "Obere Extremität"
        }],
        "text" : "Retentionskontrolle Handgelenk rechts im Gips"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:87cac2aa-c6d3-51e4-9f38-ffa4e696e888",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB3Reposition",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB3Reposition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB3Reposition</b></p><a name=\"SB3Reposition\"> </a><a name=\"hcSB3Reposition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-wildcard-therapie.html\">Wildcard: Therapie (AKTIN)</a></p></div><p><b>instantiatesUri</b>: <a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18\">https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18</a></p><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 87971000}\">Geschlossene Reposition der distalen Radiusfraktur rechts in Bruchspaltanästhesie</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>performed</b>: 2024-06-08 16:20:00+0200</p></div>"
      },
      "instantiatesUri" : ["https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"],
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "87971000",
          "display" : "Closed reduction of fracture of radius (procedure)"
        }],
        "text" : "Geschlossene Reposition der distalen Radiusfraktur rechts in Bruchspaltanästhesie"
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "performedDateTime" : "2024-06-08T16:20:00+02:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:c2e4085f-aea5-574b-a7e7-5a076094f045",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB3Gipsschiene",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB3Gipsschiene\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB3Gipsschiene</b></p><a name=\"SB3Gipsschiene\"> </a><a name=\"hcSB3Gipsschiene\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-wildcard-therapie.html\">Wildcard: Therapie (AKTIN)</a></p></div><p><b>instantiatesUri</b>: <a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18\">https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18</a></p><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 69737004}\">Anlage einer dorsalen Unterarmgipsschiene rechts</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>performed</b>: 2024-06-08 16:35:00+0200</p></div>"
      },
      "instantiatesUri" : ["https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"],
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "69737004",
          "display" : "Application of cast, plaster splint (procedure)"
        }],
        "text" : "Anlage einer dorsalen Unterarmgipsschiene rechts"
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "performedDateTime" : "2024-06-08T16:35:00+02:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:30302a68-2bf6-51d0-84c5-bfe61feb13d9",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "SB3Metamizol",
      "meta" : {
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_SB3Metamizol\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration SB3Metamizol</b></p><a name=\"SB3Metamizol\"> </a><a name=\"hcSB3Metamizol\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung\">ISiKMedikationsVerabreichung</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc N02BB02}\">Metamizol 1 g i.v.</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>effective</b>: 2024-06-08 15:10:00+0200</p><h3>Dosages</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>Route</b></td><td><b>Dose</b></td></tr><tr><td style=\"display: none\">*</td><td>1 g intravenös als Kurzinfusion</td><td><span title=\"Codes:{http://snomed.info/sct 47625008}\">Intravenous route (qualifier value)</span></td><td>1 g<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeg = 'g')</span></td></tr></table></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "N02BB02",
          "display" : "metamizole sodium"
        }],
        "text" : "Metamizol 1 g i.v."
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "context" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "effectiveDateTime" : "2024-06-08T15:10:00+02:00",
      "dosage" : {
        "text" : "1 g intravenös als Kurzinfusion",
        "route" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "47625008",
            "display" : "Intravenous route (qualifier value)"
          }]
        },
        "dose" : {
          "value" : 1,
          "unit" : "g",
          "system" : "http://unitsofmeasure.org",
          "code" : "g"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:14460c34-a428-562f-b75a-cae5d338cd05",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB3Diagnose",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB3Diagnose\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB3Diagnose</b></p><a name=\"SB3Diagnose\"> </a><a name=\"hcSB3Diagnose\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-abschlussdiagnose.html\">Abschlussdiagnose (AKTIN)</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>code</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/icd-10-gm S52.51}, {http://snomed.info/sct 18310001000004100}\">Distale Radiusfraktur rechts, Extensionsfraktur, geschlossen</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-36d62b4f-8efa-5578-b58f-31a987d9ae84\">Encounter: identifier = Episodennummer: E-2024-0608-03,Fallnummer: F-2024-0608; status = finished; class = ambulatory (ActCode#AMB); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-06-08 14:58:00+0200 --&gt; 2024-06-08 17:40:00+0200</a></p><p><b>recordedDate</b>: 2024-06-08 17:40:00+0200</p></div>"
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
              "code" : "R",
              "display" : "rechts"
            }
          }],
          "system" : "http://fhir.de/CodeSystem/bfarm/icd-10-gm",
          "version" : "2024",
          "code" : "S52.51",
          "display" : "Distale Fraktur des Radius: Extensionsfraktur"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "18310001000004100",
          "display" : "Fracture of distal end of right radius (disorder)"
        }],
        "text" : "Distale Radiusfraktur rechts, Extensionsfraktur, geschlossen"
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "encounter" : {
        "reference" : "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
      },
      "recordedDate" : "2024-06-08T17:40:00+02:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:0b5a5274-33ed-5f31-adaa-cbb7e6d18ae6",
    "resource" : {
      "resourceType" : "EpisodeOfCare",
      "id" : "SB3Notfallepisode",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"EpisodeOfCare_SB3Notfallepisode\"> </a><p class=\"res-header-id\"><b>Generated Narrative: EpisodeOfCare SB3Notfallepisode</b></p><a name=\"SB3Notfallepisode\"> </a><a name=\"hcSB3Notfallepisode\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-notfallepisode.html\">Notfallepisode (AKTIN)</a></p></div><p><b>identifier</b>: Einsatznummer/2024-0608-R-0212</p><p><b>status</b>: Finished</p><p><b>patient</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>period</b>: 2024-06-08 14:12:00+0200 --&gt; 2024-06-08 17:40:00+0200</p></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
            "code" : "EINSATZ",
            "display" : "Einsatznummer"
          }]
        },
        "system" : "https://leitstelle.example/sid/einsatznummer",
        "value" : "2024-0608-R-0212"
      }],
      "status" : "finished",
      "patient" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "period" : {
        "start" : "2024-06-08T14:12:00+02:00",
        "end" : "2024-06-08T17:40:00+02:00"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb",
    "resource" : {
      "resourceType" : "DocumentReference",
      "id" : "SB3Einsatzprotokoll",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-dokumentverweis-praeklinik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"DocumentReference_SB3Einsatzprotokoll\"> </a><p class=\"res-header-id\"><b>Generated Narrative: DocumentReference SB3Einsatzprotokoll</b></p><a name=\"SB3Einsatzprotokoll\"> </a><a name=\"hcSB3Einsatzprotokoll\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-dokumentverweis-praeklinik.html\">Verweis auf das Notfalleinsatzprotokoll (AKTIN)</a></p></div><p><b>masterIdentifier</b>: <a href=\"http://terminology.hl7.org/7.5.0/NamingSystem-uri.html\" title=\"As defined by RFC 3986 (http://www.ietf.org/rfc/rfc3986.txt)(with many schemes defined in many RFCs). For OIDs and UUIDs, use the URN form (urn:oid:(note: lowercase) and urn:uuid:). See http://www.ietf.org/rfc/rfc3001.txt and http://www.ietf.org/rfc/rfc4122.txt \r\n\r\nThis oid is used as an identifier II.root to indicate the the extension is an absolute URI (technically, an IRI). Typically, this is used for OIDs and GUIDs. Note that when this OID is used with OIDs and GUIDs, the II.extension should start with urn:oid or urn:uuid: \r\n\r\nNote that this OID is created to aid with interconversion between CDA and FHIR - FHIR uses urn:ietf:rfc:3986 as equivalent to this OID. URIs as identifiers appear more commonly in FHIR.\r\n\r\nThis OID may also be used in CD.codeSystem.\">Uniform Resource Identifier (URI)</a>/urn:uuid:e8abf93a-d7b4-5c45-8461-ad0926c50924</p><p><b>status</b>: Current</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 67796-3}\">EMS patient care report - version 3 Document NEMSIS</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-acdd01f1-e7c3-51c4-8a3c-ba446c768d24\">Anonymous Patient Female, DoB: 1989-05-03 ( Krankenaktennummer: 5301)</a></p><p><b>date</b>: 2024-06-08 15:02:00+0200</p><p><b>description</b>: Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212</p><blockquote><p><b>content</b></p><h3>Attachments</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ContentType</b></td><td><b>Url</b></td></tr><tr><td style=\"display: none\">*</td><td>FHIR JSON</td><td><a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://rettungsdienst.example/fhir/Bundle/e8abf93a-d7b4-5c45-8461-ad0926c50924\">https://rettungsdienst.example/fhir/Bundle/e8abf93a-d7b4-5c45-8461-ad0926c50924</a></td></tr></table></blockquote><h3>Contexts</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Encounter</b></td><td><b>Period</b></td></tr><tr><td style=\"display: none\">*</td><td>Einsatz des Rettungsdienstes (Identifier: <code>https://leitstelle.example/sid/einsatznummer</code>/2024-0608-R-0212)</td><td>2024-06-08 14:12:00+0200 --&gt; 2024-06-08 14:58:00+0200</td></tr></table></div>"
      },
      "masterIdentifier" : {
        "system" : "urn:ietf:rfc:3986",
        "value" : "urn:uuid:e8abf93a-d7b4-5c45-8461-ad0926c50924"
      },
      "status" : "current",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "67796-3",
          "display" : "EMS patient care report - version 3 Document NEMSIS"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
      },
      "date" : "2024-06-08T15:02:00+02:00",
      "description" : "Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212",
      "content" : [{
        "attachment" : {
          "contentType" : "application/fhir+json",
          "url" : "https://rettungsdienst.example/fhir/Bundle/e8abf93a-d7b4-5c45-8461-ad0926c50924"
        }
      }],
      "context" : {
        "encounter" : [{
          "identifier" : {
            "system" : "https://leitstelle.example/sid/einsatznummer",
            "value" : "2024-0608-R-0212"
          },
          "display" : "Einsatz des Rettungsdienstes"
        }],
        "period" : {
          "start" : "2024-06-08T14:12:00+02:00",
          "end" : "2024-06-08T14:58:00+02:00"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:1276f072-c82f-5d7f-b97a-87587609f233",
    "resource" : {
      "resourceType" : "Provenance",
      "id" : "SB3Herkunft",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-herkunft-praeklinik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Provenance_SB3Herkunft\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Provenance SB3Herkunft</b></p><a name=\"SB3Herkunft\"> </a><a name=\"hcSB3Herkunft\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-herkunft-praeklinik.html\">Herkunft aus der Präklinik (AKTIN)</a></p></div><p>Provenance for: </p><ul><li><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-7fbaed37-22e6-5efc-9b4b-5afd064bfde7\">Observation Transportation details (observable entity)</a></li><li><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-b26e1f41-340c-5a88-8923-686b047e4f2b\">Observation Transportation details (observable entity)</a></li></ul><p>Summary</p><table class=\"grid\"><tr><td>Recorded</td><td>2024-06-08 15:05:00+0200</td></tr></table><p><b>Agents</b></p><table class=\"grid\"><tr><td><b>who</b></td></tr><tr><td>Notaufnahme Beispielklinikum</td></tr></table><p><b>Entities</b></p><table class=\"grid\"><tr><td><b>Role</b></td><td><b>What</b></td></tr><tr><td>Source</td><td><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard3.html#urn-uuid-03d3c8b7-2460-59a7-9579-93ffc49420cb\">DocumentReference: masterIdentifier = UUID:e8abf93a-d7b4-5c45-8461-ad0926c50924; status = current; type = EMS patient care report - version 3 Document NEMSIS; date = 2024-06-08 15:02:00+0200; description = Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212</a></td></tr></table></div>"
      },
      "target" : [{
        "reference" : "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7"
      },
      {
        "reference" : "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b"
      }],
      "recorded" : "2024-06-08T15:05:00+02:00",
      "agent" : [{
        "who" : {
          "display" : "Notaufnahme Beispielklinikum"
        }
      }],
      "entity" : [{
        "role" : "source",
        "what" : {
          "reference" : "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb"
        }
      }]
    }
  }]
}

```
