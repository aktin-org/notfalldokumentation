# Beispiel Storyboard 2: Urosepsis (Transitionsversion) - AKTIN Notfalldokumentation v2.0.0

## Beispiel Bundle: Beispiel Storyboard 2: Urosepsis (Transitionsversion)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "aktin-beispiel-transitionsversion-storyboard2",
  "meta" : {
    "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:371f5b1e-3652-4ca3-8919-d9e84783d208"
  },
  "type" : "document",
  "timestamp" : "2024-01-16T21:04:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:e7be80e6-778a-4fd6-88a8-2f364d8de7f9",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "SB2Composition",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_SB2Composition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Composition SB2Composition</b></p><a name=\"SB2Composition\"> </a><a name=\"hcSB2Composition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.html\">Composition (Episodenzusammenfassung Notaufnahmeregister)</a></p></div><p><b>status</b>: Final</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 97663-9}\">Emergency medicine Emergency department Discharge summary</span></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>date</b>: 2024-01-16 21:04:00+0100</p><p><b>author</b>: Notaufnahme Beispielklinikum</p><p><b>title</b>: Episodenzusammenfassung Notaufnahmeregister</p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "date" : "2024-01-16T21:04:00+01:00",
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Einweisung durch den KV-Notdienst nach Hausbesuch im Pflegeheim</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:4df2971e-c47a-4ea1-b63d-8f4ce0c55c1b"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Rettungswagen mit medizinischer Begleitung, Ankunft 19:16 Uhr</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4"
        },
        {
          "reference" : "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System um 19:21 Uhr: orange. Präsentationsdiagramm: Generelle Indikatoren</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:17d80c2c-cb8d-460e-8e20-1d9265348a3f"
        },
        {
          "reference" : "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verschlechterung des Allgemeinzustands seit etwa zwei Tagen (CEDIS 007). Vorstellung beim Internisten um 19:30 Uhr. Bewohnerin eines Pflegeheims nach schwerem Schlaganfall. Vorerkrankungen: Diabetes mellitus Typ 2, arterieller Hypertonus, chronische Niereninsuffizienz Stadium 2. Vormedikation: Beloc zok mite, Ramipril, Furosemid, ASS, Metformin. Blasendauerkatheter bei Harninkontinenz, Katheterurin trübe, dunkel und flockig. Patientin somnolent, reagiert verzögert, zielgerichtete Kommunikation nicht möglich.</div>"
        }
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verschlechterung des Allgemeinzustands seit etwa zwei Tagen. Leitsymptom: Allgemeine Schwäche (CEDIS 007)</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:9ffa6671-86fc-4eeb-baf4-55546deb4d2e"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 22/min, SpO2 91 %, Blutdruck systolisch 93 mmHg, Herzfrequenz 111/min, GCS 3/4/5 = 12, Pupillen beidseits mittelweit mit prompter Lichtreaktion, Körperkerntemperatur 39,2 °C</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:070fe314-fcef-4ac2-893e-f0a6a6f48e0a"
        },
        {
          "reference" : "urn:uuid:c2f25500-473a-4ac7-9ab0-0fd044c8bb78"
        },
        {
          "reference" : "urn:uuid:8159d511-5c10-4e08-ad35-dd39982b82df"
        },
        {
          "reference" : "urn:uuid:07521006-84f1-449d-8208-835f13ffe3aa"
        },
        {
          "reference" : "urn:uuid:274458d0-4acf-443f-89c2-81a370b8ee2f"
        },
        {
          "reference" : "urn:uuid:d5bc3850-92a8-4960-b182-23b1f97fd0b9"
        },
        {
          "reference" : "urn:uuid:3e14d952-1d5f-4845-9f05-3cc88c2b3f98"
        },
        {
          "reference" : "urn:uuid:6cf10cf0-5ec5-45aa-b263-c9e2f02cb79d"
        },
        {
          "reference" : "urn:uuid:bbe188ed-4086-476e-947a-d60047e6e81f"
        },
        {
          "reference" : "urn:uuid:f04f3666-af40-4a1d-838b-792ef5e27390"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Laboruntersuchung des Blutes 19:40 Uhr, 12-Kanal-EKG 19:42 Uhr, kapilläre BGA 19:45 Uhr, Urinschnelltest und Urinkultur 19:50 Uhr. Befund: exsikkierte Patientin, tachykard mit Fieber und Zeichen der Sepsis.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:653131d8-27b9-4ff8-90e0-3063c4ed0c96"
        },
        {
          "reference" : "urn:uuid:044179d3-d708-458f-ae5d-7c252579577d"
        },
        {
          "reference" : "urn:uuid:4bf4b8d2-f75f-49f1-b661-97ae726cee24"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Wechsel des Blasenkatheters, Anlage von zwei Venenverweilkanülen. Keine Isolation, da kein Verdacht auf einen multiresistenten Keim.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:c27c4ef9-0c1f-427c-86ff-8549806aac0f"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Imipenem 1 g i.v., 2 l kristalloide Vollelektrolytlösung E153</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:bd5a09d0-ee04-49a9-b6b6-0016a43151d6"
        },
        {
          "reference" : "urn:uuid:73267153-77b8-487c-a86f-390b35416692"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">A41.58 nosokomiale Urosepsis, R57.2 septischer Schock</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:9a0eb0fb-288c-4110-8a63-d9461f0dd159"
        },
        {
          "reference" : "urn:uuid:943731f2-1b6b-442b-acae-7e6a93995fb1"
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
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aufnahme auf die Intensivstation des Krankenhauses um 21:04 Uhr</div>"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "SB2Patient",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_SB2Patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient SB2Patient</b></p><a name=\"SB2Patient\"> </a><a name=\"hcSB2Patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-patient.html\">Patient (AKTIN)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\">Krankenversichertennummer/E123456789</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\">01999 </td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "MR"
          }]
        },
        "system" : "https://krankenhaus.example/sid/pid",
        "value" : "4712"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://fhir.de/CodeSystem/identifier-type-de-basis",
            "code" : "KVZ10"
          }]
        },
        "system" : "http://fhir.de/sid/gkv/kvid-10",
        "value" : "E123456789"
      }],
      "gender" : "female",
      "birthDate" : "1943-09-12",
      "address" : [{
        "postalCode" : "01999"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "SB2Aufenthalt",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_SB2Aufenthalt\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter SB2Aufenthalt</b></p><a name=\"SB2Aufenthalt\"> </a><a name=\"hcSB2Aufenthalt\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-aufenthalt.html\">Aufenthalt (AKTIN)</a></p></div><p><b>identifier</b>: Episodennummer/E-2024-0116-07, Fallnummer/F-2024-0116</p><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-IMP\">ActCode: IMP</a> (inpatient encounter)</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/Kontaktebene abteilungskontakt}\">Abteilungskontakt</span></p><p><b>serviceType</b>: <span title=\"Codes:{http://snomed.info/sct 4525004}\">Emergency department patient visit (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>episodeOfCare</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-bc19b99f-f5ec-4a83-907f-3f2cbc80877f\">EpisodeOfCare: identifier = Einsatznummer: 2024-0116-R-0457; status = finished; period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>period</b>: 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</p><h3>Hospitalizations</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>AdmitSource</b></td><td><b>DischargeDisposition</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass N}\">Notfall</span></td><td><span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions 3}\">Verlegung auf die Intensivstation</span></td></tr></table></div>"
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
        "value" : "E-2024-0116-07"
      },
      {
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v2-0203",
            "code" : "VN"
          }]
        },
        "system" : "https://krankenhaus.example/sid/fallnr",
        "value" : "F-2024-0116"
      }],
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "IMP"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "episodeOfCare" : [{
        "reference" : "urn:uuid:bc19b99f-f5ec-4a83-907f-3f2cbc80877f"
      }],
      "period" : {
        "start" : "2024-01-16T19:16:00+01:00",
        "end" : "2024-01-16T21:04:00+01:00"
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
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions",
            "code" : "3",
            "display" : "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
          }],
          "text" : "Verlegung auf die Intensivstation"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:e1789804-007b-4430-abdf-14f88e124100",
    "resource" : {
      "resourceType" : "Coverage",
      "id" : "SB2Kostentraeger",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-kostentrager"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Coverage_SB2Kostentraeger\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Coverage SB2Kostentraeger</b></p><a name=\"SB2Kostentraeger\"> </a><a name=\"hcSB2Kostentraeger\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-kostentrager.html\">Kostenträger (AKTIN)</a></p></div><p><b>status</b>: Active</p><p><b>type</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/versicherungsart-de-basis GKV}\">gesetzliche Krankenversicherung</span></p><p><b>subscriber</b>: Identifier: NamingSystemKVID/E123456789</p><p><b>beneficiary</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>payor</b>: Beispielkasse (Identifier: ArgeIkIknr/109999999)</p></div>"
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
          "value" : "E123456789"
        }
      },
      "beneficiary" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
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
    "fullUrl" : "urn:uuid:4df2971e-c47a-4ea1-b63d-8f4ce0c55c1b",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Zuweisung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Zuweisung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Zuweisung</b></p><a name=\"SB2Zuweisung\"> </a><a name=\"hcSB2Zuweisung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-zuweisung.html\">Zuweisung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 11293-8}\">Type of Referral source</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser KVNDAK}\">KV-Notdienst außerhalb des Krankenhauses</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser",
          "code" : "KVNDAK",
          "display" : "KV-Notdienst außerhalb des Krankenhauses"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Transportmittel",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Transportmittel\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Transportmittel</b></p><a name=\"SB2Transportmittel\"> </a><a name=\"hcSB2Transportmittel\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-transportmittel.html\">Transportmittel (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424483007}\">Transportation details (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 44613004}\">Ground transport ambulance (physical object)</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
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
    "fullUrl" : "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Begleitung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-medizinische-begleitung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Begleitung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Begleitung</b></p><a name=\"SB2Begleitung\"> </a><a name=\"hcSB2Begleitung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-medizinische-begleitung.html\">Medizinische Begleitung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424483007}\">Transportation details (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 715933006}\">Provision of medical patient escort (procedure)</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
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
    "fullUrl" : "urn:uuid:17d80c2c-cb8d-460e-8e20-1d9265348a3f",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Ersteinschaetzung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Ersteinschaetzung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Ersteinschaetzung</b></p><a name=\"SB2Ersteinschaetzung\"> </a><a name=\"hcSB2Ersteinschaetzung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.html\">Ergebnis der Ersteinschätzung (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 273887006}, {http://loinc.org 75616-3}\">Triage index (assessment scale)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA19759-2}\">Emergent</span></p><p><b>method</b>: <span title=\"Codes:{http://snomed.info/sct 713009001}\">Manchester Triage System (assessment scale)</span></p><p><b>hasMember</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-a6fe30df-2cd7-42e5-b3c4-85e66558a3bd\">Observation Manchester Triage System (observable entity)</a></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA19759-2",
          "display" : "Emergent"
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
        "reference" : "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Manchester",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Manchester\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Manchester</b></p><a name=\"SB2Manchester\"> </a><a name=\"hcSB2Manchester\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-manchester-triage-system.html\">Manchester Triage System (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 1255867001}\">Manchester Triage System (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem 2}\">sehr dringend - orange - 10 Minuten</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-1269489004}\">MTS-Präsentationsdiagramm</span></p><p><b>value</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram 53}\">Generelle Indikatoren</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-49499008}\">MTS-Indikatoren ROT</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-25876001}\">MTS-Indikatoren ORANGE</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-103391001}\">MTS-Indikatoren GELB</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations SCTPOCC-394848005}\">MTS-Indikatoren GRÜN</span></p></blockquote></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem",
          "code" : "2",
          "display" : "sehr dringend - orange - 10 Minuten"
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
            "code" : "53",
            "display" : "Generelle Indikatoren"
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
    "fullUrl" : "urn:uuid:9ffa6671-86fc-4eeb-baf4-55546deb4d2e",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB2Cedis",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB2Cedis\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB2Cedis</b></p><a name=\"SB2Cedis\"> </a><a name=\"hcSB2Cedis\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.html\">Beschwerden bei Vorstellung CEDIS (AKTIN)</a></p></div><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30 007}\">Allgemeine Schwäche</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>onset</b>: 2024-01-14</p><p><b>note</b>: </p><blockquote><div><p>Verschlechterung des Allgemeinzustands, anamnestisch seit etwa zwei Tagen. Einweisung durch den KV-Notdienst nach Hausbesuch im Pflegeheim.</p>\n</div></blockquote></div>"
      },
      "code" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30",
          "code" : "007",
          "display" : "Allgemeine Schwäche"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "onsetDateTime" : "2024-01-14",
      "note" : [{
        "text" : "Verschlechterung des Allgemeinzustands, anamnestisch seit etwa zwei Tagen. Einweisung durch den KV-Notdienst nach Hausbesuch im Pflegeheim."
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:070fe314-fcef-4ac2-893e-f0a6a6f48e0a",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Atemfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Atemfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Atemfrequenz</b></p><a name=\"SB2Atemfrequenz\"> </a><a name=\"hcSB2Atemfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html\">Atemfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9279-1}\">Atemfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: 22 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueQuantity" : {
        "value" : 22,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:c2f25500-473a-4ac7-9ab0-0fd044c8bb78",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Sauerstoffsaettigung",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Sauerstoffsaettigung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Sauerstoffsaettigung</b></p><a name=\"SB2Sauerstoffsaettigung\"> </a><a name=\"hcSB2Sauerstoffsaettigung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.html\">Pulsoximetrische Sauerstoffsättigung</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2708-6}\">Sauerstoffsättigung in arteriellem Blut</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: 91 %<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code% = '%')</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueQuantity" : {
        "value" : 91,
        "unit" : "%",
        "system" : "http://unitsofmeasure.org",
        "code" : "%"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:8159d511-5c10-4e08-ad35-dd39982b82df",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Blutdruck",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Blutdruck\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Blutdruck</b></p><a name=\"SB2Blutdruck\"> </a><a name=\"hcSB2Blutdruck\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-blutdruck.html\">Blutdruck</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}\">Blutdruck (Liste) optional mit allen Unterbegriffen</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8480-6}\">Systolischer Blutdruck</span></p><p><b>value</b>: 93 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8462-4}\">Diastolischer Blutdruck</span></p><p><b>dataAbsentReason</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/data-absent-reason unknown}\">Unknown</span></p></blockquote></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 93,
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
        "dataAbsentReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
            "code" : "unknown"
          }]
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:07521006-84f1-449d-8208-835f13ffe3aa",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Herzfrequenz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Herzfrequenz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Herzfrequenz</b></p><a name=\"SB2Herzfrequenz\"> </a><a name=\"hcSB2Herzfrequenz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html\">Herzfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8867-4}\">Herzfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: 111 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueQuantity" : {
        "value" : 111,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:274458d0-4acf-443f-89c2-81a370b8ee2f",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2GCS",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2GCS\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2GCS</b></p><a name=\"SB2GCS\"> </a><a name=\"hcSB2GCS\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html\">Glasgow Coma Scale (GCS)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9269-2}\">Glasgow coma score total</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: 12 Punkte<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code1 = '1')</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9267-6}\">Glasgow coma score eye opening</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6555-2}\">Eye opening to verbal command</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9270-0}\">Glasgow coma score verbal</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6560-2}\">Confused</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9268-4}\">Glasgow coma score motor</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6566-9}\">Localizing pain</span></p></blockquote></div>"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueQuantity" : {
        "value" : 12,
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
            "code" : "LA6555-2",
            "display" : "Eye opening to verbal command"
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
            "code" : "LA6560-2",
            "display" : "Confused"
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
            "code" : "LA6566-9",
            "display" : "Localizing pain"
          }]
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:d5bc3850-92a8-4960-b182-23b1f97fd0b9",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2Temperatur",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2Temperatur\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2Temperatur</b></p><a name=\"SB2Temperatur\"> </a><a name=\"hcSB2Temperatur\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-korperkerntemperatur.html\">Körperkerntemperatur</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8310-5}, {http://loinc.org 8329-5}\">Körpertemperatur</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: 39.2 °C<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeCel = 'Cel')</span></p></div>"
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
          "code" : "8310-5"
        },
        {
          "system" : "http://loinc.org",
          "code" : "8329-5"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueQuantity" : {
        "value" : 39.2,
        "unit" : "°C",
        "system" : "http://unitsofmeasure.org",
        "code" : "Cel"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:3e14d952-1d5f-4845-9f05-3cc88c2b3f98",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2PupilleRechts",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2PupilleRechts\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2PupilleRechts</b></p><a name=\"SB2PupilleRechts\"> </a><a name=\"hcSB2PupilleRechts\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenweite.html\">Pupillenweite (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363953003}\">Size of pupil (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 420335002}\">Medium size pupil (finding)</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 52378001}\">Structure of pupil of right eye</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363953003",
          "display" : "Size of pupil (observable entity)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "420335002",
          "display" : "Medium size pupil (finding)"
        }]
      },
      "bodySite" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "52378001",
          "display" : "Structure of pupil of right eye"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:6cf10cf0-5ec5-45aa-b263-c9e2f02cb79d",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2PupilleLinks",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2PupilleLinks\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2PupilleLinks</b></p><a name=\"SB2PupilleLinks\"> </a><a name=\"hcSB2PupilleLinks\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenweite.html\">Pupillenweite (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363953003}\">Size of pupil (observable entity)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 420335002}\">Medium size pupil (finding)</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 16089004}\">Structure of pupil of left eye</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363953003",
          "display" : "Size of pupil (observable entity)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "420335002",
          "display" : "Medium size pupil (finding)"
        }]
      },
      "bodySite" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "16089004",
          "display" : "Structure of pupil of left eye"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:bbe188ed-4086-476e-947a-d60047e6e81f",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2PupillenreaktionRechts",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2PupillenreaktionRechts\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2PupillenreaktionRechts</b></p><a name=\"SB2PupillenreaktionRechts\"> </a><a name=\"hcSB2PupillenreaktionRechts\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenreaktion.html\">Pupillenreaktion (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 45832002}\">Pupil afferent light reaction</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA25441-9}, {http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion B}\">Reactive to light</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 52378001}\">Structure of pupil of right eye</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "45832002",
          "display" : "Pupil afferent light reaction"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA25441-9",
          "display" : "Reactive to light"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion",
          "code" : "B",
          "display" : "prompt"
        }]
      },
      "bodySite" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "52378001",
          "display" : "Structure of pupil of right eye"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:f04f3666-af40-4a1d-838b-792ef5e27390",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "SB2PupillenreaktionLinks",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_SB2PupillenreaktionLinks\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation SB2PupillenreaktionLinks</b></p><a name=\"SB2PupillenreaktionLinks\"> </a><a name=\"hcSB2PupillenreaktionLinks\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenreaktion.html\">Pupillenreaktion (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 45832002}\">Pupil afferent light reaction</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:21:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA25441-9}, {http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion B}\">Reactive to light</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 16089004}\">Structure of pupil of left eye</span></p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "45832002",
          "display" : "Pupil afferent light reaction"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T19:21:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA25441-9",
          "display" : "Reactive to light"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion",
          "code" : "B",
          "display" : "prompt"
        }]
      },
      "bodySite" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "16089004",
          "display" : "Structure of pupil of left eye"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:653131d8-27b9-4ff8-90e0-3063c4ed0c96",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "SB2BGA",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-bga-angefordert"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_SB2BGA\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest SB2BGA</b></p><a name=\"SB2BGA\"> </a><a name=\"hcSB2BGA\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-bga-angefordert.html\">BGA angefordert (AKTIN)</a></p></div><p><b>status</b>: Completed</p><p><b>intent</b>: Order</p><p><b>category</b>: <span title=\"Codes:{http://snomed.info/sct 108252007}\">Laboratory procedure (procedure)</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 278297009}\">Blood gas analysis (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>authoredOn</b>: 2024-01-16 19:45:00+0100</p></div>"
      },
      "status" : "completed",
      "intent" : "order",
      "category" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "108252007",
          "display" : "Laboratory procedure (procedure)"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "278297009",
          "display" : "Blood gas analysis (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "authoredOn" : "2024-01-16T19:45:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:044179d3-d708-458f-ae5d-7c252579577d",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "SB2EKG",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-ekg-angefordert"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_SB2EKG\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest SB2EKG</b></p><a name=\"SB2EKG\"> </a><a name=\"hcSB2EKG\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-ekg-angefordert.html\">EKG angefordert (AKTIN)</a></p></div><p><b>status</b>: Completed</p><p><b>intent</b>: Order</p><p><b>category</b>: <span title=\"Codes:{http://snomed.info/sct 118797008}\">Procedure on heart (procedure)</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 29303009}\">Electrocardiographic procedure (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>authoredOn</b>: 2024-01-16 19:42:00+0100</p></div>"
      },
      "status" : "completed",
      "intent" : "order",
      "category" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "118797008",
          "display" : "Procedure on heart (procedure)"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "29303009",
          "display" : "Electrocardiographic procedure (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "authoredOn" : "2024-01-16T19:42:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:4bf4b8d2-f75f-49f1-b661-97ae726cee24",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "SB2Mikrobiologie",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-mikrobiologie-angefordert"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_SB2Mikrobiologie\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest SB2Mikrobiologie</b></p><a name=\"SB2Mikrobiologie\"> </a><a name=\"hcSB2Mikrobiologie\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-mikrobiologie-angefordert.html\">Mikrobiologie angefordert (AKTIN)</a></p></div><p><b>status</b>: Completed</p><p><b>intent</b>: Order</p><p><b>category</b>: <span title=\"Codes:{http://snomed.info/sct 108252007}\">Laboratory procedure (procedure)</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 19851009}\">Microbiology procedure (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>authoredOn</b>: 2024-01-16 19:50:00+0100</p></div>"
      },
      "status" : "completed",
      "intent" : "order",
      "category" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "108252007",
          "display" : "Laboratory procedure (procedure)"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "19851009",
          "display" : "Microbiology procedure (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "authoredOn" : "2024-01-16T19:50:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:c27c4ef9-0c1f-427c-86ff-8549806aac0f",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "SB2Isolation",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_SB2Isolation\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure SB2Isolation</b></p><a name=\"SB2Isolation\"> </a><a name=\"hcSB2Isolation\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-isolation.html\">Isolation (AKTIN)</a></p></div><p><b>status</b>: Not Done</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 40174006}\">Isolation procedure (procedure)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p></div>"
      },
      "status" : "not-done",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "40174006",
          "display" : "Isolation procedure (procedure)"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:bd5a09d0-ee04-49a9-b6b6-0016a43151d6",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "SB2Imipenem",
      "meta" : {
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_SB2Imipenem\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration SB2Imipenem</b></p><a name=\"SB2Imipenem\"> </a><a name=\"hcSB2Imipenem\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung\">ISiKMedikationsVerabreichung</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc J01DH51}\">Imipenem 1 g i.v.</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 20:00:00+0100</p><h3>Dosages</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>Route</b></td><td><b>Dose</b></td></tr><tr><td style=\"display: none\">*</td><td>1 g intravenös</td><td><span title=\"Codes:{http://snomed.info/sct 47625008}\">Intravenous route (qualifier value)</span></td><td>1 g<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeg = 'g')</span></td></tr></table></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "J01DH51",
          "display" : "imipenem and cilastatin"
        }],
        "text" : "Imipenem 1 g i.v."
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "context" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectiveDateTime" : "2024-01-16T20:00:00+01:00",
      "dosage" : {
        "text" : "1 g intravenös",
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
    "fullUrl" : "urn:uuid:73267153-77b8-487c-a86f-390b35416692",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "SB2Vollelektrolytloesung",
      "meta" : {
        "profile" : ["https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_SB2Vollelektrolytloesung\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration SB2Vollelektrolytloesung</b></p><a name=\"SB2Vollelektrolytloesung\"> </a><a name=\"hcSB2Vollelektrolytloesung\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"https://simplifier.net/resolve?scope=de.gematik.isik@6.0.0&amp;canonical=https://gematik.de/fhir/isik/StructureDefinition/ISiKMedikationsVerabreichung\">ISiKMedikationsVerabreichung</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc B05BB01}\">Kristalloide Vollelektrolytlösung E153</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>effective</b>: 2024-01-16 20:00:00+0100 --&gt; 2024-01-16 21:04:00+0100</p><h3>Dosages</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>Route</b></td><td><b>Dose</b></td></tr><tr><td style=\"display: none\">*</td><td>2 l intravenös</td><td><span title=\"Codes:{http://snomed.info/sct 47625008}\">Intravenous route (qualifier value)</span></td><td>2 l<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeL = 'L')</span></td></tr></table></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "B05BB01",
          "display" : "electrolytes"
        }],
        "text" : "Kristalloide Vollelektrolytlösung E153"
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "context" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "effectivePeriod" : {
        "start" : "2024-01-16T20:00:00+01:00",
        "end" : "2024-01-16T21:04:00+01:00"
      },
      "dosage" : {
        "text" : "2 l intravenös",
        "route" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "47625008",
            "display" : "Intravenous route (qualifier value)"
          }]
        },
        "dose" : {
          "value" : 2,
          "unit" : "l",
          "system" : "http://unitsofmeasure.org",
          "code" : "L"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:9a0eb0fb-288c-4110-8a63-d9461f0dd159",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB2DiagnoseSepsis",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB2DiagnoseSepsis\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB2DiagnoseSepsis</b></p><a name=\"SB2DiagnoseSepsis\"> </a><a name=\"hcSB2DiagnoseSepsis\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-abschlussdiagnose.html\">Abschlussdiagnose (AKTIN)</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>code</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/icd-10-gm A41.58}\">Nosokomiale Urosepsis</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>recordedDate</b>: 2024-01-16 21:04:00+0100</p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "code" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/icd-10-gm",
          "version" : "2024",
          "code" : "A41.58",
          "display" : "Sepsis: Sonstige gramnegative Erreger"
        }],
        "text" : "Nosokomiale Urosepsis"
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "recordedDate" : "2024-01-16T21:04:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:943731f2-1b6b-442b-acae-7e6a93995fb1",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "SB2DiagnoseSchock",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_SB2DiagnoseSchock\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition SB2DiagnoseSchock</b></p><a name=\"SB2DiagnoseSchock\"> </a><a name=\"hcSB2DiagnoseSchock\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-abschlussdiagnose.html\">Abschlussdiagnose (AKTIN)</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>code</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/icd-10-gm R57.2}\">Septischer Schock</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-9dfb916b-3569-4064-baeb-21f071ab69fa\">Encounter: identifier = Episodennummer: E-2024-0116-07,Fallnummer: F-2024-0116; status = finished; class = inpatient encounter (ActCode#IMP); type = Abteilungskontakt; serviceType = Emergency department patient visit (procedure); period = 2024-01-16 19:16:00+0100 --&gt; 2024-01-16 21:04:00+0100</a></p><p><b>recordedDate</b>: 2024-01-16 21:04:00+0100</p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "code" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/icd-10-gm",
          "version" : "2024",
          "code" : "R57.2",
          "display" : "Septischer Schock"
        }],
        "text" : "Septischer Schock"
      },
      "subject" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "encounter" : {
        "reference" : "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
      },
      "recordedDate" : "2024-01-16T21:04:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:bc19b99f-f5ec-4a83-907f-3f2cbc80877f",
    "resource" : {
      "resourceType" : "EpisodeOfCare",
      "id" : "SB2Notfallepisode",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"EpisodeOfCare_SB2Notfallepisode\"> </a><p class=\"res-header-id\"><b>Generated Narrative: EpisodeOfCare SB2Notfallepisode</b></p><a name=\"SB2Notfallepisode\"> </a><a name=\"hcSB2Notfallepisode\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-notfallepisode.html\">Notfallepisode (AKTIN)</a></p></div><p><b>identifier</b>: Einsatznummer/2024-0116-R-0457</p><p><b>status</b>: Finished</p><p><b>patient</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>period</b>: 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 21:04:00+0100</p></div>"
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
        "value" : "2024-0116-R-0457"
      }],
      "status" : "finished",
      "patient" : {
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "period" : {
        "start" : "2024-01-16T18:38:00+01:00",
        "end" : "2024-01-16T21:04:00+01:00"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897",
    "resource" : {
      "resourceType" : "DocumentReference",
      "id" : "SB2Einsatzprotokoll",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-dokumentverweis-praeklinik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"DocumentReference_SB2Einsatzprotokoll\"> </a><p class=\"res-header-id\"><b>Generated Narrative: DocumentReference SB2Einsatzprotokoll</b></p><a name=\"SB2Einsatzprotokoll\"> </a><a name=\"hcSB2Einsatzprotokoll\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-dokumentverweis-praeklinik.html\">Verweis auf das Notfalleinsatzprotokoll (AKTIN)</a></p></div><p><b>masterIdentifier</b>: <a href=\"http://terminology.hl7.org/7.5.0/NamingSystem-uri.html\" title=\"As defined by RFC 3986 (http://www.ietf.org/rfc/rfc3986.txt)(with many schemes defined in many RFCs). For OIDs and UUIDs, use the URN form (urn:oid:(note: lowercase) and urn:uuid:). See http://www.ietf.org/rfc/rfc3001.txt and http://www.ietf.org/rfc/rfc4122.txt \r\n\r\nThis oid is used as an identifier II.root to indicate the the extension is an absolute URI (technically, an IRI). Typically, this is used for OIDs and GUIDs. Note that when this OID is used with OIDs and GUIDs, the II.extension should start with urn:oid or urn:uuid: \r\n\r\nNote that this OID is created to aid with interconversion between CDA and FHIR - FHIR uses urn:ietf:rfc:3986 as equivalent to this OID. URIs as identifiers appear more commonly in FHIR.\r\n\r\nThis OID may also be used in CD.codeSystem.\">Uniform Resource Identifier (URI)</a>/urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407</p><p><b>status</b>: Current</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 67796-3}\">EMS patient care report - version 3 Document NEMSIS</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-6fd08c8f-731f-4354-815a-63692d0faf11\">Anonymous Patient Female, DoB: 1943-09-12 ( Krankenaktennummer: 4712)</a></p><p><b>date</b>: 2024-01-16 19:18:00+0100</p><p><b>description</b>: Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457</p><blockquote><p><b>content</b></p><h3>Attachments</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>ContentType</b></td><td><b>Url</b></td></tr><tr><td style=\"display: none\">*</td><td>FHIR JSON</td><td><a href=\"https://simplifier.net/resolve?scope=de.ihe-d.terminology@3.0.1&amp;canonical=https://rettungsdienst.example/fhir/Bundle/2c620f72-5611-4bb8-8e7b-de7124c98407\">https://rettungsdienst.example/fhir/Bundle/2c620f72-5611-4bb8-8e7b-de7124c98407</a></td></tr></table></blockquote><h3>Contexts</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Encounter</b></td><td><b>Period</b></td></tr><tr><td style=\"display: none\">*</td><td>Einsatz des Rettungsdienstes (Identifier: <code>https://leitstelle.example/sid/einsatznummer</code>/2024-0116-R-0457)</td><td>2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</td></tr></table></div>"
      },
      "masterIdentifier" : {
        "system" : "urn:ietf:rfc:3986",
        "value" : "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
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
        "reference" : "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
      },
      "date" : "2024-01-16T19:18:00+01:00",
      "description" : "Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457",
      "content" : [{
        "attachment" : {
          "contentType" : "application/fhir+json",
          "url" : "https://rettungsdienst.example/fhir/Bundle/2c620f72-5611-4bb8-8e7b-de7124c98407"
        }
      }],
      "context" : {
        "encounter" : [{
          "identifier" : {
            "system" : "https://leitstelle.example/sid/einsatznummer",
            "value" : "2024-0116-R-0457"
          },
          "display" : "Einsatz des Rettungsdienstes"
        }],
        "period" : {
          "start" : "2024-01-16T18:38:00+01:00",
          "end" : "2024-01-16T19:16:00+01:00"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:a8f30aef-e744-4470-bcb3-1602d75c65ab",
    "resource" : {
      "resourceType" : "Provenance",
      "id" : "SB2Herkunft",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-herkunft-praeklinik"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Provenance_SB2Herkunft\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Provenance SB2Herkunft</b></p><a name=\"SB2Herkunft\"> </a><a name=\"hcSB2Herkunft\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-herkunft-praeklinik.html\">Herkunft aus der Präklinik (AKTIN)</a></p></div><p>Provenance for: </p><ul><li><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-cbbe07a0-58db-49ad-8df3-67418ac476f4\">Observation Transportation details (observable entity)</a></li><li><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-db50dabf-260f-4a70-9709-bfbe5681e16a\">Observation Transportation details (observable entity)</a></li></ul><p>Summary</p><table class=\"grid\"><tr><td>Recorded</td><td>2024-01-16 19:20:00+0100</td></tr></table><p><b>Agents</b></p><table class=\"grid\"><tr><td><b>who</b></td></tr><tr><td>Notaufnahme Beispielklinikum</td></tr></table><p><b>Entities</b></p><table class=\"grid\"><tr><td><b>Role</b></td><td><b>What</b></td></tr><tr><td>Source</td><td><a href=\"Bundle-aktin-beispiel-transitionsversion-storyboard2.html#urn-uuid-83daafe0-4692-4091-85fa-a88001fe2897\">DocumentReference: masterIdentifier = UUID:2c620f72-5611-4bb8-8e7b-de7124c98407; status = current; type = EMS patient care report - version 3 Document NEMSIS; date = 2024-01-16 19:18:00+0100; description = Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457</a></td></tr></table></div>"
      },
      "target" : [{
        "reference" : "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4"
      },
      {
        "reference" : "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a"
      }],
      "recorded" : "2024-01-16T19:20:00+01:00",
      "agent" : [{
        "who" : {
          "display" : "Notaufnahme Beispielklinikum"
        }
      }],
      "entity" : [{
        "role" : "source",
        "what" : {
          "reference" : "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897"
        }
      }]
    }
  }]
}

```
