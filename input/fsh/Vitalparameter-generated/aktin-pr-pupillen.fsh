// AKTIN Profile - Pupillenweite und Pupillenreaktion
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10032
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.18
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20018
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10033
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.19
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20019
//
// Je Auge eine Observation; die Seite steht in bodySite (Value Set der MII-ICU-Pupillenprofile aus ISiK 6.0.0).
// Die MII-Profile selbst sind nicht Elternprofil, weil sie den Wert verbindlich an andere SNOMED-CT-Codes binden
// (Pupillengröße "weit" = 188557000 statt 37125009 im Datensatz; Lichtreaktion nach LOINC).

Profile: AKTIN_PR_pupillenweite
Parent:  Observation
Id:      aktin-pr-pupillenweite
Title:   "Pupillenweite (AKTIN)"
Description: "Pupillenweite rechts oder links (Datenelemente 18 und 20018)"
* . ^definition = "Pupillenweite rechts (Datenelement 18) oder links (Datenelement 20018)"
* insert Meta
* insert Version
* insert Publisher
* status MS
* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category contains art 0..1 MS
* category[art] = http://terminology.hl7.org/CodeSystem/observation-category#exam "Exam"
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
Description: "Pupillenreaktion rechts oder links (Datenelemente 19 und 20019)"
* . ^definition = "Pupillenreaktion rechts (Datenelement 19) oder links (Datenelement 20019)"
* . ^comment = "Die SNOMED-CT-Codes der Konzeptliste in ART-DECOR bezeichnen die Naheinstellungsreaktion (near reaction). Gemeint ist im Notfallkontext in der Regel die Lichtreaktion. Die Zuordnung ist in ART-DECOR zu prüfen."
* insert Meta
* insert Version
* insert Publisher
* status MS
* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category contains art 0..1 MS
* category[art] = http://terminology.hl7.org/CodeSystem/observation-category#exam "Exam"
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 1..1 MS
* code.coding[SNOMED-CT] = $SCT#271733001 "Pupil reaction (observable entity)"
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
