// Aus input/resources/aktin-vs-referral-actions.json nach FSH übertragen
ValueSet: VS_Referral_actions
Id: aktin-vs-referral-actions
Title: "Typ Verlegung"
Description: "Typ Verlegung"
* ^name = "Referral_actions"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-19T13:08:53+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-referral-actions"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.26"
* ^version = "2024-02-19T13:08:53"
* ^status = #draft
* ^experimental = false
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org."

* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#1 "intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)"
* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#3 "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#7 "intern: Beobachtungsstation der Notaufnahme/INZ"
* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#5 "intern: Normalstation"
* http://snomed.info/sct#37729005 "Patient transfer, in-hospital (procedure)"
* http://snomed.info/sct#37729005 ^designation[0].language = #de-DE
* http://snomed.info/sct#37729005 ^designation[0].value = "Verlegung intern"
* http://snomed.info/sct#429202003 "Transfer of care to hospital (procedure)"
* http://snomed.info/sct#429202003 ^designation[0].language = #de-DE
* http://snomed.info/sct#429202003 ^designation[0].value = "Verlegung in ein anderes Krankenhaus"
* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#7 ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/valueset-concept-comments"
* http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions#7 ^extension[0].valueString = "Verlegung auf Beobachtungsstation des Integrierten Notfallzentrums bzw. der Notaufnahme Element wird auf TraumaRegister-Überwachung gemappt."
