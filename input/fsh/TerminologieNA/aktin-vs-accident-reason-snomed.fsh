// Aus input/resources/aktin-vs-accident-reason-snomed.json nach FSH übertragen
ValueSet: Accident_reason_snomed
Id: aktin-vs-accident-reason-snomed
Title: "Unfallursache (SNOMED)"
Description: "Unfallursache (SNOMED)"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T13:19:28+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-accident-reason-snomed"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.6"
* ^version = "2024-02-14T13:19:28"
* ^status = #draft
* ^experimental = false
* ^date = "2025-05-26T16:20:16+02:00"
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org."

* http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations#SCTPOCC-52684005 "Verdacht auf Gewaltverbrechen"
* http://snomed.info/sct#418019003 "Accidental event (event)"
* http://snomed.info/sct#68023007 "Undetermined manner of death, suicide suspected (event)	\n"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "andere"
