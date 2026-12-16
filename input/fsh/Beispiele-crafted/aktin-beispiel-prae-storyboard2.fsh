// Rettungsdienst-Beispiel zum Storyboard 2 (Urosepsis), erzeugt mit gen_prae_sb2.py.
// Das Storyboard beschreibt die Notaufnahme. Alle präklinischen Angaben sind für das Beispiel angenommen
// und fachlich abgestimmt: Vitalwerte, Bewusstseinslage, GCS, Verdachtsdiagnose, Infusion, Zeiten, Einsatznummer, Projekt-ID.
// Das Beispiel ist ein Paar: die QuestionnaireResponse (Auszug) und das Dokument, das aus ihr entstehen soll.

Instance: PSB2Composition
InstanceOf: AKTIN_PR_prae_episodenzusammenfassung
Usage: #inline
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
* status = #preliminary
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* date = "2024-01-16T19:18:00+01:00"
* author.reference = "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877"
* title = "Präklinische Episodenzusammenfassung"
* section[sectionVitalparameter].code.text = "Vitalparameter und Scores"
* section[sectionVitalparameter].text.status = #generated
* section[sectionVitalparameter].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Erstbefund 18:49 Uhr: Atemfrequenz 24/min, SpO2 89 % bei Raumluft, Blutdruck 90/55 mmHg, Herzfrequenz 112/min, Temperatur 38,9 °C, Blutzucker 148 mg/dl, GCS 12, qSOFA 3. Abschlussbefund 19:16 Uhr: Atemfrequenz 22/min, SpO2 93 % unter Sauerstoff, Blutdruck 95/58 mmHg, Herzfrequenz 106/min, GCS 12. Alter 80 Jahre.</div>"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:d7439293-a0fc-588b-baac-86d9c2c884c9"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:30ab8cdf-c784-5ac8-bf20-182912fba46e"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:1304ed3b-bd82-581f-b4f3-c3b518613cd6"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:77a704b0-14f0-5511-a277-604483797899"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:bc0730e3-6055-5234-9c2d-25cdcef71bf3"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:70bd54ed-4d19-54c8-86a8-ba41e4a2d5ed"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:1fcf33cd-006c-5105-aefc-035097f99335"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:20fc06f9-c7a5-5f02-ba0b-36ed5767c762"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:56b0a05a-9fa8-5b51-898b-1487d63d091b"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:c5a86538-bcd7-57e6-b956-6759f35d3bef"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:25ca8616-8dcd-523a-a2a7-95fe45691323"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:b30fdae7-7534-5ae9-9383-4c7f649d26d8"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:6a158417-8b87-5f84-9f03-8aaaf74d8bfa"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:b5f87a96-3c29-5413-ac68-c3889b7dda02"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:79c8137f-51f6-5efc-ba1a-ad8d7537037e"
* section[sectionVitalparameter].entry[+].reference = "urn:uuid:16661405-8969-5d5b-a3f9-be13e9d34776"
* section[sectionBefunde].code.text = "Befunde"
* section[sectionBefunde].text.status = #generated
* section[sectionBefunde].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Bewusstseinslage im Erstbefund und im Abschlussbefund: reagiert auf Ansprache. Pupillen im Erstbefund beidseits mittelweit, Lichtreaktion beidseits prompt</div>"
* section[sectionBefunde].entry[+].reference = "urn:uuid:cbd5a4d2-af69-5f5b-b5d6-de96c711e957"
* section[sectionBefunde].entry[+].reference = "urn:uuid:7a6b213e-b1f6-5fb8-9f92-ef0302e18cb9"
* section[sectionBefunde].entry[+].reference = "urn:uuid:0d6f3a52-5c0e-4b7e-9a41-2f8f1c3e7a10"
* section[sectionBefunde].entry[+].reference = "urn:uuid:8b1e6c74-93a2-4d5f-b0c6-71e2a4d95f33"
* section[sectionBefunde].entry[+].reference = "urn:uuid:c47a9e15-2b68-4f03-8d7a-5e916b0c2d48"
* section[sectionBefunde].entry[+].reference = "urn:uuid:f2905b83-6e1d-4c97-a35b-0d48c7e61a92"
* section[sectionVerdachtsdiagnosen].code.text = "Verdachtsdiagnosen"
* section[sectionVerdachtsdiagnosen].text.status = #generated
* section[sectionVerdachtsdiagnosen].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Verdachtsdiagnose: Sepsis / septischer Schock</div>"
* section[sectionVerdachtsdiagnosen].entry[+].reference = "urn:uuid:6b33c15e-0d8b-563c-bb71-00866d14e081"
* section[sectionMedikation].code.text = "Medikation"
* section[sectionMedikation].text.status = #generated
* section[sectionMedikation].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Vollelektrolytlösung 500 ml intravenös</div>"
* section[sectionMedikation].entry[+].reference = "urn:uuid:b7213706-7401-5096-b7ce-2d536b53820b"

