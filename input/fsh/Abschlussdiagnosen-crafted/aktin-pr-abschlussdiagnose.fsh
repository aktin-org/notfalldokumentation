// AKTIN Profil - Abschlussdiagnose
// http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose
// FHIR Core Type: Condition
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10012
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.42
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.44
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.29508
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20024
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20023
Profile: AKTIN_PR_abschlussdiagnose
Parent:  ISiKDiagnose
Id:      aktin-pr-abschlussdiagnose
Title:   "Abschlussdiagnose (AKTIN)"
Description: "Abschlussdiagnose der Notaufnahme auf Basis von ISiKDiagnose (ISiK 6.0.0)"
* . ^definition = "Abschlussdiagnose der Notaufnahme (Datenelement 10012)"
* . ^comment = """
Abbildung der Datenelemente:
ICD-10 (44) in code.coding:ICD-10-GM, Freitext Abschlussdiagnose (42) in code.text,
Zusatzkennzeichen (20024) in der Extension Diagnosesicherheit am ICD-10-GM-Coding.
Eine ICD-10 Sekundärdiagnose (29508) bei Mehrfachcodierung ist eine eigene Condition nach diesem Profil,
die über extension:related auf die Primärdiagnose verweist (wie in ISiK für Kreuz-Stern-Codierung vorgesehen).
Die führende Abschlussdiagnose / Sequenznummer (20023) steht in Encounter.diagnosis.rank des Aufenthalts.
ISiK verlangt recordedDate. Ist kein eigener Zeitpunkt dokumentiert, gilt das Erstellungsdatum der Episodenzusammenfassung.
"""
* insert ProfileOnKnownProfile ( Condition, ISiKDiagnose )
* insert Meta
* insert Version
* insert Publisher
* code.coding[ICD-10-GM] ^short = "ICD-10 (Datenelement 44) bzw. ICD-10 Sekundärdiagnose (Datenelement 29508)"
* code.coding[ICD-10-GM].extension[Diagnosesicherheit] ^short = "Zusatzkennzeichen (Datenelement 20024)"
* code.coding[ICD-10-GM].extension[Seitenlokalisation] ^short = "Seitenlokalisation (kein eigenes Datenelement)"
* code.coding[ICD-10-GM].extension[Seitenlokalisation] ^comment = "Der Datensatz der Transitionsversion hat für die Seite der Diagnose kein eigenes Datenelement. Die Extension stammt aus ISiKDiagnose und kann angegeben werden, wenn die ICD-10-GM-Kodierung eine Seite trägt (R, L oder B). Ist zusätzlich ein lateralisiertes SNOMED-CT-Konzept angegeben, müssen beide Seitenangaben übereinstimmen. bodySite wird für die Seite nicht verwendet, wenn die Körperstelle bereits im Code enthalten ist."
* code.text MS
* code.text ^short = "Freitext Abschlussdiagnose (Datenelement 42)"
* subject only Reference(AKTIN_PR_patient)
* encounter only Reference(AKTIN_PR_aufenthalt)
