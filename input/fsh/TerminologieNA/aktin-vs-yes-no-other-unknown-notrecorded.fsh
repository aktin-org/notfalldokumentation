// Aus input/resources/aktin-vs-yes-no-other-unknown-notrecorded.json nach FSH übertragen
ValueSet: YesNoOtherUnknownNotRecorded
Id: aktin-vs-yes-no-other-unknown-notrecorded
Title: "Yes No Other Unknown Not Recorded"
Description: "Yes | No | Other | Unknown | Not Recorded"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-08-20T10:55:27+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-yes-no-other-unknown-notrecorded"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.27"
* ^version = "2024-08-20T10:55:27"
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

* http://snomed.info/sct#373066001 "Yes (qualifier value)"
* http://snomed.info/sct#373067005 "No (qualifier value)"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#261665006 "Unknown (qualifier value)"
* http://snomed.info/sct#1220561009 "Not recorded (qualifier value)"