Instance: PSB2Patient
InstanceOf: AKTIN_PR_patient
Usage: #inline
* identifier[VersichertenId].type = http://fhir.de/CodeSystem/identifier-type-de-basis#KVZ10
* identifier[VersichertenId].value = "E123456789"
* name.use = #official
* name.family = "Meier"
* name.given = "Erna"
* gender = #female
* birthDate = "1943-09-12"
* address[0].postalCode = "01999"

Instance: PSB2Einsatz
InstanceOf: AKTIN_PR_prae_einsatz
Usage: #inline
* identifier.value = "2024-0116-R-0457"
* status = #finished
* class = $v3-act-code#FLD "field"
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* episodeOfCare.reference = "urn:uuid:30450cb7-e40b-5cb4-bfa0-64bccd0fa7b5"
* serviceProvider.reference = "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877"
* period.start = "2024-01-16T18:38:00+01:00"
* period.end = "2024-01-16T19:16:00+01:00"

Instance: PSB2Standort
InstanceOf: AKTIN_PR_prae_standort
Usage: #inline
* identifier[ProjektID].type = $aktin-cs-identifier-type#PROJEKT "Projekt-ID"
* identifier[ProjektID].value = "RW-0815-03"

Instance: PSB2Notfallepisode
InstanceOf: AKTIN_PR_notfallepisode
Usage: #inline
* identifier[Einsatznummer].type = $aktin-cs-identifier-type#EINSATZ "Einsatznummer"
* identifier[Einsatznummer].value = "2024-0116-R-0457"
* status = #active
* patient.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* period.start = "2024-01-16T18:38:00+01:00"

Instance: PSB2BewusstseinErst
InstanceOf: AKTIN_PR_prae_bewusstseinslage
Usage: #inline
* code.text = "Bewusstseinslage"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueCodeableConcept.coding[0] = $SCT#300202002 "Responds to voice"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage#03
* valueCodeableConcept.text = "reagiert auf Ansprache"

Instance: PSB2PupilleRechts
InstanceOf: AKTIN_PR_pupillenweite
Usage: #inline
* code.text = "Pupillenweite"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[art].coding = http://terminology.hl7.org/CodeSystem/observation-category#exam
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* bodySite = $SCT#52378001 "Structure of pupil of right eye"
* valueCodeableConcept.coding[0] = $SCT#420335002 "Medium size pupil"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite#02
* valueCodeableConcept.text = "beidseits mittelweit"

Instance: PSB2PupilleLinks
InstanceOf: AKTIN_PR_pupillenweite
Usage: #inline
* code.text = "Pupillenweite"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[art].coding = http://terminology.hl7.org/CodeSystem/observation-category#exam
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* bodySite = $SCT#16089004 "Structure of pupil of left eye"
* valueCodeableConcept.coding[0] = $SCT#420335002 "Medium size pupil"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite#02
* valueCodeableConcept.text = "beidseits mittelweit"

Instance: PSB2LichtreaktionRechts
InstanceOf: AKTIN_PR_pupillenreaktion
Usage: #inline
* code.text = "Pupillenreaktion"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[art].coding = http://terminology.hl7.org/CodeSystem/observation-category#exam
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* bodySite = $SCT#52378001 "Structure of pupil of right eye"
* valueCodeableConcept.coding[0] = $LOINC#LA25441-9 "Reactive to light"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion#00
* valueCodeableConcept.text = "beidseits prompt"

