ValueSet: AKTIN_VS_cedis30
Id: aktin-vs-cedis30
Title: "CEDIS Presenting Complaint List 3.0"
Description: "CEDIS Presenting Complaint List 3.0"
* insert Meta
* insert Publisher
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.61"
* ^meta.profile = $shareablevalueset
* ^experimental = false

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30
* http://terminology.hl7.org/CodeSystem/v3-NullFlavor#OTH "Sonstiges"
* http://terminology.hl7.org/CodeSystem/v3-NullFlavor#UNK "Unbekannt"