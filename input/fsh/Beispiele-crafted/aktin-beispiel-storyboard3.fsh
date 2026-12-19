// Beispiel zu Storyboard 3: Fahrradsturz mit distaler Radiusfraktur, Teil Notaufnahme
// Entwurf ohne klinische Prüfung. Für den Leitfaden entworfen, eine fachliche Durchsicht steht aus.
// Fortsetzung des präklinischen Beispiels aktin-beispiel-prae-trauma-qr (Einsatznummer 2024-0608-R-0212, Übergabe 14:58 Uhr).
// Angaben, die das präklinische Beispiel nicht nennt (Identifikatoren, Unfallzeitpunkt, Zeiten und Befunde in der Notaufnahme), sind Annahmen.

Instance: SB3Patient
InstanceOf: AKTIN_PR_patient
Usage: #inline
* identifier[Patientennummer].type = $v2-0203#MR
* identifier[Patientennummer].system = "https://krankenhaus.example/sid/pid"
* identifier[Patientennummer].value = "5301"
* identifier[VersichertenId].type = http://fhir.de/CodeSystem/identifier-type-de-basis#KVZ10
* identifier[VersichertenId].value = "R987654321"
* gender = #female
* birthDate = "1989-05-03"
* address[0].postalCode = "80999"

Instance: SB3Aufenthalt
InstanceOf: AKTIN_PR_aufenthalt
Usage: #inline
* identifier[Aufnahmenummer].type = $v2-0203#VN
* identifier[Aufnahmenummer].system = "https://krankenhaus.example/sid/fallnr"
* identifier[Aufnahmenummer].value = "F-2024-0608"
* identifier[Episodennummer].type = $aktin-cs-identifier-type#EPI "Episodennummer"
* identifier[Episodennummer].system = "https://krankenhaus.example/sid/episode"
* identifier[Episodennummer].value = "E-2024-0608-03"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB
* type[Kontaktebene] = http://fhir.de/CodeSystem/Kontaktebene#abteilungskontakt "Abteilungskontakt"
* serviceType.coding[0] = $SCT#4525004 "Emergency department patient visit (procedure)"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* period.start = "2024-06-08T14:58:00+02:00"
* period.end = "2024-06-08T17:40:00+02:00"
* hospitalization.admitSource = http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass#N "Notfall"
* hospitalization.dischargeDisposition = $SCT#183515008 "Referral to physician (procedure)"
* hospitalization.dischargeDisposition.text = "Entlassung nach Hause mit Wiedervorstellung in der unfallchirurgischen Sprechstunde"
* episodeOfCare.reference = "urn:uuid:0b5a5274-33ed-5f31-adaa-cbb7e6d18ae6"

Instance: SB3Kostentraeger
InstanceOf: AKTIN_PR_kostentrager
Usage: #inline
* status = #active
* type.coding[VersicherungsArtDeBasis] = http://fhir.de/CodeSystem/versicherungsart-de-basis#GKV
* subscriber.identifier.system = $kvid10
* subscriber.identifier.value = "R987654321"
* beneficiary.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* payor.identifier.system = $iknr
* payor.identifier.value = "109999999"
* payor.display = "Beispielkasse"

Instance: SB3Zuweisung
InstanceOf: AKTIN_PR_zuweisung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:58:00+02:00"
* code = $LOINC#11293-8 "Type of Referral source"
* valueCodeableConcept = $SCT#397721007 "Referral by emergency services (procedure)"

Instance: SB3Transportmittel
InstanceOf: AKTIN_PR_transportmittel
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:58:00+02:00"
* valueCodeableConcept = $SCT#44613004 "Ground transport ambulance (physical object)"

Instance: SB3Begleitung
InstanceOf: AKTIN_PR_medizinische_begleitung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:58:00+02:00"
* valueCodeableConcept = $SCT#715933006 "Provision of medical patient escort (procedure)"

Instance: SB3Ersteinschaetzung
InstanceOf: AKTIN_PR_ergebnis_der_ersteinschatzung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueCodeableConcept = $LOINC#LA21544-4 "Urgent"
* method = $SCT#713009001 "Manchester Triage System (assessment scale)"
* hasMember.reference = "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d"

Instance: SB3Manchester
InstanceOf: AKTIN_PR_manchester_triage_system
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueCodeableConcept = $aktin-mts#3 "dringend - gelb - 30 Minuten"
* component[aktin-pr-mtsprasentationsdiagramm].valueCodeableConcept = http://aktin.org/fhir/CodeSystem/aktin-cs-mts-presentationdiagram#17 "Extremitätenprobleme"

