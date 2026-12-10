// AKTIN Profil - Allergie
// http://aktin.org/fhir/StructureDefinition/aktin-pr-allergie
// FHIR Core Type: AllergyIntolerance
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10009
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.35
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21593
Profile: AKTIN_PR_allergie
Parent:  AllergyIntolerance
Id:      aktin-pr-allergie
Title:   "Allergie (AKTIN)"
Description: "Allergie oder Unverträglichkeit des Patienten als Freitext mit optional codiertem Agens"
* . ^definition = "Allergie oder Unverträglichkeit des Patienten (Datenelemente 10009, 35 und 21593)"
* . ^comment = """
Vorlage ist ISiKAllergieUnvertraeglichkeit (ISiK 6.0.0). Abweichend davon ist die SNOMED-CT-Codierung von code nicht verpflichtend,
weil der Datensatz die Allergie als Freitext erfasst (Allergie Beschreibung, Datenelement 35).
"""
* insert Meta
* insert Version
* insert Publisher

* clinicalStatus MS
* verificationStatus MS
* code 1..1 MS
* code.text 1..1 MS
  * ^short = "Allergie Beschreibung (Datenelement 35)"
* code.coding MS
  * ^short = "Agens (Datenelement 21593), codiert nach SNOMED CT, ATC oder ASK"
* patient MS
* patient only Reference(AKTIN_PR_patient)
* encounter MS
* encounter only Reference(AKTIN_PR_aufenthalt)
