// AKTIN Profil - Isolation
// http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10004
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.7
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.8
Profile: AKTIN_PR_isolation
Parent:  Procedure
Id:      aktin-pr-isolation
Title:   "Isolation (AKTIN)"
Description: "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden."
* . ^definition = "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden."
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"
* insert Meta
* insert Version
* insert Publisher
* insert ProfileNachVorbild ( Procedure, ISiKProzedur )
* . ^comment = "Eigenständiges Profil nach dem Vorbild von ISiKProzedur (ISiK 6.0.0). Abweichung: performed[x] ist 0..1 statt 1..1 und nur bei status = completed Pflicht. Begründung: Der Datensatz kennt die Antworten „nein“ und „unbekannt“, für die es keinen Durchführungszeitpunkt gibt."

* identifier MS

* status 1..1 MS

* code 1..1 MS
* code.coding MS
* code.coding = $SCT#40174006 "Isolation procedure (procedure)"

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* reasonCode 0..1 MS
  * ^short = "Grund der Isolation; verpflichtend, außer bei status not-done oder unknown"
  * ^comment = "Bei status = not-done entfällt der Grund. Die Begründung „Keine Isolation“ des Datensatzes ist durch not-done ausgedrückt und wird nicht kodiert (NOTD-64)."
* obeys aktin-iso-1 and aktin-iso-2 and aktin-proc-1
* reasonCode.coding from aktin-vs-isolation-reason (required)
* performed[x] 0..1 MS
  * ^short = "Zeitpunkt oder Zeitraum der Isolation, entfällt bei not-done und unknown"
