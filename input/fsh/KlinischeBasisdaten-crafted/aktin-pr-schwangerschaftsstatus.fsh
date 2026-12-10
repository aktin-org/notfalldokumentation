// AKTIN Profil - Schwangerschaftsstatus
// http://aktin.org/fhir/StructureDefinition/aktin-pr-schwangerschaftsstatus
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.5
Profile: AKTIN_PR_schwangerschaftsstatus
Parent:  ISiKSchwangerschaftsstatus
Id:      aktin-pr-schwangerschaftsstatus
Title:   "Schwangerschaftsstatus (AKTIN)"
Description: "Schwangerschaft der Patientin (Datenelement 5)"
* . ^definition = "Schwangerschaft der Patientin (Datenelement 5)"
* . ^comment = """
Der Wert folgt dem Value Set SchwangerschaftsstatusVS von ISiK (LOINC-Antworten). Die Konzepte des Datensatzes werden so zugeordnet:
Patient ist schwanger = LA15173-0, Patient ist nicht schwanger = LA26683-5, Information nicht erhebbar = LA4489-6.
Die Codes aus aktin-vs-schwangerschaftsstatus (SNOMED CT, lokale AKTIN-Codes) dürfen als weitere Codings mitgegeben werden.
"""
* insert ProfileOnKnownProfile ( Observation, ISiKSchwangerschaftsstatus )
* insert Meta
* insert Version
* insert Publisher
* subject only Reference(AKTIN_PR_patient)
* valueCodeableConcept.coding MS
