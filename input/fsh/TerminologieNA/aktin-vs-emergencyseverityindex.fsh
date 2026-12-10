// Aus input/resources/aktin-vs-emergencyseverityindex.json nach FSH übertragen
ValueSet: VS_Emergencyseverityindex
Id: aktin-vs-emergencyseverityindex
Title: "Emergency Severity Index"
Description: "Emergency Severity Index"
* ^name = "Emergencyseverityindex"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-08-16T17:47:00+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-emergencyseverityindex"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.11.45"
* ^version = "2024-08-16T17:47:00"
* ^status = #draft
* ^experimental = false
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-emergencyseverityindex