Instance: PSB2LichtreaktionLinks
InstanceOf: AKTIN_PR_pupillenreaktion
Usage: #inline
* code.text = "Pupillenreaktion"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[art].coding = http://terminology.hl7.org/CodeSystem/observation-category#exam
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* bodySite = $SCT#16089004 "Structure of pupil of left eye"
* valueCodeableConcept.coding[0] = $LOINC#LA25441-9 "Reactive to light"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion#00
* valueCodeableConcept.text = "beidseits prompt"

Instance: PSB2GCSErst
InstanceOf: AKTIN_PR_vitalsigns_glasgow_coma_scale
Usage: #inline
* code.coding[snomed] = $SCT#248241002 "Glasgow coma score (observable entity)"
* code.text = "Glasgow Coma Scale (GCS)"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[survey] = http://terminology.hl7.org/CodeSystem/observation-category#survey
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 12 '1' "Punkte"
* component[Eye].valueCodeableConcept = $LOINC#LA6555-2 "Eye opening to verbal command"
* component[Verbal].valueCodeableConcept = $LOINC#LA6560-2 "Confused"
* component[Motor].valueCodeableConcept = $LOINC#LA6566-9 "Localizing pain"

Instance: PSB2AtemfrequenzErst
InstanceOf: AKTIN_PR_vitalsigns_atemfrequenz
Usage: #inline
* code.coding[snomed] = $SCT#86290005 "Respiratory rate (observable entity)"
* code.text = "Atemfrequenz"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 24 '/min' "/min"

Instance: PSB2SpO2Erst
InstanceOf: AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung
Usage: #inline
* code.coding[snomed] = $SCT#442476006 "Arterial oxygen saturation (observable entity)"
* code.text = "Pulsoximetrische Sauerstoffsättigung"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 89 '%' "%"

Instance: PSB2SpO2RaumluftErst
InstanceOf: AKTIN_PR_prae_spo2_raumluft
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueBoolean = true

Instance: PSB2BlutdruckErst
InstanceOf: AKTIN_PR_vitalsigns_blutdruck
Usage: #inline
* code.coding[snomed] = $SCT#75367002
* code.text = "Blutdruck"
* component[SystolicBP].code.coding[SCT] = $SCT#271649006 "Systolic blood pressure (observable entity)"
* component[DiastolicBP].code.coding[SCT] = $SCT#271650006 "Diastolic blood pressure (observable entity)"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* component[SystolicBP].valueQuantity = 90 'mm[Hg]' "mmHg"
* component[DiastolicBP].valueQuantity = 55 'mm[Hg]' "mmHg"

Instance: PSB2HerzfrequenzErst
InstanceOf: AKTIN_PR_vitalsigns_herzfrequenz
Usage: #inline
* code.coding[snomed] = $SCT#364075005 "Heart rate (observable entity)"
* code.text = "Herzfrequenz"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 112 '/min' "/min"

Instance: PSB2Temperatur
InstanceOf: AKTIN_PR_vitalsigns_korperkerntemperatur
Usage: #inline
* code.coding[snomed] = $SCT#276885007 "Core body temperature (observable entity)"
* code.text = "Körperkerntemperatur"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 38.9 'Cel' "°C"

Instance: PSB2Blutzucker
InstanceOf: AKTIN_PR_prae_blutzucker
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueQuantity = 148 'mg/dL' "mg/dl"

Instance: PSB2qSOFA
InstanceOf: AKTIN_PR_prae_qsofa
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#erstbefund
* valueInteger = 3

Instance: PSB2Alter
InstanceOf: AKTIN_PR_prae_alter
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* extension[alterSicherheit].valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-gesichert-geschaetzt#01
* effectiveDateTime = "2024-01-16T18:49:00+01:00"
* valueQuantity = 80 'a' "Jahre"

Instance: PSB2BewusstseinAbschluss
InstanceOf: AKTIN_PR_prae_bewusstseinslage
Usage: #inline
* code.text = "Bewusstseinslage"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueCodeableConcept.coding[0] = $SCT#300202002 "Responds to voice"
* valueCodeableConcept.coding[1] = http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage#03
* valueCodeableConcept.text = "reagiert auf Ansprache"

