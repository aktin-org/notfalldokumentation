// AKTIN Profil - Schmerzmessung (Numerische Rating-Skala)
// http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20815
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21
Profile: AKTIN_PR_vitalsigns_schmerz
Parent:  Observation
Id:      aktin-pr-vitalsigns-schmerz
Title:   "Schmerzmessung"
Description: "Schmerzmessung mit der Numerischen Rating-Skala (Datenelemente 20815 und 21)"
* . ^definition = "Schmerzmessung mit der Numerischen Rating-Skala (NRS) von 0 bis 10"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz"
* insert Meta
* insert Version
* insert Publisher

* identifier MS

* category
  * ^slicing.discriminator.type = #pattern
  * ^slicing.discriminator.path = "$this"
  * ^slicing.rules = #open
* category contains thisCat 1..1
* category[thisCat] = http://terminology.hl7.org/CodeSystem/observation-category#vital-signs "Vital Signs"
* category[thisCat].text = "Vital Signs"

* code MS
* code.coding MS
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains
    SNOMED-CT 1..1 MS and
    LOINC 1..1 MS
* code.coding[SNOMED-CT] = $SCT#225908003 "Pain score (observable entity)"
* code.coding[LOINC] = $LOINC#72514-3 "Pain severity - 0-10 verbal numeric rating [Score] - Reported"
* code.text =  "Schmerz"

* value[x] MS
* value[x] only Quantity
* valueQuantity = http://unitsofmeasure.org#{score}
* valueQuantity.value ^minValueDecimal = 0
* valueQuantity.value ^maxValueDecimal = 10

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* effective[x] 1..1 MS
* effective[x] only dateTime
* effective[x] ^comment = "Im Notfalleinsatzprotokoll ist der Zeitpunkt des Befunds optional (Datenelemente 5095 und 5222). Fehlt er, trägt effective[x] den Zeitpunkt der Dokumentation (QuestionnaireResponse.authored). Der Wert ist dann eine obere Schranke für den Messzeitpunkt und kein gemessener Zeitpunkt."

// Befundzeitpunkt der präklinischen Notfalldokumentation (Erstbefund, Abschlussbefund)
* insert BefundzeitpunktSlice
