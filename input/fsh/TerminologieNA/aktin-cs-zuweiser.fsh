// Aus input/resources/aktin-cs-zuweiser.json nach FSH übertragen
CodeSystem: Zuweiser
Id: aktin-cs-zuweiser
Title: "Zuweiser (Code System)"
Description: "Zuweiser"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2015-09-18T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.5.440"
* ^version = "2015-09-18T00:00:00"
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

* #KVNPIK "KV-Notfallpraxis am Krankenhaus"
* #KVNPIK ^property[0].code = #status
* #KVNPIK ^property[0].valueCode = #active
* #KVNPIK ^property[1].code = #effectiveDate
* #KVNPIK ^property[1].valueDateTime = "2015-09-18"
* #KVNDAK "KV-Notdienst außerhalb des Krankenhauses"
* #KVNDAK ^property[0].code = #status
* #KVNDAK ^property[0].valueCode = #active
* #KVNDAK ^property[1].code = #effectiveDate
* #KVNDAK ^property[1].valueDateTime = "2015-09-18"
