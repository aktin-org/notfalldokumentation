// AKTIN Profil - Unfallursache 
// http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20156
Profile: AKTIN_PR_unfallursache
Parent:  Observation
Id:      aktin-pr-unfallursache
Title:   "Unfallursache (AKTIN)"
Description: "Ursache des Unfalles"
* . ^definition = "Ursache des Unfalles"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache"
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
* code.coding[LOINC] = $LOINC#11375-3 "Injury intent"
* code.coding[LOINC] ^comment = "Seit Version 2.0.0. Bis 1.0.0 trug das Profil SNOMED CT 213769004 (inzwischen inaktiv, ein Navigationskonzept) und LOINC 69543-7 „Cause of injury NEMSIS“. Die Werte beschreiben die Absicht (Unfall, Verdacht auf Selbstverletzung, Verdacht auf Gewalteinwirkung), dazu passt 11375-3 aus den DEEDS-Datenelementen. Das CDA-Template Unfallursache/-kinetik (1.2.276.0.76.3.1.195.10.29) zieht mit."
* code.text =  "Unfallursache"

* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from http://aktin.org/fhir/ValueSet/aktin-vs-accident-reason-snomed (required)

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* effective[x] 1..1 MS
* effective[x] only dateTime

