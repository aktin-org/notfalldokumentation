// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_vorbehandlung
Parent: ISiKMedikationsInformation
Id: aktin-pr-prae-vorbehandlung
Title: "Vorbehandlung mit Medikament oder Infusion (Präklinik)"
Description: "Medikament oder Infusion, mit dem die Patientin oder der Patient vor dem Einsatz behandelt wurde (Dauermedikation, Gabe durch Dritte), auf Basis von ISiKMedikationsInformation (ISiK 6.0.0)"
* . ^comment = """
Abbildung der Datenelemente:
Codes der Wertelisten „Medikamente“ (5200) und „Infusionen“ (5201) mit der Endung xx (vorbehandelt mit …), zum Beispiel Dauermedikation oder Gabe durch die Hausärztin, den Hausarzt oder ein anderes Rettungsmittel.
Der Wirkstoff folgt den ConceptMaps aktin-cm-medikamente-wirkstoff (SNOMED CT) und aktin-cm-medikamente-atc, ein Applikationsweg ist nicht dokumentiert.
ISiK verlangt effective[x]. Ein Zeitpunkt ist nicht dokumentiert. Das FML-Mapping setzt effectiveDateTime mit der Extension data-absent-reason (unknown).
"""
* insert ProfileOnKnownProfile ( MedicationStatement, ISiKMedikationsInformation )
* insert Meta
* insert Version
* insert Publisher
* status MS
* medicationCodeableConcept 1..1 MS
* medicationCodeableConcept.coding contains
    MIND-Medikament 0..1 MS and
    MIND-Infusion 0..1 MS
* medicationCodeableConcept.coding[MIND-Medikament] ^patternCoding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
* medicationCodeableConcept.coding[MIND-Medikament] from aktin-vs-medikamente (required)
* medicationCodeableConcept.coding[MIND-Medikament] ^short = "Code der Werteliste „Medikamente“ (5200), verbindet Wirkstoff und Applikationsweg"
* medicationCodeableConcept.coding[MIND-Infusion] ^patternCoding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
* medicationCodeableConcept.coding[MIND-Infusion] from aktin-vs-infusionen (required)
* medicationCodeableConcept.coding[MIND-Infusion] ^short = "Code der Werteliste „Infusionen“ (5201), verbindet Infusion und Applikationsweg"
* medicationCodeableConcept.coding[SCT] ^short = "Wirkstoff nach der ConceptMap aktin-cm-medikamente-wirkstoff"
* medicationCodeableConcept.coding[ATC-DE] ^short = "ATC-Code nach der ConceptMap aktin-cm-medikamente-atc"
* obeys aktin-prae-med-2
* subject only Reference(AKTIN_PR_patient)
* context 1..1
* context only Reference(AKTIN_PR_prae_einsatz)

Invariant: aktin-prae-med-2
Description: "Das Medikament MUSS mit einem Code der Wertelisten „Medikamente“ oder „Infusionen“ der Spezifikation oder mit einem SNOMED-CT-Code angegeben sein."
Severity: #error
Expression: "medication.ofType(CodeableConcept).coding.where(system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente' or system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen' or system = 'http://snomed.info/sct').exists()"
