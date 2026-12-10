ValueSet: AKTIN_VS_prozedur_status
Id: aktin-vs-prozedur-status
Title: "Status einer Prozedur (Ja / Nein / Unbekannt)"
Description: "Eingeschränkter Prozedurstatus für Datenelemente der Form „Wurde … durchgeführt?“: completed = ja, not-done = nein, unknown = unbekannt"
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-prozedur-status"
* ^status = #active
* ^experimental = false

* $EventStatus#completed "Completed"
* $EventStatus#not-done "Not Done"
* $EventStatus#unknown "Unknown"