Instance: SB3Cedis
InstanceOf: AKTIN_PR_beschwerden_bei_vorstellung_cedis
Usage: #inline
* code = $CEDIS30#556 "Verletzung obere Extremität"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* onsetDateTime = "2024-06-08T14:05:00+02:00"
* note.text = "Sturz mit dem Fahrrad auf die ausgestreckte rechte Hand. Handgelenk rechts geschwollen und fehlgestellt. Präklinisch Piritramid und Schienung."

Instance: SB3Unfallursache
InstanceOf: AKTIN_PR_unfallursache
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:05:00+02:00"
* valueCodeableConcept = http://loinc.org#LA14094-9 "Unintentional"
* valueCodeableConcept.text = "Unfall"

Instance: SB3Unfallkinetik
InstanceOf: AKTIN_PR_unfallkinetik
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:05:00+02:00"
* valueCodeableConcept = $SCT#33036003 "Fall on same level (event)"
* valueCodeableConcept.text = "Ebenerdiger Sturz"

Instance: SB3Fahrzeug
InstanceOf: AKTIN_PR_fahrzeug_des_verunfallten
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:05:00+02:00"
* code.coding[AKTIN] = $AKTINBEOB#FLN-140 "Fahrzeug des Verunfallten"
* valueCodeableConcept = $SCT#31493009 "Pedal cycle, device (physical object)"
* valueCodeableConcept.text = "Fahrrad"

// Unfallart Traumaregister abgeleitet nach dem Vorschlag der Zuordnungsvorschrift (TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md, S-27):
// Ein Straßenfahrzeug ist dokumentiert (Fahrrad), das Fahrzeug entscheidet unabhängig von der Unfallkinetik: „Verkehr – Fahrrad“ (V19).
Instance: SB3Unfallart
InstanceOf: AKTIN_PR_unfallart_trauma_register
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T14:05:00+02:00"
* valueCodeableConcept = http://hl7.org/fhir/sid/icd-10#V19 "Pedal cycle rider injured in other and unspecified transport accidents"
* valueCodeableConcept.text = "Verkehr – Fahrrad"

Instance: SB3Atemfrequenz
InstanceOf: AKTIN_PR_vitalsigns_atemfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueQuantity = 16 '/min' "/min"

Instance: SB3Sauerstoffsaettigung
InstanceOf: AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueQuantity = 98 '%' "%"

Instance: SB3Blutdruck
InstanceOf: AKTIN_PR_vitalsigns_blutdruck
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* component[SystolicBP].valueQuantity = 126 'mm[Hg]' "mmHg"
* component[DiastolicBP].valueQuantity = 78 'mm[Hg]' "mmHg"

Instance: SB3Herzfrequenz
InstanceOf: AKTIN_PR_vitalsigns_herzfrequenz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueQuantity = 82 '/min' "/min"

Instance: SB3GCS
InstanceOf: AKTIN_PR_vitalsigns_glasgow_coma_scale
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueQuantity = 15 '1' "Punkte"
* component[Eye].valueCodeableConcept = $LOINC#LA6556-0 "Eyes open spontaneously"
* component[Verbal].valueCodeableConcept = $LOINC#LA6561-0 "Oriented"
* component[Motor].valueCodeableConcept = $LOINC#LA6567-7 "Obeys commands"

Instance: SB3Schmerz
InstanceOf: AKTIN_PR_vitalsigns_schmerz
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:03:00+02:00"
* valueQuantity = 4 '{score}' "Punkte"

Instance: SB3RoentgenHandgelenk
InstanceOf: AKTIN_PR_roentgen
Usage: #inline
* status = #completed
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* performedDateTime = "2024-06-08T15:25:00+02:00"
* bodySite = http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#obere-extremitaet "Obere Extremität"
* bodySite.text = "Handgelenk rechts in zwei Ebenen"

Instance: SB3Reposition
InstanceOf: AKTIN_PR_wildcard_therapie
Usage: #inline
* instantiatesUri = "https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"
* status = #completed
* code = $SCT#87971000 "Closed reduction of fracture of radius (procedure)"
* code.text = "Geschlossene Reposition der distalen Radiusfraktur rechts in Bruchspaltanästhesie"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* performedDateTime = "2024-06-08T16:20:00+02:00"

