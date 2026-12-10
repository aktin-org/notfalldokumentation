// Beispiel: nicht durchgeführte Prozedur (nein = status not-done)
Instance: BeispielCTKopfNichtDurchgefuehrt
InstanceOf: AKTIN_PR_ct_kopf_durchgefuhrt
Title: "Beispiel: Kopf-CT nicht durchgeführt"
Description: "Antwort „Nein“ auf „Wurde ein selektives Kopf-CT durchgeführt?“"
Usage: #example
* status = #not-done
* category = $SCT#363679005 "Imaging (procedure)"
* code = $SCT#303653007 "Computed tomography of head (procedure)"
* subject.reference = "Patient/BeispielPatient"
* performedDateTime.extension[0].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* performedDateTime.extension[0].valueCode = #not-applicable
