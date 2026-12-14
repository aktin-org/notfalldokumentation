// AKTIN Profil - CT- bzw. MR- bzw. DS-Angiographie
// http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.22056
Profile: AKTIN_PR_ct_bzw_mr_bzw_dsangiographie
Parent:  Procedure
Id:      aktin-pr-ct-bzw-mr-bzw-dsangiographie
Title:   "CT- bzw. MR- bzw. DS-Angiographie (AKTIN)"
Description: "Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?"
* . ^definition = "Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie"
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
* code.coding MS

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* performed[x] 0..1 MS
* performed[x] only dateTime
  * ^short = "Zeitpunkt, wann Maßnahme durchgeführt wurde; entfällt bei not-done und unknown"