Instance: PSB2GCSAbschluss
InstanceOf: AKTIN_PR_vitalsigns_glasgow_coma_scale
Usage: #inline
* code.coding[snomed] = $SCT#248241002 "Glasgow coma score (observable entity)"
* code.text = "Glasgow Coma Scale (GCS)"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[survey] = http://terminology.hl7.org/CodeSystem/observation-category#survey
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueQuantity = 12 '1' "Punkte"

Instance: PSB2AtemfrequenzAbschluss
InstanceOf: AKTIN_PR_vitalsigns_atemfrequenz
Usage: #inline
* code.coding[snomed] = $SCT#86290005 "Respiratory rate (observable entity)"
* code.text = "Atemfrequenz"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueQuantity = 22 '/min' "/min"

Instance: PSB2SpO2Abschluss
InstanceOf: AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung
Usage: #inline
* code.coding[snomed] = $SCT#442476006 "Arterial oxygen saturation (observable entity)"
* code.text = "Pulsoximetrische Sauerstoffsättigung"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueQuantity = 93 '%' "%"

Instance: PSB2SpO2RaumluftAbschluss
InstanceOf: AKTIN_PR_prae_spo2_raumluft
Usage: #inline
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueBoolean = false

Instance: PSB2BlutdruckAbschluss
InstanceOf: AKTIN_PR_vitalsigns_blutdruck
Usage: #inline
* code.coding[snomed] = $SCT#75367002
* code.text = "Blutdruck"
* component[SystolicBP].code.coding[SCT] = $SCT#271649006 "Systolic blood pressure (observable entity)"
* component[DiastolicBP].code.coding[SCT] = $SCT#271650006 "Diastolic blood pressure (observable entity)"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* component[SystolicBP].valueQuantity = 95 'mm[Hg]' "mmHg"
* component[DiastolicBP].valueQuantity = 58 'mm[Hg]' "mmHg"

