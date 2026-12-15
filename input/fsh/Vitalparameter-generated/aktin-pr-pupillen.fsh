// AKTIN Profile - Pupillenweite und Pupillenreaktion
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10032
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.18
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20018
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10033
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.19
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20019
//
// Je Auge eine Observation; die Seite steht in bodySite.
// Vorbild sind die Pupillenprofile der MII (Modul Intensivmedizin), wie sie das Paket de.gematik.isik 6.0.0 führt:
// Codes der Beobachtung, Werte (SNOMED CT für die Weite, LOINC-Antwortcodes für die Lichtreaktion) und Seitenangabe
// sind übernommen. Die MII-Profile sind nicht Elternprofil: Sie schließen im Wert jedes weitere Coding aus und lassen
// in category nur die Art der Beobachtung zu. Dieser Leitfaden führt im Wert zusätzlich den Code des Datensatzes
// und in category den Befundzeitpunkt der präklinischen Notfalldokumentation.

Profile: AKTIN_PR_pupillenweite
Parent:  Observation
Id:      aktin-pr-pupillenweite
Title:   "Pupillenweite (AKTIN)"
Description: "Pupillenweite rechts oder links (Datenelemente 18 und 20018)"
* . ^definition = "Pupillenweite rechts (Datenelement 18) oder links (Datenelement 20018)"
* . ^comment = "Eigenständiges Profil nach dem Vorbild des MII-Profils zur Pupillengröße. Abweichung: Der Wert DARF neben dem SNOMED-CT-Code den Code des Datensatzes als weiteres Coding führen, und category DARF den Befundzeitpunkt der präklinischen Notfalldokumentation tragen. Eine Instanz ohne diese beiden Zusätze erfüllt auch das Profil der MII. Präklinik: PupillenweiteRechts1 (5107), PupillenweiteLinks1 (5108), ersatzweise Pupillenweite1 (5092)."
* insert ProfileNachVorbild ( Observation, mii-pr-icu-untersuchung-pupillengroesse )
* insert Meta
* insert Version
* insert Publisher
* status MS
* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category contains art 0..1 MS and befundzeitpunkt 0..1 MS
* category[art] ^short = "Art der Beobachtung: Exam"
* category[art].coding 1..1 MS
* category[art].coding.system 1..1
* category[art].coding.system = "http://terminology.hl7.org/CodeSystem/observation-category"
* category[art].coding.code 1..1
* category[art].coding.code = #exam
* category[befundzeitpunkt] from aktin-vs-prae-befundzeitpunkt (required)
* category[befundzeitpunkt] ^short = "Befundzeitpunkt der präklinischen Notfalldokumentation: Erstbefund oder Abschlussbefund bei Übergabe"
* category[befundzeitpunkt] ^comment = "Nur in der präklinischen Notfalldokumentation belegt. In der Notaufnahme entfällt die Angabe."
* category[befundzeitpunkt].coding 1..1 MS
* category[befundzeitpunkt].coding.system 1..1
* category[befundzeitpunkt].coding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
* category[befundzeitpunkt].coding.code 1..1
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 1..1 MS
* code.coding[SNOMED-CT] = $SCT#363953003 "Size of pupil (observable entity)"
* code.text = "Pupillenweite"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* effective[x] MS
* bodySite 1..1 MS
* bodySite from $mii-vs-pupillen-bodysite (required)
  * ^short = "rechts: 52378001, links: 16089004"
* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from aktin-vs-pupillenweite (required)
* dataAbsentReason MS
  * ^short = "nicht ausgefüllt"

Profile: AKTIN_PR_pupillenreaktion
Parent:  Observation
Id:      aktin-pr-pupillenreaktion
Title:   "Pupillenreaktion (AKTIN)"
Description: "Direkte Lichtreaktion der Pupille rechts oder links (Datenelemente 19 und 20019)"
* . ^definition = "Pupillenreaktion rechts (Datenelement 19) oder links (Datenelement 20019)"
* . ^comment = "Eigenständiges Profil nach dem Vorbild des MII-Profils zur direkten Lichtreaktion der Pupille. Der Wert trägt seit dem 15.12.2026 die LOINC-Antwortcodes der MII. SNOMED CT führt für die Lichtreaktion keine Abstufung prompt und träge, die zuvor genutzten Codes bezeichneten die Naheinstellungsreaktion. Abweichung vom Vorbild: Der Wert DARF neben dem LOINC-Code den Code des Datensatzes als weiteres Coding führen, und category DARF den Befundzeitpunkt der präklinischen Notfalldokumentation tragen. Eine Instanz ohne diese beiden Zusätze erfüllt auch das Profil der MII. Präklinik: LichtreaktionRechts1 (5109), LichtreaktionLinks1 (5110), ersatzweise Lichtreaktion1 (5093)."
* insert ProfileNachVorbild ( Observation, mii-pr-icu-untersuchung-pupillenlichtreaktion-direkt )
* insert Meta
* insert Version
* insert Publisher
* status MS
* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category contains art 0..1 MS and befundzeitpunkt 0..1 MS
* category[art] ^short = "Art der Beobachtung: Exam"
* category[art].coding 1..1 MS
* category[art].coding.system 1..1
* category[art].coding.system = "http://terminology.hl7.org/CodeSystem/observation-category"
* category[art].coding.code 1..1
* category[art].coding.code = #exam
* category[befundzeitpunkt] from aktin-vs-prae-befundzeitpunkt (required)
* category[befundzeitpunkt] ^short = "Befundzeitpunkt der präklinischen Notfalldokumentation: Erstbefund oder Abschlussbefund bei Übergabe"
* category[befundzeitpunkt] ^comment = "Nur in der präklinischen Notfalldokumentation belegt. In der Notaufnahme entfällt die Angabe."
* category[befundzeitpunkt].coding 1..1 MS
* category[befundzeitpunkt].coding.system 1..1
* category[befundzeitpunkt].coding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
* category[befundzeitpunkt].coding.code 1..1
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 1..1 MS
* code.coding[SNOMED-CT] = $SCT#45832002 "Pupil afferent light reaction"
* code.text = "Pupillenreaktion"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* effective[x] MS
* bodySite 1..1 MS
* bodySite from $mii-vs-pupillen-bodysite (required)
  * ^short = "rechts: 52378001, links: 16089004"
* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from aktin-vs-pupillenreaktion (required)
* dataAbsentReason MS
  * ^short = "nicht ausgefüllt"
