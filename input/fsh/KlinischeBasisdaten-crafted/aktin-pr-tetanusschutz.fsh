// AKTIN Profil - Tetanusschutz
// http://aktin.org/fhir/StructureDefinition/aktin-pr-tetanusschutz
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.6
Profile: AKTIN_PR_tetanusschutz
Parent:  Observation
Id:      aktin-pr-tetanusschutz
Title:   "Tetanusschutz (AKTIN)"
Description: "Besteht ein Tetanusschutz? (Datenelement 6)"
* . ^definition = "Besteht ein Tetanusschutz? (Datenelement 6)"
* insert Meta
* insert Version
* insert Publisher

* status MS
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains LOINC 1..1 MS
* code.coding[LOINC] = $LOINC#11458-7 "Clostridium tetani immunization status"
* code.text = "Tetanusschutz"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* encounter only Reference(AKTIN_PR_aufenthalt)
* effective[x] MS
* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from aktin-vs-tetanusschutz (extensible)
* dataAbsentReason MS
  * ^short = "Information nicht erhebbar"
