// AKTIN Profil - Wildcard: Therapie
// http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.29610 mit 29611, 29612, 29613, 29614, 29615
// Bewusst nicht von ISiKProzedur abgeleitet: Der Code folgt dem Verzeichnis der Wildcard-Therapie und ist nicht auf SNOMED CT oder OPS festgelegt.
Profile: AKTIN_PR_wildcard_therapie
Parent:  Procedure
Id:      aktin-pr-wildcard-therapie
Title:   "Wildcard: Therapie (AKTIN)"
Description: "Wildcard für Therapien und Prozeduren, für die es kein eigenes Profil gibt. Code und Definition folgen dem Verzeichnis der Wildcard-Therapie im ART-DECOR-Datensatz „Wildcard Elemente“. Die Wildcard „Maßnahme / Prozedur (SNOMED)“ nimmt durchgeführte Maßnahmen und Prozeduren mit einem SNOMED-CT-Code auf, auch diagnostische wie ein CT."
* . ^definition = "Wildcard für Therapien und Prozeduren"
* insert Meta
* insert Version
* insert Publisher
* status MS
* code 1..1 MS
* code ^short = "Code der Wildcard-Therapie laut Verzeichnis (Datenelement 29612)"
* performed[x] MS
* performed[x] only dateTime or Period
* performed[x] ^short = "Klinisch relevanter Zeitpunkt (Datenelement 29614) oder Zeitraum (Datenelement 29615)"
* instantiatesUri 1..1 MS
* instantiatesUri ^short = "Link zur Definition im Verzeichnis der Wildcard-Therapie (Datenelement 29611)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter MS
* encounter only Reference(AKTIN_PR_aufenthalt)
