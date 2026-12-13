// AKTIN Profil - Wildcard: Diagnostik
// http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-diagnostik
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.29601 mit 29603, 29604, 29605, 29606, 29608, 29609
Profile: AKTIN_PR_wildcard_diagnostik
Parent:  Observation
Id:      aktin-pr-wildcard-diagnostik
Title:   "Wildcard: Diagnostik (AKTIN)"
Description: "Wildcard für diagnostische Befunde und Beobachtungen, für die es kein eigenes Profil gibt. Code, Wert und Definition folgen dem Verzeichnis der Wildcard-Diagnostik."
* . ^definition = "Wildcard für diagnostische Befunde und Beobachtungen"
* insert Meta
* insert Version
* insert Publisher
* status MS
* code 1..1 MS
* code ^short = "Code der Wildcard-Diagnostik laut Verzeichnis (Datenelement 29604)"
* value[x] 1..1 MS
* value[x] only string
* valueString ^short = "Ergebnis der diagnostischen Verrichtung oder der Beobachtung laut Verzeichnis (Datenelement 29605)"
* effective[x] MS
* effective[x] only dateTime or Period
* effective[x] ^short = "Klinisch relevanter Zeitpunkt (Datenelement 29603) oder Zeitraum (Datenelement 29609)"
* extension contains http://hl7.org/fhir/StructureDefinition/workflow-instantiatesUri named definition 1..1 MS
* extension[definition] ^short = "Link zur Definition im Verzeichnis der Wildcard-Diagnostik (Datenelement 29606)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* encounter only Reference(AKTIN_PR_aufenthalt)
