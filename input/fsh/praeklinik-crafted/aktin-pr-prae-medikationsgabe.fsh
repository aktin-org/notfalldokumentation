// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Invariant: aktin-prae-med-1
Description: "Das Medikament MUSS mit einem Code der Wertelisten „Medikamente“ oder „Infusionen“ der Spezifikation oder mit einem SNOMED-CT-Code angegeben sein."
Severity: #error
Expression: "medication.ofType(CodeableConcept).coding.where(system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente' or system = 'http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen' or system = 'http://snomed.info/sct').exists()"

Profile: AKTIN_PR_prae_medikationsgabe
Parent: ISiKMedikationsVerabreichung
Id: aktin-pr-prae-medikationsgabe
Title: "Medikamenten- und Infusionsgabe (Präklinik)"
Description: "Im Notfalleinsatz verabreichtes Medikament oder verabreichte Infusion auf Basis von ISiKMedikationsVerabreichung (ISiK 6.0.0)"
* . ^comment = """
Abbildung der Datenelemente:
Medikamente (Medikamentengabe, 5200) und Infusionen (Infusionsgabe, 5201) in medicationCodeableConcept, je Gabe eine MedicationAdministration.
Der Code der Spezifikation verbindet Wirkstoff und Applikationsweg, zum Beispiel 1001iv = Fentanyl i.v.
Das FML-Mapping trennt beides: Wirkstoff nach SNOMED CT über aktin-cm-medikamente-wirkstoff und nach ATC über aktin-cm-medikamente-atc, Applikationsweg nach dosage.route über aktin-cm-medikamente-applikationsweg.
Dosis (MedikamentengabeDosis, 5202) und Infusionsmenge (InfusionsgabeMenge, 5203) sind Freitext und stehen in dosage.text. Ist die Angabe eine Zahl mit einer der Einheiten ml, mg, g oder µg, steht sie zusätzlich in dosage.dose. FHIR R4 verlangt dosage.dose oder dosage.rate[x], sobald dosage vorhanden ist (Invariante mad-1), und der Applikationsweg steht in dosage. Fehlt eine lesbare Menge, trägt dosage.dose deshalb die Extension data-absent-reason mit dem Wert unknown.
Codes mit der Endung xx (vorbehandelt mit …) sind keine Gabe im Einsatz und folgen dem Profil aktin-pr-prae-vorbehandlung.
FHIR verlangt effective[x]. Das Notfalleinsatzprotokoll kennt keinen Zeitpunkt je Gabe, deshalb gilt der Einsatzzeitraum von der Alarmierung (5043) bis zur Patientenübergabe (5049) als effectivePeriod. Fehlt eine der beiden Zeiten, gilt der Zeitpunkt der Dokumentation als effectiveDateTime.
"""
* insert ProfileOnKnownProfile ( MedicationAdministration, ISiKMedikationsVerabreichung )
* insert Meta
* insert Version
* insert Publisher
* status = #completed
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
* obeys aktin-prae-med-1
* subject only Reference(AKTIN_PR_patient)
* context 1..1
* context only Reference(AKTIN_PR_prae_einsatz)
* dosage MS
* dosage.text ^short = "Dosis einschließlich Einheit (5202) beziehungsweise Infusionsmenge (5203) als Freitext"
* dosage.route ^short = "Applikationsweg aus dem Code der Spezifikation"
* dosage.route.coding[SNOMED-CT] ^short = "Applikationsweg nach der ConceptMap aktin-cm-medikamente-applikationsweg"
* dosage.dose ^short = "Dosis oder Infusionsmenge als Menge, wenn als Zahl mit Einheit dokumentiert. Sonst data-absent-reason."
* effective[x] ^comment = "Das Notfalleinsatzprotokoll kennt keinen Zeitpunkt je Gabe. Zeitbezug ist deshalb der Einsatzzeitraum von der Alarmierung (5043) bis zur Patientenübergabe (5049) als effectivePeriod. Der Zeitraum sagt nur, dass die Gabe im Einsatz erfolgte, nicht wann. Fehlt eine der beiden Zeiten, gilt der Zeitpunkt der Dokumentation als effectiveDateTime."
