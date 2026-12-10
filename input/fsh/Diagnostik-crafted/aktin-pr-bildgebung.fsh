// AKTIN Profile - Bildgebende Diagnostik
// FHIR Core Type: Procedure
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20720
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20727
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20726
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20728
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20729

Profile: AKTIN_PR_mrt
Parent:  ISiKProzedur
Id:      aktin-pr-mrt
Title:   "Magnetresonanztomographie (AKTIN)"
Description: "Durchgeführte Magnetresonanztomographie mit Untersuchungsregion (Datenelemente 20727 und 20726)"
* . ^definition = "Durchgeführte Magnetresonanztomographie mit Untersuchungsregion"
* insert ProfileOnKnownProfile ( Procedure, ISiKProzedur )
* insert Meta
* insert Version
* insert Publisher
* status 1..1 MS
* category MS
* category = $SCT#363679005 "Imaging (procedure)"
* code 1..1 MS
* code.coding MS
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
Parent:  ISiKProzedur
Id:      aktin-pr-roentgen
Title:   "Röntgen (AKTIN)"
Description: "Durchgeführte Röntgenuntersuchung mit Untersuchungsregion (Datenelemente 20728 und 20729)"
* . ^definition = "Durchgeführte Röntgenuntersuchung mit Untersuchungsregion"
* insert ProfileOnKnownProfile ( Procedure, ISiKProzedur )
* insert Meta
* insert Version
* insert Publisher
* status 1..1 MS
* category MS
* category = $SCT#363679005 "Imaging (procedure)"
* code 1..1 MS
* code.coding MS
* code.coding[SNOMED-CT] 1..1 MS
* code.coding[SNOMED-CT] = $SCT#363680008 "Radiographic imaging procedure (procedure)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* performed[x] MS
* bodySite 0..1 MS
* bodySite from aktin-vs-untersuchungsregion-roentgen (extensible)
  * ^short = "Untersuchungsregion (Datenelement 20729)"
