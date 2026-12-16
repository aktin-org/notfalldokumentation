// Aus input/resources/aktin-vs-isolation-procedure-types.json nach FSH übertragen
ValueSet: Isolation_procedure_types
Id: aktin-vs-isolation-procedure-types
Title: "Isolationstypen"
Description: "Isolationstypen"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-07-24T21:44:10+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-isolation-procedure-types"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.11.54"
* ^version = "2024-07-24T21:44:10"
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

* http://snomed.info/sct#170497006 "Isolation because of infection (procedure)"
* http://snomed.info/sct#170497006 ^designation[0].language = #de-DE
* http://snomed.info/sct#170497006 ^designation[0].value = "Isolation"
* http://snomed.info/sct#275829005 "Reverse isolation (procedure)"
* http://snomed.info/sct#275829005 ^designation[0].language = #de-DE
* http://snomed.info/sct#275829005 ^designation[0].value = "Umkehrisolation"
