// AKTIN Profil - Unfallart TraumaRegister
// http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21748
Profile: AKTIN_PR_unfallart_trauma_register
Parent:  Observation
Id:      aktin-pr-unfallart-trauma-register
Title:   "Unfallart TraumaRegister (AKTIN)"
Description: "Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation."
* . ^definition = "Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation."
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register"
* insert Meta
* insert Version
* insert Publisher


* identifier MS

* category MS

* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains
    LOINC 1..1 MS
* code.coding[LOINC] = $LOINC#11373-8 "Injury cause"
* code.coding[LOINC] ^comment = "Derselbe Code wie im CDA-Template Unfallart Traumaregister (1.2.276.0.76.3.1.195.10.30). Seit Version 2.0.0, vorher ohne festen Code."
* code.text = "Unfallart TraumaRegister"

* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from http://aktin.org/fhir/ValueSet/aktin-vs-unfallart-traumaregister (required)

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* effective[x] 1..1 MS
* effective[x] only dateTime

