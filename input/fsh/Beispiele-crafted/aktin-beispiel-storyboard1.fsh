// Beispiel zu Storyboard 1: Einfache Distorsionsverletzung Sprunggelenk (Grad II), unfallchirurgisch
// Episodenzusammenfassung Notaufnahmeregister nach der Transitionsversion (Transaktion 2.16.840.1.113883.2.6.60.3.4.60)
// Angaben, die das Storyboard nicht nennt (Messwerte, Zeitpunkt der Ersteinschätzung und der Vitalparameter, Identifikatoren, Postleitzahl), sind Annahmen.
Alias: $kvid10 = http://fhir.de/sid/gkv/kvid-10
Alias: $iknr = http://fhir.de/sid/arge-ik/iknr

Instance: SB1Patient
InstanceOf: AKTIN_PR_patient
Usage: #inline
* identifier[Patientennummer].type = $v2-0203#MR
* identifier[Patientennummer].system = "https://krankenhaus.example/sid/pid"
* identifier[Patientennummer].value = "4711"
* identifier[VersichertenId].type = http://fhir.de/CodeSystem/identifier-type-de-basis#KVZ10
* identifier[VersichertenId].value = "T123456789"
* gender = #male
* birthDate = "1996-05-31"
* address[0].postalCode = "80636"

Instance: SB1Aufenthalt
InstanceOf: AKTIN_PR_aufenthalt
Usage: #inline
* identifier[Aufnahmenummer].type = $v2-0203#VN
* identifier[Aufnahmenummer].system = "https://krankenhaus.example/sid/fallnr"
* identifier[Aufnahmenummer].value = "F-2024-0117"
* identifier[Episodennummer].type = $aktin-cs-identifier-type#EPI "Episodennummer"
* identifier[Episodennummer].system = "https://krankenhaus.example/sid/episode"
* identifier[Episodennummer].value = "E-2024-0117-01"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB
* type[Kontaktebene] = http://fhir.de/CodeSystem/Kontaktebene#abteilungskontakt "Abteilungskontakt"
* serviceType.coding[0] = $SCT#4525004 "Emergency department patient visit (procedure)"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* period.start = "2024-01-17T16:03:00+01:00"
* period.end = "2024-01-17T17:35:00+01:00"
* hospitalization.admitSource = http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass#N "Notfall"
* hospitalization.dischargeDisposition = $SCT#183515008 "Referral to physician (procedure)"

Instance: SB1Kostentraeger
InstanceOf: AKTIN_PR_kostentrager
Usage: #inline
* status = #active
* type.coding[VersicherungsArtDeBasis] = http://fhir.de/CodeSystem/versicherungsart-de-basis#GKV
* subscriber.identifier.system = $kvid10
* subscriber.identifier.value = "T123456789"
* beneficiary.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* payor.identifier.system = $iknr
* payor.identifier.value = "109999999"
* payor.display = "Beispielkasse"

Instance: SB1Zuweisung
InstanceOf: AKTIN_PR_zuweisung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:03:00+01:00"
* code = $LOINC#11293-8 "Type of Referral source"
* valueCodeableConcept = $SCT#183877003 "Private referral (procedure)"

Instance: SB1Transportmittel
InstanceOf: AKTIN_PR_transportmittel
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:03:00+01:00"
* valueCodeableConcept = $SCT#260413007 "None (qualifier value)"

Instance: SB1Ersteinschaetzung
InstanceOf: AKTIN_PR_ergebnis_der_ersteinschatzung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:23:00+01:00"
* valueCodeableConcept = $LOINC#LA21587-3 "Less urgent"
* method = $SCT#713009001 "Manchester Triage System (assessment scale)"
* hasMember.reference = "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a"

Instance: SB1Manchester
InstanceOf: AKTIN_PR_manchester_triage_system
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:23:00+01:00"
* valueCodeableConcept = $aktin-mts#4 "normal - grün - 90 Minuten"
* component[aktin-pr-mtsprasentationsdiagramm].valueCodeableConcept = http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram#17 "Extremitätenprobleme"

Instance: SB1Cedis
InstanceOf: AKTIN_PR_beschwerden_bei_vorstellung_cedis
Usage: #inline
* code = $CEDIS30#557 "Verletzung untere Extremität"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* onsetDateTime = "2024-01-17T15:45:00+01:00"
* note.text = "Distorsionstrauma linker Fuß beim Fußballtraining. Keine Vorerkrankungen, keine regelmäßigen Medikamente."

