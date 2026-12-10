// Aus input/resources/aktin-vs-esi-triagefactors.json nach FSH übertragen
ValueSet: Esi_triagefactors
Id: aktin-vs-esi-triagefactors
Title: "ESI Triage-Faktoren"
Description: "ESI Triage-Faktoren"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-07-22T16:51:10+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-esi-triagefactors"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.20"
* ^version = "2024-07-22T16:51:10"
* ^status = #draft
* ^experimental = false
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false

// Korrektur: im JSON stand aktin-cs-esi-triagefactors, das Code System heißt aktin-cs-esi-triage-factors
* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-esi-triage-factors
