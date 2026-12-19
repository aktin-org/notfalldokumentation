# Beispiel Präklinik zum Storyboard 2: Urosepsis (Präklinische Episodenzusammenfassung) - AKTIN Notfalldokumentation v2.0.0

## Beispiel Bundle: Beispiel Präklinik zum Storyboard 2: Urosepsis (Präklinische Episodenzusammenfassung)



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "aktin-beispiel-prae-storyboard2",
  "meta" : {
    "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bundle-episodenzusammenfassung"]
  },
  "identifier" : {
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
  },
  "type" : "document",
  "timestamp" : "2024-01-16T19:18:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:5b616c52-1a73-5a39-b36c-bc0d95fc6d21",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "PSB2Composition",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-episodenzusammenfassung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_PSB2Composition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Composition PSB2Composition</b></p><a name=\"PSB2Composition\"> </a><a name=\"hcPSB2Composition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-episodenzusammenfassung.html\">Composition (Präklinische Episodenzusammenfassung)</a></p></div><p><b>identifier</b>: <a href=\"http://terminology.hl7.org/7.5.0/NamingSystem-uri.html\" title=\"As defined by RFC 3986 (http://www.ietf.org/rfc/rfc3986.txt)(with many schemes defined in many RFCs). For OIDs and UUIDs, use the URN form (urn:oid:(note: lowercase) and urn:uuid:). See http://www.ietf.org/rfc/rfc3001.txt and http://www.ietf.org/rfc/rfc4122.txt \r\n\r\nThis oid is used as an identifier II.root to indicate the the extension is an absolute URI (technically, an IRI). Typically, this is used for OIDs and GUIDs. Note that when this OID is used with OIDs and GUIDs, the II.extension should start with urn:oid or urn:uuid: \r\n\r\nNote that this OID is created to aid with interconversion between CDA and FHIR - FHIR uses urn:ietf:rfc:3986 as equivalent to this OID. URIs as identifiers appear more commonly in FHIR.\r\n\r\nThis OID may also be used in CD.codeSystem.\">Uniform Resource Identifier (URI)</a>/urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407</p><p><b>status</b>: Preliminary</p><p><b>type</b>: <span title=\"Codes:{http://loinc.org 67796-3}\">EMS patient care report - version 3 Document NEMSIS</span></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>date</b>: 2024-01-16 19:18:00+0100</p><p><b>author</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-bec29895-8bed-57b9-af9a-cf0f839ac877\">Unnamed Organization (Projekt-ID: RW-0815-03)</a></p><p><b>title</b>: Präklinische Episodenzusammenfassung</p></div>"
      },
      "identifier" : {
        "system" : "urn:ietf:rfc:3986",
        "value" : "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
      },
      "status" : "preliminary",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "67796-3",
          "display" : "EMS patient care report - version 3 Document NEMSIS"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "date" : "2024-01-16T19:18:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877"
      }],
      "title" : "Präklinische Episodenzusammenfassung",
      "section" : [{
        "title" : "Vitalparameter und Scores",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8716-3",
            "display" : "Vital signs"
          }],
          "text" : "Vitalparameter und Scores"
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Erstbefund 18:49 Uhr: Atemfrequenz 24/min, SpO2 89 % bei Raumluft, Blutdruck 90/55 mmHg, Herzfrequenz 112/min, Temperatur 38,9 °C, Blutzucker 148 mg/dl, GCS 12, qSOFA 3. Abschlussbefund 19:16 Uhr: Atemfrequenz 22/min, SpO2 93 % unter Sauerstoff, Blutdruck 95/58 mmHg, Herzfrequenz 106/min, GCS 12. Alter 80 Jahre.</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:d7439293-a0fc-588b-baac-86d9c2c884c9"
        },
        {
          "reference" : "urn:uuid:30ab8cdf-c784-5ac8-bf20-182912fba46e"
        },
        {
          "reference" : "urn:uuid:1304ed3b-bd82-581f-b4f3-c3b518613cd6"
        },
        {
          "reference" : "urn:uuid:77a704b0-14f0-5511-a277-604483797899"
        },
        {
          "reference" : "urn:uuid:bc0730e3-6055-5234-9c2d-25cdcef71bf3"
        },
        {
          "reference" : "urn:uuid:70bd54ed-4d19-54c8-86a8-ba41e4a2d5ed"
        },
        {
          "reference" : "urn:uuid:1fcf33cd-006c-5105-aefc-035097f99335"
        },
        {
          "reference" : "urn:uuid:20fc06f9-c7a5-5f02-ba0b-36ed5767c762"
        },
        {
          "reference" : "urn:uuid:56b0a05a-9fa8-5b51-898b-1487d63d091b"
        },
        {
          "reference" : "urn:uuid:c5a86538-bcd7-57e6-b956-6759f35d3bef"
        },
        {
          "reference" : "urn:uuid:25ca8616-8dcd-523a-a2a7-95fe45691323"
        },
        {
          "reference" : "urn:uuid:b30fdae7-7534-5ae9-9383-4c7f649d26d8"
        },
        {
          "reference" : "urn:uuid:6a158417-8b87-5f84-9f03-8aaaf74d8bfa"
        },
        {
          "reference" : "urn:uuid:b5f87a96-3c29-5413-ac68-c3889b7dda02"
        },
        {
          "reference" : "urn:uuid:79c8137f-51f6-5efc-ba1a-ad8d7537037e"
        },
        {
          "reference" : "urn:uuid:16661405-8969-5d5b-a3f9-be13e9d34776"
        }]
      },
      {
        "title" : "Befunde",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "29545-1",
            "display" : "Physical findings note"
          }],
          "text" : "Befunde"
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Bewusstseinslage im Erstbefund und im Abschlussbefund: reagiert auf Ansprache. Pupillen im Erstbefund beidseits mittelweit, Lichtreaktion beidseits prompt</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:cbd5a4d2-af69-5f5b-b5d6-de96c711e957"
        },
        {
          "reference" : "urn:uuid:7a6b213e-b1f6-5fb8-9f92-ef0302e18cb9"
        },
        {
          "reference" : "urn:uuid:0d6f3a52-5c0e-4b7e-9a41-2f8f1c3e7a10"
        },
        {
          "reference" : "urn:uuid:8b1e6c74-93a2-4d5f-b0c6-71e2a4d95f33"
        },
        {
          "reference" : "urn:uuid:c47a9e15-2b68-4f03-8d7a-5e916b0c2d48"
        },
        {
          "reference" : "urn:uuid:f2905b83-6e1d-4c97-a35b-0d48c7e61a92"
        }]
      },
      {
        "title" : "Verdachtsdiagnosen",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "67666-8",
            "display" : "EMS situation Narrative NEMSIS"
          }],
          "text" : "Verdachtsdiagnosen"
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verdachtsdiagnose: Sepsis / septischer Schock</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:6b33c15e-0d8b-563c-bb71-00866d14e081"
        }]
      },
      {
        "title" : "Medikation",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "87232-5",
            "display" : "Medication administration.brief"
          }],
          "text" : "Medikation"
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Vollelektrolytlösung 500 ml intravenös</div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:b7213706-7401-5096-b7ce-2d536b53820b"
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "PSB2Patient",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_PSB2Patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient PSB2Patient</b></p><a name=\"PSB2Patient\"> </a><a name=\"hcPSB2Patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-patient.html\">Patient (AKTIN)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\">01999 </td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://fhir.de/CodeSystem/identifier-type-de-basis",
            "code" : "KVZ10"
          }]
        },
        "system" : "http://fhir.de/sid/gkv/kvid-10",
        "value" : "E123456789"
      }],
      "name" : [{
        "use" : "official",
        "family" : "Meier",
        "given" : ["Erna"]
      }],
      "gender" : "female",
      "birthDate" : "1943-09-12",
      "address" : [{
        "postalCode" : "01999"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "PSB2Einsatz",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-einsatz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_PSB2Einsatz\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter PSB2Einsatz</b></p><a name=\"PSB2Einsatz\"> </a><a name=\"hcPSB2Einsatz\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-einsatz.html\">Notfalleinsatz (Präklinik)</a></p></div><p><b>identifier</b>: 2024-0116-R-0457</p><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-FLD\">ActCode: FLD</a> (field)</p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>episodeOfCare</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-30450cb7-e40b-5cb4-bfa0-64bccd0fa7b5\">EpisodeOfCare: identifier = Einsatznummer: 2024-0116-R-0457; status = active; period = 2024-01-16 18:38:00+0100 --&gt; (ongoing)</a></p><p><b>period</b>: 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</p><p><b>serviceProvider</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-bec29895-8bed-57b9-af9a-cf0f839ac877\">Unnamed Organization (Projekt-ID: RW-0815-03)</a></p></div>"
      },
      "identifier" : [{
        "value" : "2024-0116-R-0457"
      }],
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "FLD",
        "display" : "field"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "episodeOfCare" : [{
        "reference" : "urn:uuid:30450cb7-e40b-5cb4-bfa0-64bccd0fa7b5"
      }],
      "period" : {
        "start" : "2024-01-16T18:38:00+01:00",
        "end" : "2024-01-16T19:16:00+01:00"
      },
      "serviceProvider" : {
        "reference" : "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "PSB2Standort",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-standort"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_PSB2Standort\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization PSB2Standort</b></p><a name=\"PSB2Standort\"> </a><a name=\"hcPSB2Standort\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-standort.html\">Standort des Rettungsmittels (Präklinik)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Unnamed Organization (Projekt-ID: RW-0815-03)</p><hr/></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
            "code" : "PROJEKT",
            "display" : "Projekt-ID"
          }]
        },
        "value" : "RW-0815-03"
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:30450cb7-e40b-5cb4-bfa0-64bccd0fa7b5",
    "resource" : {
      "resourceType" : "EpisodeOfCare",
      "id" : "PSB2Notfallepisode",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"EpisodeOfCare_PSB2Notfallepisode\"> </a><p class=\"res-header-id\"><b>Generated Narrative: EpisodeOfCare PSB2Notfallepisode</b></p><a name=\"PSB2Notfallepisode\"> </a><a name=\"hcPSB2Notfallepisode\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-notfallepisode.html\">Notfallepisode (AKTIN)</a></p></div><p><b>identifier</b>: Einsatznummer/2024-0116-R-0457</p><p><b>status</b>: Active</p><p><b>patient</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>period</b>: 2024-01-16 18:38:00+0100 --&gt; (ongoing)</p></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
            "code" : "EINSATZ",
            "display" : "Einsatznummer"
          }]
        },
        "value" : "2024-0116-R-0457"
      }],
      "status" : "active",
      "patient" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "period" : {
        "start" : "2024-01-16T18:38:00+01:00"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:cbd5a4d2-af69-5f5b-b5d6-de96c711e957",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2BewusstseinErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bewusstseinslage"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2BewusstseinErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2BewusstseinErst</b></p><a name=\"PSB2BewusstseinErst\"> </a><a name=\"hcPSB2BewusstseinErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-bewusstseinslage.html\">Bewusstseinslage (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 6942003}\">Bewusstseinslage</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 300202002}, {http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage 03}\">reagiert auf Ansprache</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "6942003",
          "display" : "Level of consciousness"
        }],
        "text" : "Bewusstseinslage"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "300202002",
          "display" : "Responds to voice"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage",
          "code" : "03"
        }],
        "text" : "reagiert auf Ansprache"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:d7439293-a0fc-588b-baac-86d9c2c884c9",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2GCSErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2GCSErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2GCSErst</b></p><a name=\"PSB2GCSErst\"> </a><a name=\"hcPSB2GCSErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html\">Glasgow Coma Scale (GCS)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9269-2}, {http://snomed.info/sct 248241002}\">Glasgow Coma Scale (GCS)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 12 Punkte<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code1 = '1')</span></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9267-6}\">Glasgow coma score eye opening</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6555-2}\">Eye opening to verbal command</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9270-0}\">Glasgow coma score verbal</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6560-2}\">Confused</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9268-4}\">Glasgow coma score motor</span></p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA6566-9}\">Localizing pain</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "survey"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9269-2"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "248241002",
          "display" : "Glasgow coma score (observable entity)"
        }],
        "text" : "Glasgow Coma Scale (GCS)"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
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
    "fullUrl" : "urn:uuid:30ab8cdf-c784-5ac8-bf20-182912fba46e",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2AtemfrequenzErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2AtemfrequenzErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2AtemfrequenzErst</b></p><a name=\"PSB2AtemfrequenzErst\"> </a><a name=\"hcPSB2AtemfrequenzErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html\">Atemfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9279-1}, {http://snomed.info/sct 86290005}\">Atemfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 24 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9279-1"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "86290005",
          "display" : "Respiratory rate (observable entity)"
        }],
        "text" : "Atemfrequenz"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 24,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:1304ed3b-bd82-581f-b4f3-c3b518613cd6",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2SpO2Erst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2SpO2Erst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2SpO2Erst</b></p><a name=\"PSB2SpO2Erst\"> </a><a name=\"hcPSB2SpO2Erst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.html\">Pulsoximetrische Sauerstoffsättigung</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2708-6}, {http://snomed.info/sct 442476006}\">Pulsoximetrische Sauerstoffsättigung</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 89 %<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code% = '%')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "2708-6"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "442476006",
          "display" : "Arterial oxygen saturation (observable entity)"
        }],
        "text" : "Pulsoximetrische Sauerstoffsättigung"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 89,
        "unit" : "%",
        "system" : "http://unitsofmeasure.org",
        "code" : "%"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:77a704b0-14f0-5511-a277-604483797899",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2SpO2RaumluftErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-spo2-raumluft"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2SpO2RaumluftErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2SpO2RaumluftErst</b></p><a name=\"PSB2SpO2RaumluftErst\"> </a><a name=\"hcPSB2SpO2RaumluftErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-spo2-raumluft.html\">SpO₂ bei Raumluft gemessen (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 722742002}\">Breathing room air</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: true</p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "722742002",
          "display" : "Breathing room air"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueBoolean" : true
    }
  },
  {
    "fullUrl" : "urn:uuid:bc0730e3-6055-5234-9c2d-25cdcef71bf3",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2BlutdruckErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2BlutdruckErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2BlutdruckErst</b></p><a name=\"PSB2BlutdruckErst\"> </a><a name=\"hcPSB2BlutdruckErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-blutdruck.html\">Blutdruck</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}, {http://snomed.info/sct 75367002}\">Blutdruck</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 271649006}, {http://loinc.org 8480-6}\">Systolic blood pressure (observable entity)</span></p><p><b>value</b>: 90 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 271650006}, {http://loinc.org 8462-4}\">Diastolic blood pressure (observable entity)</span></p><p><b>value</b>: 55 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "85354-9"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "75367002"
        }],
        "text" : "Blutdruck"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "271649006",
            "display" : "Systolic blood pressure (observable entity)"
          },
          {
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 90,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "271650006",
            "display" : "Diastolic blood pressure (observable entity)"
          },
          {
            "system" : "http://loinc.org",
            "code" : "8462-4"
          }]
        },
        "valueQuantity" : {
          "value" : 55,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:70bd54ed-4d19-54c8-86a8-ba41e4a2d5ed",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2HerzfrequenzErst",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2HerzfrequenzErst\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2HerzfrequenzErst</b></p><a name=\"PSB2HerzfrequenzErst\"> </a><a name=\"hcPSB2HerzfrequenzErst\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html\">Herzfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8867-4}, {http://snomed.info/sct 364075005}\">Herzfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 112 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8867-4"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "364075005",
          "display" : "Heart rate (observable entity)"
        }],
        "text" : "Herzfrequenz"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 112,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:1fcf33cd-006c-5105-aefc-035097f99335",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2Temperatur",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2Temperatur\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2Temperatur</b></p><a name=\"PSB2Temperatur\"> </a><a name=\"hcPSB2Temperatur\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-korperkerntemperatur.html\">Körperkerntemperatur</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8310-5}, {http://snomed.info/sct 276885007}, {http://loinc.org 8329-5}\">Körperkerntemperatur</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 38.9 °C<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codeCel = 'Cel')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8310-5"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "276885007",
          "display" : "Core body temperature (observable entity)"
        },
        {
          "system" : "http://loinc.org",
          "code" : "8329-5"
        }],
        "text" : "Körperkerntemperatur"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 38.9,
        "unit" : "°C",
        "system" : "http://unitsofmeasure.org",
        "code" : "Cel"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:20fc06f9-c7a5-5f02-ba0b-36ed5767c762",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2Blutzucker",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-blutzucker"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2Blutzucker\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2Blutzucker</b></p><a name=\"PSB2Blutzucker\"> </a><a name=\"hcPSB2Blutzucker\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-blutzucker.html\">Blutzucker (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category laboratory}\">Laboratory</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 434912009}\">Blood glucose concentration</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 148 mg/dl<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemg/dL = 'mg/dL')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "laboratory"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "434912009",
          "display" : "Blood glucose concentration"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 148,
        "unit" : "mg/dl",
        "system" : "http://unitsofmeasure.org",
        "code" : "mg/dL"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:56b0a05a-9fa8-5b51-898b-1487d63d091b",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2qSOFA",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-qsofa"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2qSOFA\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2qSOFA</b></p><a name=\"PSB2qSOFA\"> </a><a name=\"hcPSB2qSOFA\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-qsofa.html\">qSOFA-Score (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 96791-9}\">Quick SOFA score</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 3</p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "survey"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "96791-9",
          "display" : "Quick SOFA score"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueInteger" : 3
    }
  },
  {
    "fullUrl" : "urn:uuid:c5a86538-bcd7-57e6-b956-6759f35d3bef",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2Alter",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-alter"]
      },
      "text" : {
        "status" : "extensions",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2Alter\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2Alter</b></p><a name=\"PSB2Alter\"> </a><a name=\"hcPSB2Alter\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-alter.html\">Alter (Präklinik)</a></p></div><p><b>Alter gesichert oder geschätzt</b>: <a href=\"CodeSystem-aktin-cs-gesichert-geschaetzt.html#aktin-cs-gesichert-geschaetzt-01\">gesichert / geschätzt (Code System): 01</a> (gesichert)</p><p><b>status</b>: Final</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 424144002}\">Current chronological age</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: 80 Jahre<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codea = 'a')</span></p></div>"
      },
      "extension" : [{
        "url" : "http://aktin.org/fhir/StructureDefinition/aktin-xt-prae-alter-sicherheit",
        "valueCoding" : {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-gesichert-geschaetzt",
          "code" : "01"
        }
      }],
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "424144002",
          "display" : "Current chronological age"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueQuantity" : {
        "value" : 80,
        "unit" : "Jahre",
        "system" : "http://unitsofmeasure.org",
        "code" : "a"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:7a6b213e-b1f6-5fb8-9f92-ef0302e18cb9",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2BewusstseinAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bewusstseinslage"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2BewusstseinAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2BewusstseinAbschluss</b></p><a name=\"PSB2BewusstseinAbschluss\"> </a><a name=\"hcPSB2BewusstseinAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-bewusstseinslage.html\">Bewusstseinslage (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 6942003}\">Bewusstseinslage</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 300202002}, {http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage 03}\">reagiert auf Ansprache</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "6942003",
          "display" : "Level of consciousness"
        }],
        "text" : "Bewusstseinslage"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "300202002",
          "display" : "Responds to voice"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage",
          "code" : "03"
        }],
        "text" : "reagiert auf Ansprache"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:25ca8616-8dcd-523a-a2a7-95fe45691323",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2GCSAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2GCSAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2GCSAbschluss</b></p><a name=\"PSB2GCSAbschluss\"> </a><a name=\"hcPSB2GCSAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html\">Glasgow Coma Scale (GCS)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category survey}\">Survey</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9269-2}, {http://snomed.info/sct 248241002}\">Glasgow Coma Scale (GCS)</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: 12 Punkte<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code1 = '1')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "survey"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9269-2"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "248241002",
          "display" : "Glasgow coma score (observable entity)"
        }],
        "text" : "Glasgow Coma Scale (GCS)"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueQuantity" : {
        "value" : 12,
        "unit" : "Punkte",
        "system" : "http://unitsofmeasure.org",
        "code" : "1"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:b30fdae7-7534-5ae9-9383-4c7f649d26d8",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2AtemfrequenzAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2AtemfrequenzAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2AtemfrequenzAbschluss</b></p><a name=\"PSB2AtemfrequenzAbschluss\"> </a><a name=\"hcPSB2AtemfrequenzAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html\">Atemfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 9279-1}, {http://snomed.info/sct 86290005}\">Atemfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: 22 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "9279-1"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "86290005",
          "display" : "Respiratory rate (observable entity)"
        }],
        "text" : "Atemfrequenz"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueQuantity" : {
        "value" : 22,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:6a158417-8b87-5f84-9f03-8aaaf74d8bfa",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2SpO2Abschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2SpO2Abschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2SpO2Abschluss</b></p><a name=\"PSB2SpO2Abschluss\"> </a><a name=\"hcPSB2SpO2Abschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.html\">Pulsoximetrische Sauerstoffsättigung</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 2708-6}, {http://snomed.info/sct 442476006}\">Pulsoximetrische Sauerstoffsättigung</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: 93 %<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code% = '%')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "2708-6"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "442476006",
          "display" : "Arterial oxygen saturation (observable entity)"
        }],
        "text" : "Pulsoximetrische Sauerstoffsättigung"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueQuantity" : {
        "value" : 93,
        "unit" : "%",
        "system" : "http://unitsofmeasure.org",
        "code" : "%"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:b5f87a96-3c29-5413-ac68-c3889b7dda02",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2SpO2RaumluftAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-spo2-raumluft"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2SpO2RaumluftAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2SpO2RaumluftAbschluss</b></p><a name=\"PSB2SpO2RaumluftAbschluss\"> </a><a name=\"hcPSB2SpO2RaumluftAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-spo2-raumluft.html\">SpO₂ bei Raumluft gemessen (Präklinik)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 722742002}\">Breathing room air</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: false</p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "722742002",
          "display" : "Breathing room air"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueBoolean" : false
    }
  },
  {
    "fullUrl" : "urn:uuid:79c8137f-51f6-5efc-ba1a-ad8d7537037e",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2BlutdruckAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2BlutdruckAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2BlutdruckAbschluss</b></p><a name=\"PSB2BlutdruckAbschluss\"> </a><a name=\"hcPSB2BlutdruckAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-blutdruck.html\">Blutdruck</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}, {http://snomed.info/sct 75367002}\">Blutdruck</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 271649006}, {http://loinc.org 8480-6}\">Systolic blood pressure (observable entity)</span></p><p><b>value</b>: 95 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 271650006}, {http://loinc.org 8462-4}\">Diastolic blood pressure (observable entity)</span></p><p><b>value</b>: 58 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "85354-9"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "75367002"
        }],
        "text" : "Blutdruck"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "271649006",
            "display" : "Systolic blood pressure (observable entity)"
          },
          {
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 95,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "271650006",
            "display" : "Diastolic blood pressure (observable entity)"
          },
          {
            "system" : "http://loinc.org",
            "code" : "8462-4"
          }]
        },
        "valueQuantity" : {
          "value" : 58,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:16661405-8969-5d5b-a3f9-be13e9d34776",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2HerzfrequenzAbschluss",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2HerzfrequenzAbschluss\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2HerzfrequenzAbschluss</b></p><a name=\"PSB2HerzfrequenzAbschluss\"> </a><a name=\"hcPSB2HerzfrequenzAbschluss\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html\">Herzfrequenz</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt abschlussbefund}\">Abschlussbefund bei Übergabe</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8867-4}, {http://snomed.info/sct 364075005}\">Herzfrequenz</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 19:16:00+0100</p><p><b>value</b>: 106 /min<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  code/min = '/min')</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "abschlussbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "8867-4"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "364075005",
          "display" : "Heart rate (observable entity)"
        }],
        "text" : "Herzfrequenz"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T19:16:00+01:00",
      "valueQuantity" : {
        "value" : 106,
        "unit" : "/min",
        "system" : "http://unitsofmeasure.org",
        "code" : "/min"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:6b33c15e-0d8b-563c-bb71-00866d14e081",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "PSB2Verdachtsdiagnose",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-verdachtsdiagnose"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_PSB2Verdachtsdiagnose\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition PSB2Verdachtsdiagnose</b></p><a name=\"PSB2Verdachtsdiagnose\"> </a><a name=\"hcPSB2Verdachtsdiagnose\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html\">Verdachtsdiagnose (Präklinik)</a></p></div><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status provisional}\">Provisional</span></p><p><b>code</b>: <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen 1808}\">Sepsis/sept. Schock</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>recordedDate</b>: 2024-01-16 18:49:00+0100</p></div>"
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "provisional"
        }]
      },
      "code" : {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen",
          "code" : "1808"
        }],
        "text" : "Sepsis/sept. Schock"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "recordedDate" : "2024-01-16T18:49:00+01:00"
    }
  },
  {
    "fullUrl" : "urn:uuid:b7213706-7401-5096-b7ce-2d536b53820b",
    "resource" : {
      "resourceType" : "MedicationAdministration",
      "id" : "PSB2Infusion",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-medikationsgabe"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationAdministration_PSB2Infusion\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationAdministration PSB2Infusion</b></p><a name=\"PSB2Infusion\"> </a><a name=\"hcPSB2Infusion\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-prae-medikationsgabe.html\">Medikamenten- und Infusionsgabe (Präklinik)</a></p></div><p><b>status</b>: Completed</p><p><b>medication</b>: <span title=\"Codes:{http://fhir.de/CodeSystem/bfarm/atc B05BB01}, {http://snomed.info/sct 312061002}, {http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen 3002iv}\">Vollelektrolytlösung i.v.</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>context</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</p><h3>Dosages</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>Route</b></td><td><b>Dose</b></td></tr><tr><td style=\"display: none\">*</td><td>500 ml</td><td><span title=\"Codes:{http://snomed.info/sct 47625008}\">Intravenous route</span></td><td>500 ml<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemL = 'mL')</span></td></tr></table></div>"
      },
      "status" : "completed",
      "medicationCodeableConcept" : {
        "coding" : [{
          "system" : "http://fhir.de/CodeSystem/bfarm/atc",
          "version" : "2026",
          "code" : "B05BB01",
          "display" : "electrolytes"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "312061002",
          "display" : "Electrolyte-containing product"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen",
          "code" : "3002iv"
        }],
        "text" : "Vollelektrolytlösung i.v."
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "context" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectivePeriod" : {
        "start" : "2024-01-16T18:38:00+01:00",
        "end" : "2024-01-16T19:16:00+01:00"
      },
      "dosage" : {
        "text" : "500 ml",
        "route" : {
          "coding" : [{
            "system" : "http://snomed.info/sct",
            "code" : "47625008",
            "display" : "Intravenous route"
          }]
        },
        "dose" : {
          "value" : 500,
          "unit" : "ml",
          "system" : "http://unitsofmeasure.org",
          "code" : "mL"
        }
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:0d6f3a52-5c0e-4b7e-9a41-2f8f1c3e7a10",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2PupilleRechts",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2PupilleRechts\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2PupilleRechts</b></p><a name=\"PSB2PupilleRechts\"> </a><a name=\"hcPSB2PupilleRechts\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenweite.html\">Pupillenweite (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363953003}\">Pupillenweite</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 420335002}, {http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite 02}\">beidseits mittelweit</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 52378001}\">Structure of pupil of right eye</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363953003",
          "display" : "Size of pupil (observable entity)"
        }],
        "text" : "Pupillenweite"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "420335002",
          "display" : "Medium size pupil"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite",
          "code" : "02"
        }],
        "text" : "beidseits mittelweit"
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
    "fullUrl" : "urn:uuid:8b1e6c74-93a2-4d5f-b0c6-71e2a4d95f33",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2PupilleLinks",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2PupilleLinks\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2PupilleLinks</b></p><a name=\"PSB2PupilleLinks\"> </a><a name=\"hcPSB2PupilleLinks\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenweite.html\">Pupillenweite (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 363953003}\">Pupillenweite</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://snomed.info/sct 420335002}, {http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite 02}\">beidseits mittelweit</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 16089004}\">Structure of pupil of left eye</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "363953003",
          "display" : "Size of pupil (observable entity)"
        }],
        "text" : "Pupillenweite"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "420335002",
          "display" : "Medium size pupil"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite",
          "code" : "02"
        }],
        "text" : "beidseits mittelweit"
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
    "fullUrl" : "urn:uuid:c47a9e15-2b68-4f03-8d7a-5e916b0c2d48",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2LichtreaktionRechts",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2LichtreaktionRechts\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2LichtreaktionRechts</b></p><a name=\"PSB2LichtreaktionRechts\"> </a><a name=\"hcPSB2LichtreaktionRechts\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenreaktion.html\">Pupillenreaktion (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 45832002}\">Pupillenreaktion</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA25441-9}, {http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion 00}\">beidseits prompt</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 52378001}\">Structure of pupil of right eye</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "45832002",
          "display" : "Pupil afferent light reaction"
        }],
        "text" : "Pupillenreaktion"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA25441-9",
          "display" : "Reactive to light"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion",
          "code" : "00"
        }],
        "text" : "beidseits prompt"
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
    "fullUrl" : "urn:uuid:f2905b83-6e1d-4c97-a35b-0d48c7e61a92",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "PSB2LichtreaktionLinks",
      "meta" : {
        "profile" : ["http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_PSB2LichtreaktionLinks\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation PSB2LichtreaktionLinks</b></p><a name=\"PSB2LichtreaktionLinks\"> </a><a name=\"hcPSB2LichtreaktionLinks\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profil: <a href=\"StructureDefinition-aktin-pr-pupillenreaktion.html\">Pupillenreaktion (AKTIN)</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span>, <span title=\"Codes:{http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt erstbefund}\">Erstbefund</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 45832002}\">Pupillenreaktion</span></p><p><b>subject</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-34b56269-8b29-5e05-8d08-ab6a56412912\">Erna Meier (official) Female, DoB: 1943-09-12 ( Krankenversichertennummer: NamingSystemKVID#E123456789)</a></p><p><b>encounter</b>: <a href=\"Bundle-aktin-beispiel-prae-storyboard2.html#urn-uuid-6cb841bd-fc56-5569-b634-46c49f6818a5\">Encounter: identifier = 2024-0116-R-0457; status = finished; class = field (ActCode#FLD); period = 2024-01-16 18:38:00+0100 --&gt; 2024-01-16 19:16:00+0100</a></p><p><b>effective</b>: 2024-01-16 18:49:00+0100</p><p><b>value</b>: <span title=\"Codes:{http://loinc.org LA25441-9}, {http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion 00}\">beidseits prompt</span></p><p><b>bodySite</b>: <span title=\"Codes:{http://snomed.info/sct 16089004}\">Structure of pupil of left eye</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      },
      {
        "coding" : [{
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
          "code" : "erstbefund"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "45832002",
          "display" : "Pupil afferent light reaction"
        }],
        "text" : "Pupillenreaktion"
      },
      "subject" : {
        "reference" : "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
      },
      "encounter" : {
        "reference" : "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
      },
      "effectiveDateTime" : "2024-01-16T18:49:00+01:00",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "LA25441-9",
          "display" : "Reactive to light"
        },
        {
          "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion",
          "code" : "00"
        }],
        "text" : "beidseits prompt"
      },
      "bodySite" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "16089004",
          "display" : "Structure of pupil of left eye"
        }]
      }
    }
  }]
}

```
