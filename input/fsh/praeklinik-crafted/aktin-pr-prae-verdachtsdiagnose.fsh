// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_verdachtsdiagnose
Parent: ISiKDiagnose
Id: aktin-pr-prae-verdachtsdiagnose
Title: "Verdachtsdiagnose (Präklinik)"
Description: "Einsatzrelevante Verdachtsdiagnose des Notfalleinsatzes auf Basis von ISiKDiagnose (ISiK 6.0.0)"
* . ^comment = """
Abbildung der Datenelemente:
Verdachtsdiagnosen (Diagnose, 5131) in code.coding:MIND, je Diagnose eine Condition.
Zeitpunkt Symptombeginn (Symptombeginn, 5040) in onsetDateTime,
Symptombeginn gesichert oder geschätzt (5041) und Symptombeginn länger als 24 h (5039) in den beiden Extensions.
Der Symptombeginn ist im Notfalleinsatzprotokoll einmal je Einsatz dokumentiert. Er steht an der führenden Verdachtsdiagnose.
Die ConceptMap aktin-cm-prae-verdachtsdiagnosen ordnet 142 der 146 Verdachtsdiagnosen SNOMED CT zu. Sie ist unter fachlichem Review, die Transformation wendet sie noch nicht an. Die ISiK-Slices für ICD-10-GM und SNOMED CT bleiben deshalb optional.
ISiK verlangt recordedDate und bei kodierter Diagnose den Bezug zum Kontakt. Als recordedDate gilt der Zeitpunkt des Erstbefunds, als Kontakt der Notfalleinsatz.
"""
* insert ProfileOnKnownProfile ( Condition, ISiKDiagnose )
* insert Meta
* insert Version
* insert Publisher
* extension contains
    AKTIN_XT_prae_symptombeginn_sicherheit named symptombeginnSicherheit 0..1 MS and
    AKTIN_XT_prae_symptombeginn_vor_24h named symptombeginnVor24h 0..1 MS
* verificationStatus 1..1 MS
* verificationStatus = $condition-ver-status#provisional
* code.coding contains MIND 1..1 MS
* code.coding[MIND] from aktin-vs-verdachtsdiagnosen (required)
* code.coding[MIND] ^patternCoding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen"
* code.coding[MIND] ^short = "Verdachtsdiagnose nach der Werteliste der Spezifikation (5131)"
* code.coding[MIND].system 1..1 MS
* code.coding[MIND].code 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter 1..1
* encounter only Reference(AKTIN_PR_prae_einsatz)
* onset[x] ^short = "Zeitpunkt Symptombeginn (5040)"
