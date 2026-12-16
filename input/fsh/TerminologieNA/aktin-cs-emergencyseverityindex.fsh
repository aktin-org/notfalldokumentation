// Aus input/resources/aktin-cs-emergencyseverityindex.json nach FSH übertragen
CodeSystem: Emergencyseverityindex
Id: aktin-cs-emergencyseverityindex
Title: "Emergency Severity Index (Code System)"
Description: "Emergency Severity Index"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
// Die Anzeigenamen dieses Code Systems sind englisch.
* ^language = #en
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2015-03-03T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-emergencyseverityindex"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.5.437"
* ^version = "2015-03-03T00:00:00"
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

* #1 "Resuscitation - Immediate, life-saving intervention required without delay"
* #1 ^designation[0].language = #en-US
* #1 ^designation[0].use.system = "http://snomed.info/sct"
* #1 ^designation[0].use.code = #900000000000013009
* #1 ^designation[0].use.display = "Synonym"
* #1 ^designation[0].value = "Resuscitation - Immediate, life-saving intervention required without delay"
* #1 ^property[0].code = #status
* #1 ^property[0].valueCode = #active
* #1 ^property[1].code = #effectiveDate
* #1 ^property[1].valueDateTime = "2015-03-03"
* #2 "Emergent - High risk of deterioration, or signs of a time-critical problem"
* #2 ^designation[0].language = #en-US
* #2 ^designation[0].use.system = "http://snomed.info/sct"
* #2 ^designation[0].use.code = #900000000000013009
* #2 ^designation[0].use.display = "Synonym"
* #2 ^designation[0].value = "Emergent - High risk of deterioration, or signs of a time-critical problem"
* #2 ^property[0].code = #status
* #2 ^property[0].valueCode = #active
* #2 ^property[1].code = #effectiveDate
* #2 ^property[1].valueDateTime = "2015-03-03"
* #3 "Urgent - Stable, with multiple types of resources needed to investigate or treat (such as lab tests plus X-ray imaging)"
* #3 ^designation[0].language = #en-US
* #3 ^designation[0].use.system = "http://snomed.info/sct"
* #3 ^designation[0].use.code = #900000000000013009
* #3 ^designation[0].use.display = "Synonym"
* #3 ^designation[0].value = "Urgent - Stable, with multiple types of resources needed to investigate or treat (such as lab tests plus X-ray imaging)"
* #3 ^property[0].code = #status
* #3 ^property[0].valueCode = #active
* #3 ^property[1].code = #effectiveDate
* #3 ^property[1].valueDateTime = "2015-03-03"
* #4 "Less Urgent - Stable, with only one type of resource anticipated (such as only an X-ray, or only sutures)"
* #4 ^designation[0].language = #en-US
* #4 ^designation[0].use.system = "http://snomed.info/sct"
* #4 ^designation[0].use.code = #900000000000013009
* #4 ^designation[0].use.display = "Synonym"
* #4 ^designation[0].value = "Less Urgent - Stable, with only one type of resource anticipated (such as only an X-ray, or only sutures)"
* #4 ^property[0].code = #status
* #4 ^property[0].valueCode = #active
* #4 ^property[1].code = #effectiveDate
* #4 ^property[1].valueDateTime = "2015-03-03"
* #5 "Nonurgent - Stable, with no resources anticipated except oral or topical medications, or prescriptions"
* #5 ^designation[0].language = #en-US
* #5 ^designation[0].use.system = "http://snomed.info/sct"
* #5 ^designation[0].use.code = #900000000000013009
* #5 ^designation[0].use.display = "Synonym"
* #5 ^designation[0].value = "Nonurgent - Stable, with no resources anticipated except oral or topical medications, or prescriptions"
* #5 ^property[0].code = #status
* #5 ^property[0].valueCode = #active
* #5 ^property[1].code = #effectiveDate
* #5 ^property[1].valueDateTime = "2015-03-03"
