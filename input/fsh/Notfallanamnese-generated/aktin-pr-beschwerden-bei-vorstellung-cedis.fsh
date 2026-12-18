// AKTIN Profil - Beschwerden bei Vorstellung (CEDIS)
// http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.805
Profile: AKTIN_PR_beschwerden_bei_vorstellung_cedis
Parent:  Condition
Id:      aktin-pr-beschwerden-bei-vorstellung-cedis
Title:   "Beschwerden bei Vorstellung CEDIS (AKTIN)"
Description: "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1"
* . ^definition = "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"
* insert Meta
* insert Version
* insert Publisher

* identifier MS

* clinicalStatus MS
* clinicalStatus = #active

* category MS
* category.coding = $SCT#1269489004 "Chief complaint (observable entity)"

* code 1..1 MS
* code obeys aktin-cedis-1
* code.coding from aktin-vs-cedis30 (required)
* code.extension contains $data-absent-reason named dataAbsentReason 0..1 MS
* code.extension[dataAbsentReason] ^short = "Beschwerde bei Vorstellung nicht bekannt"
* code.extension[dataAbsentReason] ^comment = "CEDIS hat keinen Code für „unbekannt“. Ist die Beschwerde nicht bekannt, trägt code kein coding, sondern diese Extension, in der Regel mit dem Wert unknown. Seit Version 2.0.0 (NOTD-13). Bis dahin stand „Unbekannt“ als NullFlavor UNK im ValueSet."

* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)

* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_aufenthalt)
  * ^short = "Aufenthalt in der Notaufnahme"
  
* onset[x] 1..1 MS
* onset[x] only dateTime
* onset[x] obeys aktin-onset-1
* onset[x] ^short = "Ereigniseintritt beziehungsweise Symptombeginn (20101)"
* onset[x] ^definition = "Genauer Zeitpunkt des Ereigniseintritts bzw. Symptombeginns bei Schlaganfall, Herzinfarkt, Unfall, Reanimation, etc. (minimal Angabe des Datums und der Uhrzeit) – oder – auf der Basis der Angabe einer Symptomdauer ausgerechnetes Datum (minimal Angabe des Datums)"
* onset[x] ^comment = "Das Element ist Pflicht, das Datensatzelement 20101 ist optional. Ist der Ereigniseintritt unbekannt, trägt onsetDateTime keinen Wert, sondern die Extension data-absent-reason, in der Regel mit dem Wert unknown. Das entspricht effectiveTime/low mit nullFlavor=\"UNK\" im Problem Concern Act (1.2.276.0.76.10.4039) des CDA-Leitfadens der Transitionsversion. Seit Version 2.0.0 (NOTD-65)."
* onsetDateTime.extension contains $data-absent-reason named dataAbsentReason 0..1 MS
* onsetDateTime.extension[dataAbsentReason] ^short = "Ereigniseintritt nicht bekannt"

Invariant: aktin-cedis-1
Description: "Die Beschwerde bei Vorstellung trägt entweder einen CEDIS-Code oder die Angabe, warum sie fehlt (data-absent-reason), nicht beides."
Severity: #error
Expression: "coding.exists() xor extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()"

Invariant: aktin-onset-1
Description: "Der Ereigniseintritt trägt entweder einen Zeitpunkt oder die Angabe, warum er fehlt (data-absent-reason), nicht beides."
Severity: #error
Expression: "hasValue() xor extension('http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()"