Instance: SB3Gipsschiene
InstanceOf: AKTIN_PR_wildcard_therapie
Usage: #inline
* instantiatesUri = "https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39/concept/2.16.840.1.113883.2.6.60.3.2.9.30092/2025-12-22T21:41:18"
* status = #completed
* code = $SCT#69737004 "Application of cast, plaster splint (procedure)"
* code.text = "Anlage einer dorsalen Unterarmgipsschiene rechts"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* performedDateTime = "2024-06-08T16:35:00+02:00"

Instance: SB3RoentgenKontrolle
InstanceOf: AKTIN_PR_roentgen
Usage: #inline
* status = #completed
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* performedDateTime = "2024-06-08T16:55:00+02:00"
* bodySite = http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#obere-extremitaet "Obere Extremität"
* bodySite.text = "Retentionskontrolle Handgelenk rechts im Gips"

Instance: SB3Metamizol
InstanceOf: ISiKMedikationsVerabreichung
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#N02BB02 "metamizole sodium"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Metamizol 1 g i.v."
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* context.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* effectiveDateTime = "2024-06-08T15:10:00+02:00"
* dosage.text = "1 g intravenös als Kurzinfusion"
* dosage.route = $SCT#47625008 "Intravenous route (qualifier value)"
* dosage.dose = 1 'g' "g"

// Seite der Fraktur: Seitenlokalisation am ICD-10-GM-Coding (wie in ISiK vorgesehen) und lateralisiertes SNOMED-CT-Konzept der internationalen Ausgabe (seit 2023-07-31).
// bodySite entfällt, weil die Körperstelle im Code enthalten ist.
Instance: SB3Diagnose
InstanceOf: AKTIN_PR_abschlussdiagnose
Usage: #inline
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* code.coding[ICD-10-GM] = http://fhir.de/CodeSystem/bfarm/icd-10-gm|2024#S52.51 "Distale Fraktur des Radius: Extensionsfraktur"
* code.coding[ICD-10-GM].version = "2024"
* code.coding[ICD-10-GM].extension[Seitenlokalisation].valueCoding = $icd-seitenlokalisation#R "rechts"
* code.coding[SNOMED-CT] = $SCT#18310001000004100 "Fracture of distal end of right radius (disorder)"
* code.text = "Distale Radiusfraktur rechts, Extensionsfraktur, geschlossen"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* recordedDate = "2024-06-08T17:40:00+02:00"

// Bezug zur Präklinik: dieselbe Einsatznummer wie im präklinischen Beispiel aktin-beispiel-prae-trauma-qr.
// Die Herkunft nennt nur Transportmittel und Begleitung. Die Angaben zum Unfall erhebt die Notaufnahme in der Anamnese, das präklinische Beispiel erfasst sie nicht.
Instance: SB3Notfallepisode
InstanceOf: AKTIN_PR_notfallepisode
Usage: #inline
* identifier[Einsatznummer].type = $aktin-cs-identifier-type#EINSATZ "Einsatznummer"
* identifier[Einsatznummer].system = "https://leitstelle.example/sid/einsatznummer"
* identifier[Einsatznummer].value = "2024-0608-R-0212"
* status = #finished
* patient.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* period.start = "2024-06-08T14:12:00+02:00"
* period.end = "2024-06-08T17:40:00+02:00"

Instance: SB3Einsatzprotokoll
InstanceOf: AKTIN_PR_dokumentverweis_praeklinik
Usage: #inline
* masterIdentifier.system = "urn:ietf:rfc:3986"
* masterIdentifier.value = "urn:uuid:e8abf93a-d7b4-5c45-8461-ad0926c50924"
* status = #current
* type = $LOINC#67796-3 "EMS patient care report - version 3 Document NEMSIS"
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* date = "2024-06-08T15:02:00+02:00"
* description = "Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212"
* content.attachment.contentType = #application/fhir+json
* content.attachment.url = "https://rettungsdienst.example/fhir/Bundle/e8abf93a-d7b4-5c45-8461-ad0926c50924"
* context.encounter.identifier.system = "https://leitstelle.example/sid/einsatznummer"
* context.encounter.identifier.value = "2024-0608-R-0212"
* context.encounter.display = "Einsatz des Rettungsdienstes"
* context.period.start = "2024-06-08T14:12:00+02:00"
* context.period.end = "2024-06-08T14:58:00+02:00"