Instance: PSB2HerzfrequenzAbschluss
InstanceOf: AKTIN_PR_vitalsigns_herzfrequenz
Usage: #inline
* code.coding[snomed] = $SCT#364075005 "Heart rate (observable entity)"
* code.text = "Herzfrequenz"
* status = #final
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectiveDateTime = "2024-01-16T19:16:00+01:00"
* category[VSCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs
* category[befundzeitpunkt] = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt#abschlussbefund
* valueQuantity = 106 '/min' "/min"

Instance: PSB2Verdachtsdiagnose
InstanceOf: AKTIN_PR_prae_verdachtsdiagnose
Usage: #inline
* verificationStatus = $condition-ver-status#provisional
* code.coding[MIND] = http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen#1808
* code.text = "Sepsis/sept. Schock"
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* encounter.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* recordedDate = "2024-01-16T18:49:00+01:00"

Instance: PSB2Infusion
InstanceOf: AKTIN_PR_prae_medikationsgabe
Usage: #inline
* status = #completed
* medicationCodeableConcept.coding[MIND-Infusion] = http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen#3002iv
* medicationCodeableConcept.coding[SCT] = $SCT#312061002 "Electrolyte-containing product"
* medicationCodeableConcept.coding[ATC-DE] = $ATC_DE#B05BB01 "electrolytes"
* medicationCodeableConcept.coding[ATC-DE].version = "2026"
* medicationCodeableConcept.text = "Vollelektrolytlösung i.v."
* subject.reference = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* context.reference = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* effectivePeriod.start = "2024-01-16T18:38:00+01:00"
* effectivePeriod.end = "2024-01-16T19:16:00+01:00"
* dosage.text = "500 ml"
* dosage.route.coding[SNOMED-CT] = $SCT#47625008 "Intravenous route"
* dosage.dose = 500 'mL' "ml"

Instance: aktin-beispiel-prae-storyboard2
InstanceOf: AKTIN_PR_prae_bundle_episodenzusammenfassung
Usage: #example
Title: "Beispiel Präklinik zum Storyboard 2: Urosepsis (Präklinische Episodenzusammenfassung)"
Description: "Dokument-Bundle des Rettungsdienstes zum Storyboard 2 mit angenommenen Werten: Einsatz mit Einsatznummer, Notfallepisode, Erstbefund und Abschlussbefund mit Vitalwerten, Bewusstseinslage, GCS, Blutzucker und qSOFA, Verdachtsdiagnose Sepsis, Vollelektrolytlösung 500 ml. Erwartetes Ergebnis der Transformation der QuestionnaireResponse aktin-beispiel-prae-storyboard2-qr."
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2c620f72-5611-4bb8-8e7b-de7124c98407"
* timestamp = "2024-01-16T19:18:00+01:00"
* entry[0].fullUrl = "urn:uuid:5b616c52-1a73-5a39-b36c-bc0d95fc6d21"
* entry[0].resource = PSB2Composition
* entry[1].fullUrl = "urn:uuid:34b56269-8b29-5e05-8d08-ab6a56412912"
* entry[1].resource = PSB2Patient
* entry[2].fullUrl = "urn:uuid:6cb841bd-fc56-5569-b634-46c49f6818a5"
* entry[2].resource = PSB2Einsatz
* entry[3].fullUrl = "urn:uuid:bec29895-8bed-57b9-af9a-cf0f839ac877"
* entry[3].resource = PSB2Standort
* entry[4].fullUrl = "urn:uuid:30450cb7-e40b-5cb4-bfa0-64bccd0fa7b5"
* entry[4].resource = PSB2Notfallepisode
* entry[5].fullUrl = "urn:uuid:cbd5a4d2-af69-5f5b-b5d6-de96c711e957"
* entry[5].resource = PSB2BewusstseinErst
* entry[6].fullUrl = "urn:uuid:d7439293-a0fc-588b-baac-86d9c2c884c9"
* entry[6].resource = PSB2GCSErst
* entry[7].fullUrl = "urn:uuid:30ab8cdf-c784-5ac8-bf20-182912fba46e"
* entry[7].resource = PSB2AtemfrequenzErst
* entry[8].fullUrl = "urn:uuid:1304ed3b-bd82-581f-b4f3-c3b518613cd6"
* entry[8].resource = PSB2SpO2Erst
* entry[9].fullUrl = "urn:uuid:77a704b0-14f0-5511-a277-604483797899"
* entry[9].resource = PSB2SpO2RaumluftErst
* entry[10].fullUrl = "urn:uuid:bc0730e3-6055-5234-9c2d-25cdcef71bf3"
* entry[10].resource = PSB2BlutdruckErst
* entry[11].fullUrl = "urn:uuid:70bd54ed-4d19-54c8-86a8-ba41e4a2d5ed"
* entry[11].resource = PSB2HerzfrequenzErst
* entry[12].fullUrl = "urn:uuid:1fcf33cd-006c-5105-aefc-035097f99335"
* entry[12].resource = PSB2Temperatur
* entry[13].fullUrl = "urn:uuid:20fc06f9-c7a5-5f02-ba0b-36ed5767c762"
* entry[13].resource = PSB2Blutzucker
* entry[14].fullUrl = "urn:uuid:56b0a05a-9fa8-5b51-898b-1487d63d091b"
* entry[14].resource = PSB2qSOFA
* entry[15].fullUrl = "urn:uuid:c5a86538-bcd7-57e6-b956-6759f35d3bef"
* entry[15].resource = PSB2Alter
* entry[16].fullUrl = "urn:uuid:7a6b213e-b1f6-5fb8-9f92-ef0302e18cb9"
* entry[16].resource = PSB2BewusstseinAbschluss
* entry[17].fullUrl = "urn:uuid:25ca8616-8dcd-523a-a2a7-95fe45691323"
* entry[17].resource = PSB2GCSAbschluss
* entry[18].fullUrl = "urn:uuid:b30fdae7-7534-5ae9-9383-4c7f649d26d8"
* entry[18].resource = PSB2AtemfrequenzAbschluss
* entry[19].fullUrl = "urn:uuid:6a158417-8b87-5f84-9f03-8aaaf74d8bfa"
* entry[19].resource = PSB2SpO2Abschluss
* entry[20].fullUrl = "urn:uuid:b5f87a96-3c29-5413-ac68-c3889b7dda02"
* entry[20].resource = PSB2SpO2RaumluftAbschluss
* entry[21].fullUrl = "urn:uuid:79c8137f-51f6-5efc-ba1a-ad8d7537037e"
* entry[21].resource = PSB2BlutdruckAbschluss
* entry[22].fullUrl = "urn:uuid:16661405-8969-5d5b-a3f9-be13e9d34776"
* entry[22].resource = PSB2HerzfrequenzAbschluss
* entry[23].fullUrl = "urn:uuid:6b33c15e-0d8b-563c-bb71-00866d14e081"
* entry[23].resource = PSB2Verdachtsdiagnose
* entry[24].fullUrl = "urn:uuid:b7213706-7401-5096-b7ce-2d536b53820b"
* entry[24].resource = PSB2Infusion
* entry[25].fullUrl = "urn:uuid:0d6f3a52-5c0e-4b7e-9a41-2f8f1c3e7a10"
* entry[25].resource = PSB2PupilleRechts
* entry[26].fullUrl = "urn:uuid:8b1e6c74-93a2-4d5f-b0c6-71e2a4d95f33"
* entry[26].resource = PSB2PupilleLinks
* entry[27].fullUrl = "urn:uuid:c47a9e15-2b68-4f03-8d7a-5e916b0c2d48"
* entry[27].resource = PSB2LichtreaktionRechts
* entry[28].fullUrl = "urn:uuid:f2905b83-6e1d-4c97-a35b-0d48c7e61a92"
* entry[28].resource = PSB2LichtreaktionLinks

Instance: aktin-beispiel-prae-storyboard2-qr
InstanceOf: QuestionnaireResponse
Usage: #example
Title: "Beispiel Präklinik zum Storyboard 2: QuestionnaireResponse (Auszug)"
Description: "Auszug einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll mit den Angaben, aus denen die präklinische Episodenzusammenfassung aktin-beispiel-prae-storyboard2 entsteht. Der Auszug enthält nicht alle Pflichtfelder des Questionnaire und trägt deshalb den Status in-progress."
* questionnaire = "http://aktin.org/fhir/Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll"
* status = #in-progress
* authored = "2024-01-16T19:18:00+01:00"
* item[0].linkId = "Strukturdaten"
* item[0].text = "Strukturdaten"
* item[0].item[0].linkId = "ProjektID"
* item[0].item[0].text = "Projekt-ID"
* item[0].item[0].answer.valueString = "RW-0815-03"
* item[0].item[1].linkId = "EinsatzNr"
* item[0].item[1].text = "Einsatznummer"
* item[0].item[1].answer.valueString = "2024-0116-R-0457"
* item[1].linkId = "ZeitenEinsatzablauf"
* item[1].text = "Zeiten Einsatzablauf"
* item[1].item[0].linkId = "Einsatzdatum"
* item[1].item[0].text = "Einsatzdatum"
* item[1].item[0].answer.valueDate = "2024-01-16"
* item[1].item[1].linkId = "ZeitAlarm"
* item[1].item[1].text = "Alarmierung"
* item[1].item[1].answer.valueDateTime = "2024-01-16T18:38:00+01:00"
* item[1].item[2].linkId = "ZeitUebergabePatient"
* item[1].item[2].text = "Patientenübergabe"
* item[1].item[2].answer.valueDateTime = "2024-01-16T19:16:00+01:00"
* item[2].linkId = "Patientendaten"
* item[2].text = "Patientendaten"
* item[2].item[0].linkId = "Alter"
* item[2].item[0].text = "Alter"
* item[2].item[0].answer.valueQuantity = 80 'a' "Jahre"
* item[2].item[1].linkId = "ValiditaetAlter"
* item[2].item[1].text = "Alter gesichert oder geschätzt"
* item[2].item[1].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-gesichert-geschaetzt#01 "gesichert"
* item[2].item[2].linkId = "Geschlecht"
* item[2].item[2].text = "Geschlecht"
* item[2].item[2].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-geschlecht-des-patienten#02 "weiblich"
* item[2].item[3].linkId = "PatName"
* item[2].item[3].text = "Nachname"
* item[2].item[3].answer.valueString = "Meier"
* item[2].item[4].linkId = "PatVorname"
* item[2].item[4].text = "Vorname"
* item[2].item[4].answer.valueString = "Erna"
* item[2].item[5].linkId = "PatGebDat"
* item[2].item[5].text = "Geburtsdatum"
* item[2].item[5].answer.valueDate = "1943-09-12"
* item[2].item[6].linkId = "Plz"
* item[2].item[6].text = "Wohnadresse Postleitzahl"
* item[2].item[6].answer.valueString = "01999"
* item[2].item[7].linkId = "VersNr"
* item[2].item[7].text = "Versichertennummer"
* item[2].item[7].answer.valueString = "E123456789"
* item[3].linkId = "ErsteMesswerteUndBefunde"
* item[3].text = "Erste Messwerte und Befunde"
* item[3].item[0].linkId = "Bewusstsein1"
* item[3].item[0].text = "Bewusstseinslage"
* item[3].item[0].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage#03 "reagiert auf Ansprache"
* item[3].item[1].linkId = "GlasgowComaScale1"
* item[3].item[1].text = "GCS"
* item[3].item[1].answer.valueInteger = 12
* item[3].item[2].linkId = "SystolischerBlutdruck1"
* item[3].item[2].text = "Blutdruck systolisch"
* item[3].item[2].answer.valueQuantity = 90 'mm[Hg]' "mmHg"
* item[3].item[18].linkId = "DiastolischerBlutdruck1"
* item[3].item[18].text = "Blutdruck diastolisch"
* item[3].item[18].answer.valueQuantity = 55 'mm[Hg]' "mmHg"
* item[3].item[3].linkId = "Herzfrequenz1"
* item[3].item[3].text = "Herzfrequenz"
* item[3].item[3].answer.valueQuantity = 112 '/min' "/min"
* item[3].item[4].linkId = "Atemfrequenz1"
* item[3].item[4].text = "Atemfrequenz"
* item[3].item[4].answer.valueQuantity = 24 '/min' "/min"
* item[3].item[5].linkId = "Sauerstoffsaettigung1"
* item[3].item[5].text = "Sauerstoffsättigung (SpO₂)"
* item[3].item[5].answer.valueQuantity = 89 '%' "%"
* item[3].item[19].linkId = "SauerstoffsaettigungRaumluft1"
* item[3].item[19].text = "SpO₂ bei Raumluft gemessen"
* item[3].item[19].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein#01 "Ja"
* item[3].item[6].linkId = "Blutzuckerwert1"
* item[3].item[6].text = "Blutzucker"
* item[3].item[6].answer.valueQuantity = 148 'mg/dL' "mg/dl"
* item[3].item[7].linkId = "BlutzuckerEinheit"
* item[3].item[7].text = "Einheit Blutzucker"
* item[3].item[7].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-mg-dl-mmol-l#01 "mg/dl"
* item[3].item[8].linkId = "Temperatur"
* item[3].item[8].text = "Körpertemperatur"
* item[3].item[8].answer.valueQuantity = 38.9 'Cel' "°C"
* item[3].item[11].linkId = "ZeitErsteWerte"
* item[3].item[11].text = "Zeitpunkt Erstbefund"
* item[3].item[11].answer.valueDateTime = "2024-01-16T18:49:00+01:00"
* item[3].item[12].linkId = "GCSAugenOeffnen1"
* item[3].item[12].text = "GCS Augenöffnen"
* item[3].item[12].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen#02 "auf Geräusch"
* item[3].item[13].linkId = "GCSVerbaleReaktion1"
* item[3].item[13].text = "GCS verbale Reaktion"
* item[3].item[13].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-beste-verbale-reaktion#03 "Konversationsfähig verwirrt"
* item[3].item[14].linkId = "GCSMotorischArmRechts1"
* item[3].item[14].text = "GCS Motorik Arm rechts"
* item[3].item[14].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion#04 "lokalisiert"
* item[3].item[15].linkId = "GCSMotorischArmLinks1"
* item[3].item[15].text = "GCS Motorik Arm links"
* item[3].item[15].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion#04 "lokalisiert"
* item[3].item[16].linkId = "GCSMotorischBeinRechts1"
* item[3].item[16].text = "GCS Motorik Bein rechts"
* item[3].item[16].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion#04 "lokalisiert"
* item[3].item[17].linkId = "GCSMotorischBeinLinks1"
* item[3].item[17].text = "GCS Motorik Bein links"
* item[3].item[17].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion#04 "lokalisiert"
* item[3].item[9].linkId = "Pupillenweite1"
* item[3].item[9].text = "Pupillenweite"
* item[3].item[9].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite#02 "beidseits mittelweit"
* item[3].item[10].linkId = "Lichtreaktion1"
* item[3].item[10].text = "Lichtreaktion"
* item[3].item[10].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion#00 "beidseits prompt"
* item[3].item[20].linkId = "qSOFA"
* item[3].item[20].text = "qSOFA-Score"
* item[3].item[20].answer.valueInteger = 3
* item[4].linkId = "Diagnosen"
* item[4].text = "Diagnosen"
* item[4].item[0].linkId = "Diagnose"
* item[4].item[0].text = "Verdachtsdiagnosen"
* item[4].item[0].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen#1808 "Sepsis/sept. Schock"
* item[5].linkId = "MedikamentoeseTherapie"
* item[5].text = "Medikamentöse Therapie"
* item[5].item[0].linkId = "InfusionsgabeEintrag"
* item[5].item[0].text = "Einzelne Infusionsgabe"
* item[5].item[0].item[0].linkId = "Infusionsgabe"
* item[5].item[0].item[0].text = "Infusionen"
* item[5].item[0].item[0].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen#3002iv "Vollelektrolytlösung i.v."
* item[5].item[0].item[1].linkId = "InfusionsgabeMenge"
* item[5].item[0].item[1].text = "Infusionsmenge"
* item[5].item[0].item[1].answer.valueString = "500 ml"
* item[6].linkId = "AbschlussBefundeBT"
* item[6].text = "Abschlussbefunde bei Transport"
* item[6].item[0].linkId = "Bewusstsein2"
* item[6].item[0].text = "Bewusstseinslage"
* item[6].item[0].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage#03 "reagiert auf Ansprache"
* item[6].item[1].linkId = "GlasgowComaScale2"
* item[6].item[1].text = "GCS"
* item[6].item[1].answer.valueInteger = 12
* item[6].item[2].linkId = "SystolischerBlutdruck2"
* item[6].item[2].text = "Blutdruck systolisch"
* item[6].item[2].answer.valueQuantity = 95 'mm[Hg]' "mmHg"
* item[6].item[7].linkId = "DiastolischerBlutdruck2"
* item[6].item[7].text = "Blutdruck diastolisch"
* item[6].item[7].answer.valueQuantity = 58 'mm[Hg]' "mmHg"
* item[6].item[3].linkId = "Herzfrequenz2"
* item[6].item[3].text = "Herzfrequenz"
* item[6].item[3].answer.valueQuantity = 106 '/min' "/min"
* item[6].item[4].linkId = "Atemfrequenz2"
* item[6].item[4].text = "Atemfrequenz"
* item[6].item[4].answer.valueQuantity = 22 '/min' "/min"
* item[6].item[5].linkId = "Sauerstoffsaettigung2"
* item[6].item[5].text = "Sauerstoffsättigung (SpO₂)"
* item[6].item[5].answer.valueQuantity = 93 '%' "%"
* item[6].item[8].linkId = "SauerstoffsaettigungRaumluft2"
* item[6].item[8].text = "SpO₂ bei Raumluft gemessen"
* item[6].item[8].answer.valueCoding = http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein#02 "Nein"
* item[6].item[6].linkId = "ZeitWerte2"
* item[6].item[6].text = "Zeitpunkt Abschlussbefund"
* item[6].item[6].answer.valueDateTime = "2024-01-16T19:16:00+01:00"
