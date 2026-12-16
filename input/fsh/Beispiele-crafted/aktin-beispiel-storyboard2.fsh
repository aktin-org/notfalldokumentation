// Beispiel zu Storyboard 2: Urosepsis
// Episodenzusammenfassung Notaufnahmeregister nach der Transitionsversion (Transaktion 2.16.840.1.113883.2.6.60.3.4.60)
// Angaben, die das Storyboard nicht nennt (Identifikatoren, Postleitzahl, Zeitpunkte der Medikation), sind Annahmen.
// Ohne Zielprofil in der Transitionsversion und deshalb nur im Text der Abschnitte: Laboruntersuchung, Urinschnelltest, Vorerkrankungen, Vormedikation, Katheterwechsel, Venenverweilkanülen.

Instance: SB2Patient
InstanceOf: AKTIN_PR_patient
Usage: #inline
* identifier[Patientennummer].type = $v2-0203#MR
* identifier[Patientennummer].system = "https://krankenhaus.example/sid/pid"
* identifier[Patientennummer].value = "4712"
* identifier[VersichertenId].type = http://fhir.de/CodeSystem/identifier-type-de-basis#KVZ10
* identifier[VersichertenId].value = "E123456789"
* gender = #female
* birthDate = "1943-09-12"
* address[0].postalCode = "01999"

Instance: SB2Aufenthalt
InstanceOf: AKTIN_PR_aufenthalt
Usage: #inline
* identifier[Aufnahmenummer].type = $v2-0203#VN
* identifier[Aufnahmenummer].system = "https://krankenhaus.example/sid/fallnr"
* identifier[Aufnahmenummer].value = "F-2024-0116"
* identifier[Episodennummer].type = $aktin-cs-identifier-type#EPI "Episodennummer"
* identifier[Episodennummer].system = "https://krankenhaus.example/sid/episode"
* identifier[Episodennummer].value = "E-2024-0116-07"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#IMP
* type[Kontaktebene] = http://fhir.de/CodeSystem/Kontaktebene#abteilungskontakt "Abteilungskontakt"
* serviceType.coding[0] = $SCT#4525004 "Emergency department patient visit (procedure)"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* period.start = "2024-01-16T19:16:00+01:00"
* period.end = "2024-01-16T21:04:00+01:00"
* hospitalization.admitSource = http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass#N "Notfall"
* hospitalization.dischargeDisposition = http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#3 "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
* hospitalization.dischargeDisposition.text = "Verlegung auf die Intensivstation"
* episodeOfCare.reference = "urn:uuid:bc19b99f-f5ec-4a83-907f-3f2cbc80877f"

Instance: SB2Kostentraeger
InstanceOf: AKTIN_PR_kostentrager
Usage: #inline
* status = #active
* type.coding[VersicherungsArtDeBasis] = http://fhir.de/CodeSystem/versicherungsart-de-basis#GKV
* subscriber.identifier.system = $kvid10
* subscriber.identifier.value = "E123456789"
* beneficiary.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* payor.identifier.system = $iknr
* payor.identifier.value = "109999999"
* payor.display = "Beispielkasse"

Instance: SB2Zuweisung
InstanceOf: AKTIN_PR_zuweisung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* code = $LOINC#11293-8 "Type of Referral source"
* valueCodeableConcept = http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser#KVNDAK "KV-Notdienst außerhalb des Krankenhauses"

Instance: SB2Transportmittel
InstanceOf: AKTIN_PR_transportmittel
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* valueCodeableConcept = $SCT#44613004 "Ground transport ambulance (physical object)"

Instance: SB2Begleitung
InstanceOf: AKTIN_PR_medizinische_begleitung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* valueCodeableConcept = $SCT#715933006 "Provision of medical patient escort (procedure)"

Instance: SB2Ersteinschaetzung
InstanceOf: AKTIN_PR_ergebnis_der_ersteinschatzung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueCodeableConcept = $LOINC#LA19759-2 "Emergent"
* method = $SCT#713009001 "Manchester Triage System (assessment scale)"
* hasMember.reference = "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd"

Instance: SB2Manchester
InstanceOf: AKTIN_PR_manchester_triage_system
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueCodeableConcept = $aktin-mts#2 "sehr dringend - orange - 10 Minuten"
* component[aktin-pr-mtsprasentationsdiagramm].valueCodeableConcept = http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram#53 "Generelle Indikatoren"

