// Aus input/resources/aktin-cs-other-triage-systems.json nach FSH übertragen
CodeSystem: Other_triage_systems
Id: aktin-cs-other-triage-systems
Title: "Andere Triagesysteme (Code System)"
Description: "Liste und Codes nicht internationaler Triagesysteme"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2019-08-15T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-other-triage-systems"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.60"
* ^version = "2019-08-15T00:00:00"
* ^status = #draft
* ^experimental = false
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^caseSensitive = false
* ^content = #complete
* ^property[0].code = #status
* ^property[0].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[0].description = "A code that indicates the status of the concept. Values found in this version of the code system are: active"
* ^property[0].type = #code
* ^property[1].code = #effectiveDate
* ^property[1].uri = "http://hl7.org/fhir/concept-properties#effectiveDate"
* ^property[1].description = "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'"
* ^property[1].type = #dateTime

* #smed "SmED"
* #smed ^property[0].code = #status
* #smed ^property[0].valueCode = #active
* #smed ^property[1].code = #effectiveDate
* #smed ^property[1].valueDateTime = "2019-08-15"
