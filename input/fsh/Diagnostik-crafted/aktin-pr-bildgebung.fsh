// AKTIN Profile - Bildgebende Diagnostik
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20720
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20727
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20726
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20728
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20729

Profile: AKTIN_PR_mrt
Parent:  Procedure
Id:      aktin-pr-mrt
Title:   "Magnetresonanztomographie (AKTIN)"
Description: "Durchgeführte Magnetresonanztomographie mit Untersuchungsregion (Datenelemente 20727 und 20726)"
* . ^definition = "Durchgeführte Magnetresonanztomographie mit Untersuchungsregion"
* insert ProfileNachVorbild ( Procedure, ISiKProzedur )
* . ^comment = "Eigenständiges Profil nach dem Vorbild von ISiKProzedur (ISiK 6.0.0). Abweichung: performed[x] ist 0..1 statt 1..1 und nur bei status = completed Pflicht. Begründung: Der Datensatz kennt die Antworten „nein“ und „unbekannt“, für die es keinen Durchführungszeitpunkt gibt."
* insert Meta
* insert Version
* insert Publisher
* status 1..1 MS
* category MS
* category = $SCT#363679005 "Imaging (procedure)"
* code 1..1 MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 0..1 MS
* code.coding[SNOMED-CT] ^patternCoding.system = "http://snomed.info/sct"
* code.coding[SNOMED-CT] 1..1 MS
* code.coding[SNOMED-CT] = $SCT#113091000 "Magnetic resonance imaging (procedure)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* performed[x] MS
* bodySite 0..1 MS
* bodySite from aktin-vs-untersuchungsregion-mrt (extensible)
  * ^short = "Untersuchungsregion (Datenelement 20726)"

Profile: AKTIN_PR_roentgen
Parent:  Procedure
Id:      aktin-pr-roentgen
Title:   "Röntgen (AKTIN)"
Description: "Durchgeführte Röntgenuntersuchung mit Untersuchungsregion (Datenelemente 20728 und 20729)"
* . ^definition = "Durchgeführte Röntgenuntersuchung mit Untersuchungsregion"
* insert ProfileNachVorbild ( Procedure, ISiKProzedur )
* . ^comment = "Eigenständiges Profil nach dem Vorbild von ISiKProzedur (ISiK 6.0.0). Abweichung: performed[x] ist 0..1 statt 1..1 und nur bei status = completed Pflicht. Begründung: Der Datensatz kennt die Antworten „nein“ und „unbekannt“, für die es keinen Durchführungszeitpunkt gibt."
* insert Meta
* insert Version
* insert Publisher
* status 1..1 MS
* category MS
* category = $SCT#363679005 "Imaging (procedure)"
* code 1..1 MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 0..1 MS
* code.coding[SNOMED-CT] ^patternCoding.system = "http://snomed.info/sct"
* code.coding[SNOMED-CT] 1..1 MS
* code.coding[SNOMED-CT] = $SCT#363680008 "Radiographic imaging procedure (procedure)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* performed[x] MS
* bodySite 0..1 MS
* bodySite from aktin-vs-untersuchungsregion-roentgen (extensible)
  * ^short = "Untersuchungsregion (Datenelement 20729)"
