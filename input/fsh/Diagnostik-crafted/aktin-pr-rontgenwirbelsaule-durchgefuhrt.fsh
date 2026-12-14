// AKTIN Profil - Röntgen-Wirbelsäule durchgeführt
// http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21968
Profile: AKTIN_PR_rontgenwirbelsaule_durchgefuhrt
Parent:  Procedure
Id:      aktin-pr-rontgenwirbelsaule-durchgefuhrt
Title:   "Röntgen-Wirbelsäule durchgeführt (AKTIN)"
Description: "Wurde ein Röntgen der Wirbelsäule durchgeführt?"
* . ^definition = "Wurde ein Röntgen der Wirbelsäule durchgeführt?"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt"
* insert ProfileNachVorbild ( Procedure, ISiKProzedur )
* . ^comment = "Eigenständiges Profil nach dem Vorbild von ISiKProzedur (ISiK 6.0.0). Abweichung: performed[x] ist 0..1 statt 1..1 und nur bei status = completed Pflicht. Begründung: Der Datensatz kennt die Antworten „nein“ und „unbekannt“, für die es keinen Durchführungszeitpunkt gibt."
* insert Meta
* insert Version
* insert Publisher

* identifier MS

* status 1..1 MS
* status from aktin-vs-prozedur-status (required)
  * ^short = "completed = ja | not-done = nein | unknown = unbekannt"
* obeys aktin-proc-1

* category 1..1 MS
* category.coding = $SCT#363679005	"Imaging (procedure)"

* code 1..1 MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 0..1 MS
* code.coding[SNOMED-CT] ^patternCoding.system = "http://snomed.info/sct"
* code.coding[SNOMED-CT] = $SCT#79760008 "Radiography of spine (procedure)"

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* performed[x] 0..1 MS
* performed[x] only dateTime
  * ^short = "Zeitpunkt, wann Maßnahme durchgeführt wurde; entfällt bei not-done und unknown"
