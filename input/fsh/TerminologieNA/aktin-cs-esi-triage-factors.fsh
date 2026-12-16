// Aus input/resources/aktin-cs-esi-triage-factors.json nach FSH übertragen
CodeSystem: Esi_triage_factors
Id: aktin-cs-esi-triage-factors
Title: "ESI-Triagefaktoren (Code System)"
Description: "ESI-Triage"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2019-08-15T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-esi-triage-factors"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.103"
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

* #1 "sofortige lebensrettende Maßnahme notwendig"
* #1 ^property[0].code = #status
* #1 ^property[0].valueCode = #active
* #1 ^property[1].code = #effectiveDate
* #1 ^property[1].valueDateTime = "2019-08-15"
* #2 "Hochrisikosituation"
* #2 ^property[0].code = #status
* #2 ^property[0].valueCode = #active
* #2 ^property[1].code = #effectiveDate
* #2 ^property[1].valueDateTime = "2019-08-15"
* #3 "verwirrt"
* #3 ^property[0].code = #status
* #3 ^property[0].valueCode = #active
* #3 ^property[1].code = #effectiveDate
* #3 ^property[1].valueDateTime = "2019-08-15"
* #4 "lethargisch"
* #4 ^property[0].code = #status
* #4 ^property[0].valueCode = #active
* #4 ^property[1].code = #effectiveDate
* #4 ^property[1].valueDateTime = "2019-08-15"
* #5 "desorientiert"
* #5 ^property[0].code = #status
* #5 ^property[0].valueCode = #active
* #5 ^property[1].code = #effectiveDate
* #5 ^property[1].valueDateTime = "2019-08-15"
* #6 "starke Schmerzen"
* #6 ^property[0].code = #status
* #6 ^property[0].valueCode = #active
* #6 ^property[1].code = #effectiveDate
* #6 ^property[1].valueDateTime = "2019-08-15"
* #7 "starkes Unwohlsein"
* #7 ^property[0].code = #status
* #7 ^property[0].valueCode = #active
* #7 ^property[1].code = #effectiveDate
* #7 ^property[1].valueDateTime = "2019-08-15"
* #8 "großes kindliches Leid"
* #8 ^property[0].code = #status
* #8 ^property[0].valueCode = #active
* #8 ^property[1].code = #effectiveDate
* #8 ^property[1].valueDateTime = "2019-08-15"
* #9 "mehr als eine Ressource benötigt"
* #9 ^property[0].code = #status
* #9 ^property[0].valueCode = #active
* #9 ^property[1].code = #effectiveDate
* #9 ^property[1].valueDateTime = "2019-08-15"
* #10 "Vitalzeichen in der Gefahrenzone"
* #10 ^property[0].code = #status
* #10 ^property[0].valueCode = #active
* #10 ^property[1].code = #effectiveDate
* #10 ^property[1].valueDateTime = "2019-08-15"
* #11 "Vitalzeichen nicht in der Gefahrenzone"
* #11 ^property[0].code = #status
* #11 ^property[0].valueCode = #active
* #11 ^property[1].code = #effectiveDate
* #11 ^property[1].valueDateTime = "2019-08-15"
* #12 "eine Ressource benötigt"
* #12 ^property[0].code = #status
* #12 ^property[0].valueCode = #active
* #12 ^property[1].code = #effectiveDate
* #12 ^property[1].valueDateTime = "2019-08-15"
* #13 "keine Ressourcen benötigt"
* #13 ^property[0].code = #status
* #13 ^property[0].valueCode = #active
* #13 ^property[1].code = #effectiveDate
* #13 ^property[1].valueDateTime = "2019-08-15"
