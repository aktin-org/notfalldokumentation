// Aus input/resources/aktin-vs-referral-discharge.json nach FSH übertragen
ValueSet: TypVerlegungEntlassungKombi
Id: aktin-vs-referral-discharge
Title: "Typ Verlegung Entlassung Kombi"
Description: "Typ Verlegung Entlassung Kombi aus den beiden Value Sets"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2025-07-31T12:23:01+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-referral-discharge"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.11.30"
* ^version = "2025-07-31T12:23:01"
* ^status = #draft
* ^experimental = false
* ^date = "2025-07-31T12:23:59+02:00"
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false

* include codes from valueset http://aktin.org/fhir/ValueSet/aktin-vs-referral-actions
* include codes from valueset http://aktin.org/fhir/ValueSet/aktin-vs-discharge-disposition