Instance: SB2Cedis
InstanceOf: AKTIN_PR_beschwerden_bei_vorstellung_cedis
Usage: #inline
* code = $CEDIS30#007 "Allgemeine Schwäche"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* onsetDateTime = "2024-01-14"
* note.text = "Verschlechterung des Allgemeinzustands, anamnestisch seit etwa zwei Tagen. Einweisung durch den KV-Notdienst nach Hausbesuch im Pflegeheim."

Instance: SB2Atemfrequenz
InstanceOf: AKTIN_PR_vitalsigns_atemfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueQuantity = 22 '/min' "/min"

Instance: SB2Sauerstoffsaettigung
InstanceOf: AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueQuantity = 91 '%' "%"

Instance: SB2Blutdruck
InstanceOf: AKTIN_PR_vitalsigns_blutdruck
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* component[SystolicBP].valueQuantity = 93 'mm[Hg]' "mmHg"
// Das Storyboard nennt nur den systolischen Wert
* component[DiastolicBP].dataAbsentReason = http://terminology.hl7.org/CodeSystem/data-absent-reason#unknown

Instance: SB2Herzfrequenz
InstanceOf: AKTIN_PR_vitalsigns_herzfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueQuantity = 111 '/min' "/min"

Instance: SB2GCS
InstanceOf: AKTIN_PR_vitalsigns_glasgow_coma_scale
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueQuantity = 12 '1' "Punkte"
* component[Eye].valueCodeableConcept = $LOINC#LA6555-2 "Eye opening to verbal command"
* component[Verbal].valueCodeableConcept = $LOINC#LA6560-2 "Confused"
* component[Motor].valueCodeableConcept = $LOINC#LA6566-9 "Localizing pain"

Instance: SB2Temperatur
InstanceOf: AKTIN_PR_vitalsigns_korperkerntemperatur
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* valueQuantity = 39.2 'Cel' "°C"

Instance: SB2PupilleRechts
InstanceOf: AKTIN_PR_pupillenweite
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* bodySite = $SCT#52378001 "Structure of pupil of right eye"
* valueCodeableConcept = $SCT#420335002 "Medium size pupil (finding)"

Instance: SB2PupilleLinks
InstanceOf: AKTIN_PR_pupillenweite
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* bodySite = $SCT#16089004 "Structure of pupil of left eye"
* valueCodeableConcept = $SCT#420335002 "Medium size pupil (finding)"

Instance: SB2PupillenreaktionRechts
InstanceOf: AKTIN_PR_pupillenreaktion
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* bodySite = $SCT#52378001 "Structure of pupil of right eye"
* valueCodeableConcept.coding[0] = $LOINC#LA25441-9 "Reactive to light"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#B "prompt"

Instance: SB2PupillenreaktionLinks
InstanceOf: AKTIN_PR_pupillenreaktion
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T19:21:00+01:00"
* bodySite = $SCT#16089004 "Structure of pupil of left eye"
* valueCodeableConcept.coding[0] = $LOINC#LA25441-9 "Reactive to light"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#B "prompt"

Instance: SB2BGA
InstanceOf: AKTIN_PR_bga_angefordert
Usage: #inline
* status = #completed
* category = $SCT#108252007 "Laboratory procedure (procedure)"
* code = $SCT#278297009 "Blood gas analysis (procedure)"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* authoredOn = "2024-01-16T19:45:00+01:00"

Instance: SB2EKG
InstanceOf: AKTIN_PR_ekg_angefordert
Usage: #inline
* status = #completed
* category = $SCT#118797008 "Procedure on heart (procedure)"
* code = $SCT#29303009 "Electrocardiographic procedure (procedure)"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* authoredOn = "2024-01-16T19:42:00+01:00"

Instance: SB2Mikrobiologie
InstanceOf: AKTIN_PR_mikrobiologie_angefordert
Usage: #inline
* status = #completed
* category = $SCT#108252007 "Laboratory procedure (procedure)"
* code = $SCT#19851009 "Microbiology procedure (procedure)"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* authoredOn = "2024-01-16T19:50:00+01:00"

Instance: SB2Isolation
InstanceOf: AKTIN_PR_isolation
Usage: #inline
// Isolation nicht durchgeführt: kein Verdacht auf einen multiresistenten Keim
* status = #not-done
* code = $SCT#40174006 "Isolation procedure (procedure)"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"

