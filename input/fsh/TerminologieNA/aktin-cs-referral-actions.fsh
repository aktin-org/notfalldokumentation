// Aus input/resources/aktin-cs-referral-actions.json nach FSH übertragen
CodeSystem: Referral_actions
Id: aktin-cs-referral-actions
Title: "Referral actions (Code System)"
Description: "Referral actions"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablecodesystem"
* ^language = #de-DE
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2015-11-17T00:00:00+02:00"
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
// OID korrigiert am 18.12.2026 (NOTD-58, NOTD-63): bisher stand hier die OID des Value Sets 1.2.276.0.76.11.53.
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.53"
* ^version = "2015-11-17T00:00:00"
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
* ^property[0].description = "A code that indicates the status of the concept. Values found in this version of the code system are: draft"
* ^property[0].type = #code

* #1 "intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)"
* #1 ^property[0].code = #status
* #1 ^property[0].valueCode = #draft
* #2 "extern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)"
* #2 ^property[0].code = #status
* #2 ^property[0].valueCode = #draft
* #3 "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
* #3 ^property[0].code = #status
* #3 ^property[0].valueCode = #draft
* #4 "extern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
* #4 ^property[0].code = #status
* #4 ^property[0].valueCode = #draft
* #5 "intern: Normalstation"
* #5 ^property[0].code = #status
* #5 ^property[0].valueCode = #draft
* #6 "extern: Normalstation"
* #6 ^property[0].code = #status
* #6 ^property[0].valueCode = #draft
// Ergänzung, zu prüfen: Code 7 fehlte im JSON des Code Systems, wird aber im Value Set aktin-vs-referral-actions verwendet
* #7 "intern: Beobachtungsstation der Notaufnahme/INZ"
* #7 ^property[0].code = #status
* #7 ^property[0].valueCode = #draft
