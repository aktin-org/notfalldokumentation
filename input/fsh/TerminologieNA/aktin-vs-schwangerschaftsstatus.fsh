// Das Value Set 1.2.276.0.76.11.46 ist in der DECOR-Datei nur referenziert. Inhalt aus den Terminologie-Assoziationen der Konzeptliste von Element 5.
ValueSet: AKTIN_VS_schwangerschaftsstatus
Id: aktin-vs-schwangerschaftsstatus
Title: "Schwangerschaftsstatus"
Description: "Schwangerschaftsstatus nach der Konzeptliste des Datenelements 5. Ergänzende Codings zum Value Set SchwangerschaftsstatusVS von ISiK."
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-schwangerschaftsstatus"
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.46"
* ^status = #draft
* ^experimental = false
* insert SNOMEDCopyrightForVS

* http://aktin.org/fhir/CodeSystem/aktin-cs-schwangerschaft#1 "Patient ist schwanger"
* http://aktin.org/fhir/CodeSystem/aktin-cs-schwangerschaft#0 "Patient ist nicht schwanger"
* $SCT#77386006 "Pregnancy (finding)"
* $SCT#77386006 ^designation[0].language = #de-DE
* $SCT#77386006 ^designation[0].value = "Patient ist schwanger"
* $SCT#60001007 "Not pregnant (finding)"
* $SCT#60001007 ^designation[0].language = #de-DE
* $SCT#60001007 ^designation[0].value = "Patient ist nicht schwanger"
