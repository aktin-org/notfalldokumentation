// AKTIN Profil - Direkter Arztkontakt
// http://aktin.org/fhir/StructureDefinition/aktin-pr-direkter-arztkontakt
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21559
Profile: AKTIN_PR_direkter_arztkontakt
Parent:  Observation
Id:      aktin-pr-direkter-arztkontakt
Title:   "Direkter Arztkontakt (AKTIN)"
Description: "Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?"
* . ^definition = "Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?"
* . ^comment = "Die Observation trägt einen Wahrheitswert, wie ihn der Datensatz vorsieht (Datenelement 21559): true = es wurde keine Ersteinschätzung durchgeführt, weil ein direkter Arztkontakt erfolgt ist. Der Code FLN-13 ist als Frage formuliert, die Antwort ist ja oder nein. SNOMED CT 305660003 (Seen by physician) ist im Datensatz die Bedeutung des Elements und steht deshalb als zweites Coding am Code. Abweichung vom CDA-Leitfaden: Dort trägt die Observation 305660003 als festen Wert und kann kein Nein ausdrücken. Bei direktem Arztkontakt entfällt der Eintrag „Ergebnis der Ersteinschätzung“. Die Parameter der Ersteinschätzung sind dafür im Datensatz von 1..1 auf 0..1 korrigiert."
* insert Meta
* insert Version
* insert Publisher
* status MS
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains AKTIN 1..1 MS and SNOMED-CT 0..1 MS
* code.coding[SNOMED-CT] = $SCT#305660003 "Seen by physician"
* code.coding[AKTIN] = $AKTINBEOB#FLN-13 "Direkter Arztkontakt"
* code.text = "Direkter Arztkontakt"
* value[x] 1..1 MS
* value[x] only boolean
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* encounter only Reference(AKTIN_PR_aufenthalt)
* effective[x] MS
* effective[x] only dateTime