Instance: SB2Imipenem
InstanceOf: ISiKMedikationsVerabreichung
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#J01DH51 "imipenem and cilastatin"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Imipenem 1 g i.v."
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* context.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectiveDateTime = "2024-01-16T20:00:00+01:00"
* dosage.text = "1 g intravenös"
* dosage.route = $SCT#47625008 "Intravenous route (qualifier value)"
* dosage.dose = 1 'g' "g"

Instance: SB2Vollelektrolytloesung
InstanceOf: ISiKMedikationsVerabreichung
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#B05BB01 "electrolytes"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Kristalloide Vollelektrolytlösung E153"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* context.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* effectivePeriod.start = "2024-01-16T20:00:00+01:00"
* effectivePeriod.end = "2024-01-16T21:04:00+01:00"
* dosage.text = "2 l intravenös"
* dosage.route = $SCT#47625008 "Intravenous route (qualifier value)"
* dosage.dose = 2 'L' "l"

Instance: SB2DiagnoseSepsis
InstanceOf: AKTIN_PR_abschlussdiagnose
Usage: #inline
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* code.coding[ICD-10-GM] = http://fhir.de/CodeSystem/bfarm/icd-10-gm|2024#A41.58 "Sepsis: Sonstige gramnegative Erreger"
* code.coding[ICD-10-GM].version = "2024"
* code.text = "Nosokomiale Urosepsis"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* recordedDate = "2024-01-16T21:04:00+01:00"

Instance: SB2DiagnoseSchock
InstanceOf: AKTIN_PR_abschlussdiagnose
Usage: #inline
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* code.coding[ICD-10-GM] = http://fhir.de/CodeSystem/bfarm/icd-10-gm|2024#R57.2 "Septischer Schock"
* code.coding[ICD-10-GM].version = "2024"
* code.text = "Septischer Schock"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* recordedDate = "2024-01-16T21:04:00+01:00"

// Bezug zur Präklinik. Einsatznummer, Zeiten und Adressen sind für das Beispiel angenommen, das Storyboard nennt sie nicht.
Instance: SB2Notfallepisode
InstanceOf: AKTIN_PR_notfallepisode
Usage: #inline
* identifier[Einsatznummer].type = $aktin-cs-identifier-type#EINSATZ "Einsatznummer"
* identifier[Einsatznummer].system = "https://leitstelle.example/sid/einsatznummer"
* identifier[Einsatznummer].value = "2024-0116-R-0457"
* status = #finished
* patient.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* period.start = "2024-01-16T18:38:00+01:00"
* period.end = "2024-01-16T21:04:00+01:00"

Instance: SB2Einsatzprotokoll
InstanceOf: AKTIN_PR_dokumentverweis_praeklinik
Usage: #inline
* masterIdentifier.system = "urn:ietf:rfc:3986"
* masterIdentifier.value = "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
* status = #current
* type = $LOINC#67796-3 "EMS patient care report - version 3 Document NEMSIS"
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* date = "2024-01-16T19:18:00+01:00"
* description = "Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457"
* content.attachment.contentType = #application/fhir+json
* content.attachment.url = "https://rettungsdienst.example/fhir/Bundle/2c620f72-5611-4bb8-8e7b-de7124c98407"
* context.encounter.identifier.system = "https://leitstelle.example/sid/einsatznummer"
* context.encounter.identifier.value = "2024-0116-R-0457"
* context.encounter.display = "Einsatz des Rettungsdienstes"
* context.period.start = "2024-01-16T18:38:00+01:00"
* context.period.end = "2024-01-16T19:16:00+01:00"

Instance: SB2Herkunft
InstanceOf: AKTIN_PR_herkunft_praeklinik
Usage: #inline
* target[0].reference = "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4"
* target[1].reference = "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a"
* recorded = "2024-01-16T19:20:00+01:00"
* agent.who.display = "Notaufnahme Beispielklinikum"
* entity.role = #source
* entity.what.reference = "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897"