Instance: SB1Unfallursache
InstanceOf: AKTIN_PR_unfallursache
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T15:45:00+01:00"
* valueCodeableConcept = http://loinc.org#LA14094-9 "Unintentional"
* valueCodeableConcept.text = "Unfall"

Instance: SB1Unfallkinetik
InstanceOf: AKTIN_PR_unfallkinetik
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T15:45:00+01:00"
* valueCodeableConcept = $SCT#74964007 "Other (qualifier value)"
* valueCodeableConcept.text = "Andere: Umknicken beim Fußballtraining"

// Unfallart Traumaregister abgeleitet nach dem Vorschlag der Zuordnungsvorschrift (TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md, S-27):
// kein Fahrzeug dokumentiert, Unfallkinetik „Andere“ ergibt „Sonstige - andere Unfallarten“ (X59.9).
Instance: SB1Unfallart
InstanceOf: AKTIN_PR_unfallart_trauma_register
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T15:45:00+01:00"
* valueCodeableConcept = http://hl7.org/fhir/sid/icd-10#X59.9 "Exposure to unspecified factor causing other and unspecified injury"
* valueCodeableConcept.text = "Sonstige - andere Unfallarten"

Instance: SB1Atemfrequenz
InstanceOf: AKTIN_PR_vitalsigns_atemfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:21:00+01:00"
* valueQuantity = 12 '/min' "/min"

Instance: SB1Herzfrequenz
InstanceOf: AKTIN_PR_vitalsigns_herzfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:21:00+01:00"
* valueQuantity = 80 '/min' "/min"

Instance: SB1Blutdruck
InstanceOf: AKTIN_PR_vitalsigns_blutdruck
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T16:21:00+01:00"
* component[SystolicBP].valueQuantity = 130 'mm[Hg]' "mmHg"
* component[DiastolicBP].valueQuantity = 89 'mm[Hg]' "mmHg"

// CT und Orthese haben kein eigenes Profil. Beide nutzen die Wildcard „Maßnahme / Prozedur (SNOMED)“ aus dem Verzeichnis der Wildcards.
Instance: SB1CTSprunggelenk
InstanceOf: AKTIN_PR_wildcard_therapie
Usage: #inline
* instantiatesUri = "https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"
* status = #completed
* code = $SCT#426817008 "Computed tomography of left ankle (procedure)"
* code.text = "CT Sprunggelenk links"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* performedDateTime = "2024-01-17T16:50:00+01:00"

Instance: SB1Orthese
InstanceOf: AKTIN_PR_wildcard_therapie
Usage: #inline
* instantiatesUri = "https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"
* status = #completed
* code = $SCT#228595003 "Provision of orthosis (procedure)"
* code.text = "Anlage einer Sprunggelenkorthese"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* performedDateTime = "2024-01-17T17:14:00+01:00"

Instance: SB1Diclofenac
InstanceOf: ISiKMedikationsVerabreichung
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#M01AB05 "diclofenac"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Diclofenac"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* context.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T17:14:00+01:00"

Instance: SB1Ibuprofen
InstanceOf: ISiKMedikationsVerabreichung
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#M01AE01 "ibuprofen"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Ibuprofen"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* context.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* effectiveDateTime = "2024-01-17T17:14:00+01:00"

// Seite der Verletzung: Seitenlokalisation am ICD-10-GM-Coding (wie in ISiK vorgesehen) und lateralisiertes SNOMED-CT-Konzept der internationalen Ausgabe (seit 2025-09-01).
// bodySite entfällt, weil die Körperstelle im Code enthalten ist.
Instance: SB1Diagnose
InstanceOf: AKTIN_PR_abschlussdiagnose
Usage: #inline
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* code.coding[ICD-10-GM] = http://fhir.de/CodeSystem/bfarm/icd-10-gm|2024#S93.48 "Verstauchung und Zerrung des oberen Sprunggelenkes: Sonstige Teile"
* code.coding[ICD-10-GM].version = "2024"
* code.coding[ICD-10-GM].extension[Seitenlokalisation].valueCoding = $icd-seitenlokalisation#L "links"
* code.coding[SNOMED-CT] = $SCT#52781000087103 "Sprain of anterior talofibular ligament of left ankle (disorder)"
* code.text = "Distorsion oberes Sprunggelenk, Ligamentum fibulotalare anterius, inkomplett"
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* recordedDate = "2024-01-17T17:35:00+01:00"

