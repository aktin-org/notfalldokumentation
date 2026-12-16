// AKTIN Profil - Ergebnis der Ersteinschätzung
// http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21746
Profile: AKTIN_PR_ergebnis_der_ersteinschatzung
Parent:  Observation
Id:      aktin-pr-ergebnis-der-ersteinschatzung
Title:   "Ergebnis der Ersteinschätzung (AKTIN)"
Description: "Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System"
* insert Meta
* insert Version
* insert Publisher

* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"

* identifier MS

* category MS

* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains
    SNOMED 1..1 MS and
    LOINC 1..1 MS
* code.coding[SNOMED] = $SCT#273887006 "Triage index (assessment scale)"
* code.coding[LOINC] = $LOINC#75616-3 "Generic five level triage system"
* code.text =  "Ergebnis der Ersteinschätzung"

* valueCodeableConcept MS
* valueCodeableConcept from aktin-vs-generic-5level-triage-system (required)

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_aufenthalt)
  * ^short = "Aufenthalt in der Notaufnahme"

* effective[x] 1..1 MS
* effective[x] only dateTime
  * ^short =  "Zeitpunkt der Ersteinschätzung"

* method 1..1 MS
* method from aktin-vs-used-triage-system (required)
* method.coding.version 0..1 MS
  * ^short = "Version Ersteinschätzungssystem"

* hasMember 0..1 MS
* hasMember only Reference(AKTIN_PR_manchester_triage_system or AKTIN_PR_esitriage)
  * ^short = "Detailangaben des verwendeten Ersteinschätzungssystems (MTS oder ESI)"
  * ^comment = "Das Ergebnis der Ersteinschätzung ist systemübergreifend kodiert. Die Detailangaben des verwendeten Systems (Präsentationsdiagramm und Indikatoren beim MTS, Triagefaktoren beim ESI) stehen in einer eigenen Observation nach dem Profil des Systems. hasMember verweist auf sie. Seit Version 2.0.0 (NOTD-9)."
