// AKTIN Profil - Fahrzeug des Verunfallten
// http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20278
Profile: AKTIN_PR_fahrzeug_des_verunfallten
Parent:  Observation
Id:      aktin-pr-fahrzeug-des-verunfallten
Title:   "Fahrzeug des Verunfallten (AKTIN)"
Description: "Welches Fahrzeug hat die verunfallte Person gefahren"
* . ^definition = "Welches Fahrzeug hat die verunfallte Person gefahren"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten"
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
    AKTIN 1..1 MS
* code.coding[AKTIN] = $AKTINBEOB#FLN-140 "Fahrzeug des Verunfallten"
* code.coding[AKTIN] ^comment = "Seit Version 2.0.0, vorher ohne festen Code. LOINC und SNOMED CT haben keine beobachtbare Größe für das Fahrzeug der verunfallten Person. Im CDA ist das Fahrzeug ein participant (typeCode DEV) am Unfallereignis, der Code des Fahrzeugs steht dort in participantRole/code."
* code.text = "Fahrzeug des Verunfallten"

* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from http://aktin.org/fhir/ValueSet/aktin-vs-fahrzeug-des-verunfallten (required)

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* effective[x] 1..1 MS
* effective[x] only dateTime