Instance: SB3Herkunft
InstanceOf: AKTIN_PR_herkunft_praeklinik
Usage: #inline
* target[0].reference = "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7"
* target[1].reference = "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b"
* recorded = "2024-06-08T15:05:00+02:00"
* agent.who.display = "Notaufnahme Beispielklinikum"
* entity.role = #source
* entity.what.reference = "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb"

Instance: SB3Composition
InstanceOf: AKTIN_PR_episodenzusammenfassung_notaufnahmeregister
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* encounter.reference = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* date = "2024-06-08T17:40:00+02:00"
* author.display = "Notaufnahme Beispielklinikum"
* title = "Episodenzusammenfassung Notaufnahmeregister"
* section[sectionZuweisung].text.status = #generated
* section[sectionZuweisung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Zuweisung durch den Rettungsdienst</div>"
* section[sectionZuweisung].entry.reference = "urn:uuid:e9cceb13-9d1a-5020-9aea-c2e19e65c1de"
* section[sectionTransportmittel].text.status = #generated
* section[sectionTransportmittel].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Rettungswagen mit medizinischer Begleitung, Ankunft 14:58 Uhr</div>"
* section[sectionTransportmittel].entry[Transportmethode].reference = "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7"
* section[sectionTransportmittel].entry[MedizinischeBegleitung].reference = "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b"
* section[sectionZusatzmodule].text.status = #generated
* section[sectionZusatzmodule].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Präklinische Episodenzusammenfassung des Rettungsdienstes zum Einsatz 2024-0608-R-0212</div>"
* section[sectionZusatzmodule].entry[PraeklinischesProtokoll].reference = "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb"
* section[sectionErsteinschatzung].text.status = #generated
* section[sectionErsteinschatzung].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Manchester Triage System um 15:03 Uhr: gelb. Präsentationsdiagramm: Extremitätenprobleme</div>"
* section[sectionErsteinschatzung].entry[Ersteinschatzung].reference = "urn:uuid:fe67faaa-27e9-5890-806e-03505ab9ce63"
* section[sectionErsteinschatzung].entry[Manchester].reference = "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d"
* section[sectionNotfallanamnese].text.status = #generated
* section[sectionNotfallanamnese].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Sturz mit dem Fahrrad gegen 14:05 Uhr auf ebener Strecke, Abstützen mit der ausgestreckten rechten Hand. Kein Kopfanprall, Helm getragen. Keine Vorerkrankungen, keine regelmäßigen Medikamente. Präklinisch 7,5 mg Piritramid i.v., 500 ml Vollelektrolytlösung und Schienung des rechten Unterarms.</div>"
* section[sectionNotfallanamnese].entry[Unfallursache].reference = "urn:uuid:6c00af80-078f-5b65-82f9-8faacca2b520"
* section[sectionNotfallanamnese].entry[Unfallkinetik].reference = "urn:uuid:647fc30f-81c6-5abc-8aeb-75cf16f046da"
* section[sectionNotfallanamnese].entry[Fahrzeug].reference = "urn:uuid:7b575ad3-2b78-5ae4-9536-ce2036eceb75"
* section[sectionNotfallanamnese].entry[Unfallart].reference = "urn:uuid:a70f8daa-b3ec-5981-b1ba-7eeee0913b6c"
* section[sectionBeschwerden].text.status = #generated
* section[sectionBeschwerden].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Schmerzen, Schwellung und Fehlstellung des rechten Handgelenks. Leitsymptom: Verletzung obere Extremität (CEDIS 556)</div>"
* section[sectionBeschwerden].entry[Cedis].reference = "urn:uuid:ece1f442-f017-5909-a84f-9f6d36a668e2"
* section[sectionAllergien].text.status = #generated
* section[sectionAllergien].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Keine Allergien bekannt</div>"
* section[sectionVitalparameter].text.status = #generated
* section[sectionVitalparameter].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Atemfrequenz 16/min, SpO2 98 %, Blutdruck 126/78 mmHg, Herzfrequenz 82/min, GCS 15, Schmerz 4 von 10</div>"
* section[sectionVitalparameter].entry[Atemfrequenz].reference = "urn:uuid:106cd97d-f113-5e25-9197-270b4eb67c23"
* section[sectionVitalparameter].entry[PulsoximetrischeSauerstoffsaettigung].reference = "urn:uuid:559743f0-f250-5547-9bae-11378558e62f"
* section[sectionVitalparameter].entry[Blutdruck].reference = "urn:uuid:2bfccc85-53ee-5c36-95c1-ebc36de33cbd"
* section[sectionVitalparameter].entry[Herzfrequenz].reference = "urn:uuid:dee5d967-ea20-5ab3-8b13-8f8530de2e88"
* section[sectionVitalparameter].entry[GlasgowComaScale].reference = "urn:uuid:cc22856e-9393-5ff0-9f1b-809309b91b78"
* section[sectionVitalparameter].entry[Schmerz].reference = "urn:uuid:985f0677-6b27-5078-b7e4-663d14f2112d"
* section[sectionDiagnostik].text.status = #generated
* section[sectionDiagnostik].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Röntgen Handgelenk rechts in zwei Ebenen um 15:25 Uhr: dislozierte distale Radiusfraktur (Extensionsfraktur), keine Gelenkbeteiligung. Retentionskontrolle im Gips um 16:55 Uhr: achsgerechte Stellung.</div>"
* section[sectionDiagnostik].entry[Roentgen][0].reference = "urn:uuid:70583511-5f8a-5211-8cb5-936b3fc306de"
* section[sectionDiagnostik].entry[Roentgen][1].reference = "urn:uuid:85cf007c-324e-5f27-ab27-dbbf8f3895cb"
* section[sectionMassnahmen].text.status = #generated
* section[sectionMassnahmen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Geschlossene Reposition in Bruchspaltanästhesie um 16:20 Uhr, Anlage einer dorsalen Unterarmgipsschiene um 16:35 Uhr</div>"
* section[sectionMassnahmen].entry[WildcardTherapie][0].reference = "urn:uuid:87cac2aa-c6d3-51e4-9f38-ffa4e696e888"
* section[sectionMassnahmen].entry[WildcardTherapie][1].reference = "urn:uuid:c2e4085f-aea5-574b-a7e7-5a076094f045"
* section[sectionPharmakotherapie].text.status = #generated
* section[sectionPharmakotherapie].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Metamizol 1 g i.v. um 15:10 Uhr</div>"
* section[sectionPharmakotherapie].entry[+].reference = "urn:uuid:30302a68-2bf6-51d0-84c5-bfe61feb13d9"
* section[sectionAbschlussdiagnosen].text.status = #generated
* section[sectionAbschlussdiagnosen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">S52.51 distale Radiusfraktur rechts, Extensionsfraktur</div>"
* section[sectionAbschlussdiagnosen].entry[+].reference = "urn:uuid:14460c34-a428-562f-b75a-cae5d338cd05"
* section[sectionProcedere].text.status = #generated
* section[sectionProcedere].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Entlassung nach Hause um 17:40 Uhr. Wiedervorstellung in der unfallchirurgischen Sprechstunde zur Röntgenkontrolle und Entscheidung über das weitere Vorgehen.</div>"

Instance: aktin-beispiel-transitionsversion-storyboard3
InstanceOf: AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister
Usage: #example
Title: "Beispiel Storyboard 3: Fahrradsturz (Transitionsversion, Entwurf ohne klinische Prüfung)"
Description: "Dokument-Bundle zu Storyboard 3, Fortsetzung des präklinischen Beispiels: Zuweisung durch den Rettungsdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (gelb), CEDIS 556, Unfallursache, Unfallkinetik, Fahrzeug des Verunfallten (Fahrrad) und daraus abgeleitete Unfallart Traumaregister (V19), Vitalparameter mit Schmerz, zwei Röntgenuntersuchungen, Reposition und Gipsschiene, Metamizol, Abschlussdiagnose S52.51 mit Seitenlokalisation rechts, Entlassung mit Wiedervorstellung. Entwurf ohne klinische Prüfung."
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3c1b8282-cf5e-5041-85e1-26327ab0a875"
* timestamp = "2024-06-08T17:40:00+02:00"
* entry[0].fullUrl = "urn:uuid:457c95aa-24ba-543c-b2c0-304d9678b9a2"
* entry[0].resource = SB3Composition
* entry[1].fullUrl = "urn:uuid:acdd01f1-e7c3-51c4-8a3c-ba446c768d24"
* entry[1].resource = SB3Patient
* entry[2].fullUrl = "urn:uuid:36d62b4f-8efa-5578-b58f-31a987d9ae84"
* entry[2].resource = SB3Aufenthalt
* entry[3].fullUrl = "urn:uuid:e3ae4ea4-894d-5571-9caa-ce1a1ce020e6"
* entry[3].resource = SB3Kostentraeger
* entry[4].fullUrl = "urn:uuid:e9cceb13-9d1a-5020-9aea-c2e19e65c1de"
* entry[4].resource = SB3Zuweisung
* entry[5].fullUrl = "urn:uuid:7fbaed37-22e6-5efc-9b4b-5afd064bfde7"
* entry[5].resource = SB3Transportmittel
* entry[6].fullUrl = "urn:uuid:b26e1f41-340c-5a88-8923-686b047e4f2b"
* entry[6].resource = SB3Begleitung
* entry[7].fullUrl = "urn:uuid:fe67faaa-27e9-5890-806e-03505ab9ce63"
* entry[7].resource = SB3Ersteinschaetzung
* entry[8].fullUrl = "urn:uuid:d42a2236-cc8f-58e5-bb21-cc49bef8f63d"
* entry[8].resource = SB3Manchester
* entry[9].fullUrl = "urn:uuid:ece1f442-f017-5909-a84f-9f6d36a668e2"
* entry[9].resource = SB3Cedis
* entry[10].fullUrl = "urn:uuid:6c00af80-078f-5b65-82f9-8faacca2b520"
* entry[10].resource = SB3Unfallursache
* entry[11].fullUrl = "urn:uuid:647fc30f-81c6-5abc-8aeb-75cf16f046da"
* entry[11].resource = SB3Unfallkinetik
* entry[12].fullUrl = "urn:uuid:7b575ad3-2b78-5ae4-9536-ce2036eceb75"
* entry[12].resource = SB3Fahrzeug
* entry[13].fullUrl = "urn:uuid:a70f8daa-b3ec-5981-b1ba-7eeee0913b6c"
* entry[13].resource = SB3Unfallart
* entry[14].fullUrl = "urn:uuid:106cd97d-f113-5e25-9197-270b4eb67c23"
* entry[14].resource = SB3Atemfrequenz
* entry[15].fullUrl = "urn:uuid:559743f0-f250-5547-9bae-11378558e62f"
* entry[15].resource = SB3Sauerstoffsaettigung
* entry[16].fullUrl = "urn:uuid:2bfccc85-53ee-5c36-95c1-ebc36de33cbd"
* entry[16].resource = SB3Blutdruck
* entry[17].fullUrl = "urn:uuid:dee5d967-ea20-5ab3-8b13-8f8530de2e88"
* entry[17].resource = SB3Herzfrequenz
* entry[18].fullUrl = "urn:uuid:cc22856e-9393-5ff0-9f1b-809309b91b78"
* entry[18].resource = SB3GCS
* entry[19].fullUrl = "urn:uuid:985f0677-6b27-5078-b7e4-663d14f2112d"
* entry[19].resource = SB3Schmerz
* entry[20].fullUrl = "urn:uuid:70583511-5f8a-5211-8cb5-936b3fc306de"
* entry[20].resource = SB3RoentgenHandgelenk
* entry[21].fullUrl = "urn:uuid:85cf007c-324e-5f27-ab27-dbbf8f3895cb"
* entry[21].resource = SB3RoentgenKontrolle
* entry[22].fullUrl = "urn:uuid:87cac2aa-c6d3-51e4-9f38-ffa4e696e888"
* entry[22].resource = SB3Reposition
* entry[23].fullUrl = "urn:uuid:c2e4085f-aea5-574b-a7e7-5a076094f045"
* entry[23].resource = SB3Gipsschiene
* entry[24].fullUrl = "urn:uuid:30302a68-2bf6-51d0-84c5-bfe61feb13d9"
* entry[24].resource = SB3Metamizol
* entry[25].fullUrl = "urn:uuid:14460c34-a428-562f-b75a-cae5d338cd05"
* entry[25].resource = SB3Diagnose
* entry[26].fullUrl = "urn:uuid:0b5a5274-33ed-5f31-adaa-cbb7e6d18ae6"
* entry[26].resource = SB3Notfallepisode
* entry[27].fullUrl = "urn:uuid:03d3c8b7-2460-59a7-9579-93ffc49420cb"
* entry[27].resource = SB3Einsatzprotokoll
* entry[28].fullUrl = "urn:uuid:1276f072-c82f-5d7f-b97a-87587609f233"
* entry[28].resource = SB3Herkunft