Instance: SB2Composition
InstanceOf: AKTIN_PR_episodenzusammenfassung_notaufnahmeregister
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* encounter.reference = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* date = "2024-01-16T21:04:00+01:00"
* author.display = "Notaufnahme Beispielklinikum"
* title = "Episodenzusammenfassung Notaufnahmeregister"
* section[sectionZuweisung].text.status = #generated
* section[sectionZuweisung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Einweisung durch den KV-Notdienst nach Hausbesuch im Pflegeheim</div>"
* section[sectionZuweisung].entry.reference = "urn:uuid:4df2971e-c47a-4ea1-b63d-8f4ce0c55c1b"
* section[sectionTransportmittel].text.status = #generated
* section[sectionTransportmittel].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Rettungswagen mit medizinischer Begleitung, Ankunft 19:16 Uhr</div>"
* section[sectionTransportmittel].entry[Transportmethode].reference = "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4"
* section[sectionTransportmittel].entry[MedizinischeBegleitung].reference = "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a"
* section[sectionZusatzmodule].text.status = #generated
* section[sectionZusatzmodule].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0116-R-0457</div>"
* section[sectionZusatzmodule].entry[PraeklinischesProtokoll].reference = "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897"
* section[sectionErsteinschatzung].text.status = #generated
* section[sectionErsteinschatzung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System um 19:21 Uhr: orange. Präsentationsdiagramm: Generelle Indikatoren</div>"
* section[sectionErsteinschatzung].entry[Ersteinschatzung].reference = "urn:uuid:17d80c2c-cb8d-460e-8e20-1d9265348a3f"
* section[sectionErsteinschatzung].entry[Manchester].reference = "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd"
* section[sectionNotfallanamnese].text.status = #generated
* section[sectionNotfallanamnese].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verschlechterung des Allgemeinzustands seit etwa zwei Tagen (CEDIS 007). Vorstellung beim Internisten um 19:30 Uhr. Bewohnerin eines Pflegeheims nach schwerem Schlaganfall. Vorerkrankungen: Diabetes mellitus Typ 2, arterieller Hypertonus, chronische Niereninsuffizienz Stadium 2. Vormedikation: Beloc zok mite, Ramipril, Furosemid, ASS, Metformin. Blasendauerkatheter bei Harninkontinenz, Katheterurin trübe, dunkel und flockig. Patientin somnolent, reagiert verzögert, zielgerichtete Kommunikation nicht möglich.</div>"
* section[sectionBeschwerden].text.status = #generated
* section[sectionBeschwerden].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verschlechterung des Allgemeinzustands seit etwa zwei Tagen. Leitsymptom: Allgemeine Schwäche (CEDIS 007)</div>"
* section[sectionBeschwerden].entry[Cedis].reference = "urn:uuid:9ffa6671-86fc-4eeb-baf4-55546deb4d2e"
* section[sectionAllergien].text.status = #generated
* section[sectionAllergien].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Keine Allergien bekannt</div>"
* section[sectionVitalparameter].text.status = #generated
* section[sectionVitalparameter].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 22/min, SpO2 91 %, Blutdruck systolisch 93 mmHg, Herzfrequenz 111/min, GCS 3/4/5 = 12, Pupillen beidseits mittelweit mit prompter Lichtreaktion, Körperkerntemperatur 39,2 °C</div>"
* section[sectionVitalparameter].entry[Atemfrequenz].reference = "urn:uuid:070fe314-fcef-4ac2-893e-f0a6a6f48e0a"
* section[sectionVitalparameter].entry[PulsoximetrischeSauerstoffsaettigung].reference = "urn:uuid:c2f25500-473a-4ac7-9ab0-0fd044c8bb78"
* section[sectionVitalparameter].entry[Blutdruck].reference = "urn:uuid:8159d511-5c10-4e08-ad35-dd39982b82df"
* section[sectionVitalparameter].entry[Herzfrequenz].reference = "urn:uuid:07521006-84f1-449d-8208-835f13ffe3aa"
* section[sectionVitalparameter].entry[GlasgowComaScale].reference = "urn:uuid:274458d0-4acf-443f-89c2-81a370b8ee2f"
* section[sectionVitalparameter].entry[Koerperkerntemperatur].reference = "urn:uuid:d5bc3850-92a8-4960-b182-23b1f97fd0b9"
* section[sectionVitalparameter].entry[Pupillenweite][0].reference = "urn:uuid:3e14d952-1d5f-4845-9f05-3cc88c2b3f98"
* section[sectionVitalparameter].entry[Pupillenweite][1].reference = "urn:uuid:6cf10cf0-5ec5-45aa-b263-c9e2f02cb79d"
* section[sectionVitalparameter].entry[Pupillenreaktion][0].reference = "urn:uuid:bbe188ed-4086-476e-947a-d60047e6e81f"
* section[sectionVitalparameter].entry[Pupillenreaktion][1].reference = "urn:uuid:f04f3666-af40-4a1d-838b-792ef5e27390"
* section[sectionDiagnostik].text.status = #generated
* section[sectionDiagnostik].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Laboruntersuchung des Blutes 19:40 Uhr, 12-Kanal-EKG 19:42 Uhr, kapilläre BGA 19:45 Uhr, Urinschnelltest und Urinkultur 19:50 Uhr. Befund: exsikkierte Patientin, tachykard mit Fieber und Zeichen der Sepsis.</div>"
* section[sectionDiagnostik].entry[BGAangefordert].reference = "urn:uuid:653131d8-27b9-4ff8-90e0-3063c4ed0c96"
* section[sectionDiagnostik].entry[EKGangefordert].reference = "urn:uuid:044179d3-d708-458f-ae5d-7c252579577d"
* section[sectionDiagnostik].entry[Mikrobiologieangefordert].reference = "urn:uuid:4bf4b8d2-f75f-49f1-b661-97ae726cee24"
* section[sectionMassnahmen].text.status = #generated
* section[sectionMassnahmen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Wechsel des Blasenkatheters, Anlage von zwei Venenverweilkanülen. Keine Isolation, da kein Verdacht auf einen multiresistenten Keim.</div>"
* section[sectionMassnahmen].entry[Isolation].reference = "urn:uuid:c27c4ef9-0c1f-427c-86ff-8549806aac0f"
* section[sectionPharmakotherapie].text.status = #generated
* section[sectionPharmakotherapie].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Imipenem 1 g i.v., 2 l kristalloide Vollelektrolytlösung E153</div>"
* section[sectionPharmakotherapie].entry[+].reference = "urn:uuid:bd5a09d0-ee04-49a9-b6b6-0016a43151d6"
* section[sectionPharmakotherapie].entry[+].reference = "urn:uuid:73267153-77b8-487c-a86f-390b35416692"
* section[sectionAbschlussdiagnosen].text.status = #generated
* section[sectionAbschlussdiagnosen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">A41.58 nosokomiale Urosepsis, R57.2 septischer Schock</div>"
* section[sectionAbschlussdiagnosen].entry[+].reference = "urn:uuid:9a0eb0fb-288c-4110-8a63-d9461f0dd159"
* section[sectionAbschlussdiagnosen].entry[+].reference = "urn:uuid:943731f2-1b6b-442b-acae-7e6a93995fb1"
* section[sectionProcedere].text.status = #generated
* section[sectionProcedere].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aufnahme auf die Intensivstation des Krankenhauses um 21:04 Uhr</div>"

Instance: aktin-beispiel-transitionsversion-storyboard2
InstanceOf: AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister
Usage: #example
Title: "Beispiel Storyboard 2: Urosepsis (Transitionsversion)"
Description: "Dokument-Bundle zu Storyboard 2: Einweisung durch den KV-Notdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (orange), CEDIS 007, Vitalparameter mit GCS und Pupillenbefunden, BGA, EKG und Mikrobiologie angefordert, Isolation nicht durchgeführt, Imipenem und Vollelektrolytlösung, Verlegung auf die Intensivstation, Abschlussdiagnosen A41.58 und R57.2"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:371f5b1e-3652-4ca3-8919-d9e84783d208"
* timestamp = "2024-01-16T21:04:00+01:00"
* entry[0].fullUrl = "urn:uuid:e7be80e6-778a-4fd6-88a8-2f364d8de7f9"
* entry[0].resource = SB2Composition
* entry[1].fullUrl = "urn:uuid:6fd08c8f-731f-4354-815a-63692d0faf11"
* entry[1].resource = SB2Patient
* entry[2].fullUrl = "urn:uuid:9dfb916b-3569-4064-baeb-21f071ab69fa"
* entry[2].resource = SB2Aufenthalt
* entry[3].fullUrl = "urn:uuid:e1789804-007b-4430-abdf-14f88e124100"
* entry[3].resource = SB2Kostentraeger
* entry[4].fullUrl = "urn:uuid:4df2971e-c47a-4ea1-b63d-8f4ce0c55c1b"
* entry[4].resource = SB2Zuweisung
* entry[5].fullUrl = "urn:uuid:cbbe07a0-58db-49ad-8df3-67418ac476f4"
* entry[5].resource = SB2Transportmittel
* entry[6].fullUrl = "urn:uuid:db50dabf-260f-4a70-9709-bfbe5681e16a"
* entry[6].resource = SB2Begleitung
* entry[7].fullUrl = "urn:uuid:17d80c2c-cb8d-460e-8e20-1d9265348a3f"
* entry[7].resource = SB2Ersteinschaetzung
* entry[8].fullUrl = "urn:uuid:a6fe30df-2cd7-42e5-b3c4-85e66558a3bd"
* entry[8].resource = SB2Manchester
* entry[9].fullUrl = "urn:uuid:9ffa6671-86fc-4eeb-baf4-55546deb4d2e"
* entry[9].resource = SB2Cedis
* entry[10].fullUrl = "urn:uuid:070fe314-fcef-4ac2-893e-f0a6a6f48e0a"
* entry[10].resource = SB2Atemfrequenz
* entry[11].fullUrl = "urn:uuid:c2f25500-473a-4ac7-9ab0-0fd044c8bb78"
* entry[11].resource = SB2Sauerstoffsaettigung
* entry[12].fullUrl = "urn:uuid:8159d511-5c10-4e08-ad35-dd39982b82df"
* entry[12].resource = SB2Blutdruck
* entry[13].fullUrl = "urn:uuid:07521006-84f1-449d-8208-835f13ffe3aa"
* entry[13].resource = SB2Herzfrequenz
* entry[14].fullUrl = "urn:uuid:274458d0-4acf-443f-89c2-81a370b8ee2f"
* entry[14].resource = SB2GCS
* entry[15].fullUrl = "urn:uuid:d5bc3850-92a8-4960-b182-23b1f97fd0b9"
* entry[15].resource = SB2Temperatur
* entry[16].fullUrl = "urn:uuid:3e14d952-1d5f-4845-9f05-3cc88c2b3f98"
* entry[16].resource = SB2PupilleRechts
* entry[17].fullUrl = "urn:uuid:6cf10cf0-5ec5-45aa-b263-c9e2f02cb79d"
* entry[17].resource = SB2PupilleLinks
* entry[18].fullUrl = "urn:uuid:bbe188ed-4086-476e-947a-d60047e6e81f"
* entry[18].resource = SB2PupillenreaktionRechts
* entry[19].fullUrl = "urn:uuid:f04f3666-af40-4a1d-838b-792ef5e27390"
* entry[19].resource = SB2PupillenreaktionLinks
* entry[20].fullUrl = "urn:uuid:653131d8-27b9-4ff8-90e0-3063c4ed0c96"
* entry[20].resource = SB2BGA
* entry[21].fullUrl = "urn:uuid:044179d3-d708-458f-ae5d-7c252579577d"
* entry[21].resource = SB2EKG
* entry[22].fullUrl = "urn:uuid:4bf4b8d2-f75f-49f1-b661-97ae726cee24"
* entry[22].resource = SB2Mikrobiologie
* entry[23].fullUrl = "urn:uuid:c27c4ef9-0c1f-427c-86ff-8549806aac0f"
* entry[23].resource = SB2Isolation
* entry[24].fullUrl = "urn:uuid:bd5a09d0-ee04-49a9-b6b6-0016a43151d6"
* entry[24].resource = SB2Imipenem
* entry[25].fullUrl = "urn:uuid:73267153-77b8-487c-a86f-390b35416692"
* entry[25].resource = SB2Vollelektrolytloesung
* entry[26].fullUrl = "urn:uuid:9a0eb0fb-288c-4110-8a63-d9461f0dd159"
* entry[26].resource = SB2DiagnoseSepsis
* entry[27].fullUrl = "urn:uuid:943731f2-1b6b-442b-acae-7e6a93995fb1"
* entry[27].resource = SB2DiagnoseSchock
* entry[28].fullUrl = "urn:uuid:bc19b99f-f5ec-4a83-907f-3f2cbc80877f"
* entry[28].resource = SB2Notfallepisode
* entry[29].fullUrl = "urn:uuid:83daafe0-4692-4091-85fa-a88001fe2897"
* entry[29].resource = SB2Einsatzprotokoll
* entry[30].fullUrl = "urn:uuid:a8f30aef-e744-4470-bcb3-1602d75c65ab"
* entry[30].resource = SB2Herkunft
