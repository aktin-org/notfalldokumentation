// AKTIN Profil - Glasgow Coma Scale (GCS)
// http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10007
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.13
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.14
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.16
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.17
Profile: AKTIN_PR_vitalsigns_glasgow_coma_scale
Parent:  Observation
Id:      aktin-pr-vitalsigns-glasgow-coma-scale
Title:   "Glasgow Coma Scale (GCS)"
Description: "Glasgow Coma Scale (GCS) mit Summe und Einzelwerten, für Notaufnahme und Präklinik"
* . ^definition = "Glasgow Coma Scale (GCS): Summe (Datenelement 17) und Einzelwerte Augenöffnen (13), verbale Antwort (14), motorische Antwort (16)"
* . ^comment = "Eigenständiges Profil nach dem Vorbild von ISiKGCS (ISiK 6.0.0) und ScoreDE_GCS (Deutsche Basisprofile 1.6.0). Abweichung: value[x] ist 0..1 statt 1..1. Begründung: Das Notfalleinsatzprotokoll kennt für die GCS die Angaben „nicht untersucht“ und „nicht beurteilbar“. Sie werden ohne Wert und mit dataAbsentReason übermittelt (Invariante aktin-gcs-1). Eine Instanz mit Wert erfüllt auch die Vorgaben von ISiKGCS."
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"
* insert Meta
* insert Version
* insert Publisher
* insert ProfileNachVorbild ( Observation, ISiKGCS )
* obeys aktin-gcs-1
* status MS
* category 1..* MS
* category ^slicing.discriminator.type = #pattern
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category contains survey 1..1 MS
* category[survey] = $observation-category#survey
* code MS
* code.coding 1..* MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains loinc 1..1 MS and snomed 0..* MS and IEEE11073 0..1
* code.coding[loinc] = $LOINC#9269-2
* code.coding[snomed] = $SCT#248241002 "Glasgow coma score (observable entity)"
* code.coding[IEEE11073] = urn:iso:std:iso:11073:10101#153728
* code.text = "Glasgow Coma Scale (GCS)"
* subject 1..1 MS
* encounter MS
* effective[x] 1..1 MS
* effective[x] only dateTime
* effective[x] ^comment = "Im Notfalleinsatzprotokoll ist der Zeitpunkt des Befunds optional (Datenelemente 5095 und 5222). Fehlt er, trägt effective[x] den Zeitpunkt der Dokumentation (QuestionnaireResponse.authored). Der Wert ist dann eine obere Schranke für den Zeitpunkt der Erhebung und kein erhobener Zeitpunkt."
* value[x] MS
* value[x] only Quantity
* value[x] ^short = "GCS Summe (Datenelement 17). Entfällt bei „nicht untersucht“ und „nicht beurteilbar“."
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #1
* dataAbsentReason MS
* dataAbsentReason ^short = "Grund für den fehlenden Wert: not-performed bei „nicht untersucht“, unknown bei „nicht beurteilbar“"
* component MS
* component ^slicing.discriminator.type = #pattern
* component ^slicing.discriminator.path = "code"
* component ^slicing.rules = #open
* component contains Eye 0..1 MS and Verbal 0..1 MS and Motor 0..1 MS
* component[Eye] ^short = "GCS Augenöffnen (Datenelement 13)"
* component[Eye].code = $LOINC#9267-6
* component[Eye].value[x] MS
* component[Eye].value[x] only CodeableConcept
* component[Eye].value[x] from http://fhir.de/ValueSet/glasgow-coma-score-eye (required)
* component[Verbal] ^short = "GCS verbale Antwort (Datenelement 14)"
* component[Verbal].code = $LOINC#9270-0
* component[Verbal].value[x] MS
* component[Verbal].value[x] only CodeableConcept
* component[Verbal].value[x] from http://fhir.de/ValueSet/glasgow-coma-score-verbal (required)
* component[Motor] ^short = "GCS motorische Antwort (Datenelement 16)"
* component[Motor].code = $LOINC#9268-4
* component[Motor].value[x] MS
* component[Motor].value[x] only CodeableConcept
* component[Motor].value[x] from http://fhir.de/ValueSet/glasgow-coma-score-motor (required)

// Befundzeitpunkt der präklinischen Notfalldokumentation (Erstbefund, Abschlussbefund)
* insert BefundzeitpunktSlice

Invariant: aktin-gcs-1
Description: "Die GCS MUSS entweder einen Wert oder einen Grund für den fehlenden Wert tragen."
Severity: #error
Expression: "value.exists() or dataAbsentReason.exists()"
