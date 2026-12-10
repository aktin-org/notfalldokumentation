// AKTIN Profil - modified Rankin Skala
// http://aktin.org/fhir/StructureDefinition/aktin-pr-modified-rankin-scale
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.114
Profile: AKTIN_PR_modified_rankin_scale
Parent:  Observation
Id:      aktin-pr-modified-rankin-scale
Title:   "Modified Rankin Skala (AKTIN)"
Description: "Score der modifizierten Rankin-Skala (Datenelement 114)"
* . ^definition = "Score der modifizierten Rankin-Skala (Datenelement 114)"
* insert Meta
* insert Version
* insert Publisher
* status MS
* category MS
* category = http://terminology.hl7.org/CodeSystem/observation-category#survey "Survey"
* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains
    LOINC 1..1 MS and
    SNOMED-CT 0..1 MS
* code.coding[LOINC] = $LOINC#75859-9 "Modified Rankin Scale"
* code.coding[SNOMED-CT] = $SCT#273729003 "Rankin scale (assessment scale)"
* code.text = "modified Rankin Skala Score"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* effective[x] MS
* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from aktin-vs-modified-rankin-scale (extensible)
