// AKTIN Profil - Isolation
// http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10004
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.7
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.8
Profile: AKTIN_PR_isolation
Parent:  ISiKProzedur
Id:      aktin-pr-isolation
Title:   "Isolation (AKTIN)"
Description: "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden."
* . ^definition = "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden."
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"
* insert Meta
* insert Version
* insert Publisher
* insert ProfileOnKnownProfile ( Procedure, ISiKProzedur )

* identifier MS

* status 1..1 MS

* code 1..1 MS
* code.coding MS
* code.coding = $SCT#40174006 "Isolation procedure (procedure)"

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* reasonCode 0..1 MS
  * ^short = "Grund der Isolation; verpflichtend, außer bei status not-done oder unknown"
* obeys aktin-iso-1
* reasonCode.coding from aktin-vs-isolation-reason (required)
* performed[x] 1..1 MS
  * ^short = "Zeitpunkt oder Zeitraum der Isolation (in ISiKProzedur verpflichtend)"
