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
Die ConceptMap aktin-cm-prae-verdachtsdiagnosen ordnet 142 der 146 Verdachtsdiagnosen SNOMED CT zu. Sie ist unter fachlichem Review, die Transformation wendet sie noch nicht an. Die ISiK-Slices für ICD-10-GM und SNOMED CT bleiben deshalb optional, und code.coding:MIND trägt ausnahmsweise den Code der Spezifikation.
Die Codes 2001 bis 2914 der Werteliste verbinden eine Region mit einem Schweregrad („leicht“, „mittel“, „schwer“, „lebensbedrohlich oder tödlich“). Den Schweregrad überträgt die Transformation mit der ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad in severity.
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
* code.coding[MIND] ^short = "Verdachtsdiagnose nach der Werteliste der Spezifikation (5131). Bis zur vollständigen Definition der zugehörigen ConceptMaps wird hier ausnahmsweise der Original-MIND-Code mitgegeben."
* code.coding[MIND] ^comment = "Der Slice ist 1..1, weil die ConceptMap aktin-cm-prae-verdachtsdiagnosen nach SNOMED CT noch unter fachlichem Review steht und die Transformation sie nicht anwendet. Bis dahin ist der Code der Spezifikation die einzige Kodierung der Verdachtsdiagnose. Er ist ein Code der Quellterminologie MIND 7.1 und keine Standardterminologie. Sobald die ConceptMap freigegeben ist, kommt ein Coding nach SNOMED CT hinzu, und die Kardinalität dieses Slices wird überprüft."
* code.coding[MIND].system 1..1 MS
* code.coding[MIND].code 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter 1..1
* encounter only Reference(AKTIN_PR_prae_einsatz)
* severity MS
* severity from http://hl7.org/fhir/ValueSet/condition-severity (preferred)
* severity ^short = "Schweregrad aus den Codes 2001 bis 2914 der Verdachtsdiagnosen (5131)"
* severity ^comment = "Nur bei den Codes 2001 bis 2914. Sie verbinden eine Region mit einem Schweregrad. Die ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad ordnet „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity zu. „Lebensbedrohlich oder tödlich“ hat dort keine eigene Stufe und wird als SNOMED CT 442452003 „Life threatening severity“ übertragen. Das ist zulässig, weil die Bindung preferred ist."
* onset[x] ^short = "Zeitpunkt Symptombeginn (5040)"