Instance: SB1Composition
InstanceOf: AKTIN_PR_episodenzusammenfassung_notaufnahmeregister
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* encounter.reference = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* date = "2024-01-17T17:35:00+01:00"
* author.display = "Notaufnahme Beispielklinikum München"
* title = "Episodenzusammenfassung Notaufnahmeregister"
* section[sectionZuweisung].text.status = #generated
* section[sectionZuweisung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Selbstvorstellung am 17.01.2024 um 16:03 Uhr</div>"
* section[sectionZuweisung].entry.reference = "urn:uuid:d7cb7f46-8c45-4f2b-840f-107ed88570df"
* section[sectionTransportmittel].text.status = #generated
* section[sectionTransportmittel].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Kein Transportmittel des Gesundheitswesens, Begleitung durch einen Vereinskollegen</div>"
* section[sectionTransportmittel].entry[Transportmethode].reference = "urn:uuid:c472ed03-27df-4ffd-8a4e-ac1e28bfaca9"
* section[sectionErsteinschatzung].text.status = #generated
* section[sectionErsteinschatzung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System: grün. Präsentationsdiagramm: Extremitätenprobleme</div>"
* section[sectionErsteinschatzung].entry[Ersteinschatzung].reference = "urn:uuid:d8f39255-8bc4-4d32-9e33-4cd83d05ed86"
* section[sectionErsteinschatzung].entry[Manchester].reference = "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a"
* section[sectionNotfallanamnese].text.status = #generated
* section[sectionNotfallanamnese].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Distorsionstrauma des linken Fußes beim Fußballtraining, Unfall durch Umknicken. Leitsymptom: Verletzung untere Extremität (CEDIS 557). Anamnese durch den Unfallchirurgen um 16:32 Uhr: keine Vorerkrankungen, keine regelmäßigen Medikamente.</div>"
* section[sectionNotfallanamnese].entry[Unfallursache].reference = "urn:uuid:c44771f1-bcc1-5053-af03-ecd5a276e642"
* section[sectionNotfallanamnese].entry[Unfallkinetik].reference = "urn:uuid:74f1f118-cdeb-5a77-a7f6-714dfd5776fb"
* section[sectionNotfallanamnese].entry[Unfallart].reference = "urn:uuid:3ea194f6-0f6d-51c1-9c7e-b3f21357faad"
* section[sectionBeschwerden].text.status = #generated
* section[sectionBeschwerden].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verletzung des linken Fußes beim Fußballtraining. Leitsymptom: Verletzung untere Extremität (CEDIS 557)</div>"
* section[sectionBeschwerden].entry[Cedis].reference = "urn:uuid:6fbeb385-df95-4c59-b653-a7c10da0f6b5"
* section[sectionVitalparameter].text.status = #generated
* section[sectionVitalparameter].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 12/min, Herzfrequenz 80/min, Blutdruck 130/89 mmHg</div>"
* section[sectionVitalparameter].entry[Atemfrequenz].reference = "urn:uuid:9c10c63b-4952-4944-b23b-91d4b1f858fa"
* section[sectionVitalparameter].entry[Herzfrequenz].reference = "urn:uuid:ebe8d390-6fbb-48b1-9381-b9635dd11f07"
* section[sectionVitalparameter].entry[Blutdruck].reference = "urn:uuid:2029edb9-c71f-49ff-a195-e0d9096af687"
* section[sectionDiagnostik].text.status = #generated
* section[sectionDiagnostik].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">CT Sprunggelenk links um 16:50 Uhr: Ausschluss einer Fraktur</div>"
* section[sectionDiagnostik].entry[WildcardProzedur].reference = "urn:uuid:23d2270a-591c-4bca-a66a-562b117555f9"
* section[sectionMassnahmen].text.status = #generated
* section[sectionMassnahmen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Anlage einer Sprunggelenkorthese um 17:14 Uhr</div>"
* section[sectionMassnahmen].entry[WildcardTherapie].reference = "urn:uuid:1bca7dde-6574-4c4e-af44-b13ee8cdb265"
* section[sectionPharmakotherapie].text.status = #generated
* section[sectionPharmakotherapie].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Diclofenac, Ibuprofen</div>"
* section[sectionPharmakotherapie].entry[+].reference = "urn:uuid:cf855a7b-ab4c-4a10-b436-dd14c2dac8e5"
* section[sectionPharmakotherapie].entry[+].reference = "urn:uuid:86840c75-fc93-4379-95c8-cf937e8e1f7e"
* section[sectionAbschlussdiagnosen].text.status = #generated
* section[sectionAbschlussdiagnosen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">S93.48 Distorsion oberes Sprunggelenk, Ligamentum fibulotalare anterius, inkomplett</div>"
* section[sectionAbschlussdiagnosen].entry[+].reference = "urn:uuid:90201801-9ad0-4f6a-b4ef-3b27e660916a"
* section[sectionProcedere].text.status = #generated
* section[sectionProcedere].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Entlassung in die hausärztliche Versorgung um 17:35 Uhr</div>"

Instance: aktin-beispiel-transitionsversion-storyboard1
InstanceOf: AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister
Usage: #example
Title: "Beispiel Storyboard 1: Distorsion Sprunggelenk (Transitionsversion)"
Description: "Dokument-Bundle zu Storyboard 1: Selbstvorstellung nach Distorsionstrauma, Ersteinschätzung nach MTS (grün), CEDIS 557, Vitalparameter, CT Sprunggelenk, Orthese, Diclofenac und Ibuprofen, Entlassung in die hausärztliche Versorgung, Abschlussdiagnose S93.48"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:92bbb8c7-8c4e-474a-91e3-bb241e390703"
* timestamp = "2024-01-17T17:35:00+01:00"
* entry[0].fullUrl = "urn:uuid:f95acac2-ba54-4183-9273-1d62d2101704"
* entry[0].resource = SB1Composition
* entry[1].fullUrl = "urn:uuid:28a37ffe-ac85-4bbe-98e8-bb3cd75dc8c2"
* entry[1].resource = SB1Patient
* entry[2].fullUrl = "urn:uuid:5ea648a0-ffec-40c2-9a4d-4b3fef4035c6"
* entry[2].resource = SB1Aufenthalt
* entry[3].fullUrl = "urn:uuid:41e464cc-a7f0-49df-8b4e-687906b07c9a"
* entry[3].resource = SB1Kostentraeger
* entry[4].fullUrl = "urn:uuid:d7cb7f46-8c45-4f2b-840f-107ed88570df"
* entry[4].resource = SB1Zuweisung
* entry[5].fullUrl = "urn:uuid:c472ed03-27df-4ffd-8a4e-ac1e28bfaca9"
* entry[5].resource = SB1Transportmittel
* entry[6].fullUrl = "urn:uuid:d8f39255-8bc4-4d32-9e33-4cd83d05ed86"
* entry[6].resource = SB1Ersteinschaetzung
* entry[7].fullUrl = "urn:uuid:f4123637-cf28-4c0f-9ad8-3557d06f420a"
* entry[7].resource = SB1Manchester
* entry[8].fullUrl = "urn:uuid:6fbeb385-df95-4c59-b653-a7c10da0f6b5"
* entry[8].resource = SB1Cedis
* entry[9].fullUrl = "urn:uuid:9c10c63b-4952-4944-b23b-91d4b1f858fa"
* entry[9].resource = SB1Atemfrequenz
* entry[10].fullUrl = "urn:uuid:ebe8d390-6fbb-48b1-9381-b9635dd11f07"
* entry[10].resource = SB1Herzfrequenz
* entry[11].fullUrl = "urn:uuid:2029edb9-c71f-49ff-a195-e0d9096af687"
* entry[11].resource = SB1Blutdruck
* entry[12].fullUrl = "urn:uuid:23d2270a-591c-4bca-a66a-562b117555f9"
* entry[12].resource = SB1CTSprunggelenk
* entry[13].fullUrl = "urn:uuid:1bca7dde-6574-4c4e-af44-b13ee8cdb265"
* entry[13].resource = SB1Orthese
* entry[14].fullUrl = "urn:uuid:cf855a7b-ab4c-4a10-b436-dd14c2dac8e5"
* entry[14].resource = SB1Diclofenac
* entry[15].fullUrl = "urn:uuid:86840c75-fc93-4379-95c8-cf937e8e1f7e"
* entry[15].resource = SB1Ibuprofen
* entry[16].fullUrl = "urn:uuid:90201801-9ad0-4f6a-b4ef-3b27e660916a"
* entry[16].resource = SB1Diagnose
* entry[17].fullUrl = "urn:uuid:c44771f1-bcc1-5053-af03-ecd5a276e642"
* entry[17].resource = SB1Unfallursache
* entry[18].fullUrl = "urn:uuid:74f1f118-cdeb-5a77-a7f6-714dfd5776fb"
* entry[18].resource = SB1Unfallkinetik
* entry[19].fullUrl = "urn:uuid:3ea194f6-0f6d-51c1-9c7e-b3f21357faad"
* entry[19].resource = SB1Unfallart
