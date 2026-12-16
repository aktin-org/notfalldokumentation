// Aus input/resources/aktin-vs-complaint-dynamics.json nach FSH übertragen
ValueSet: Complaint_dynamics
Id: aktin-vs-complaint-dynamics
Title: "Beschwerdedynamik"
Description: "Beschwerdedynamik"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T11:59:17+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-complaint-dynamics"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.3"
* ^version = "2024-02-14T11:59:17"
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

* http://snomed.info/sct#263730007 "Continual (qualifier value)"
* http://snomed.info/sct#263730007 ^designation[0].language = #de-DE
* http://snomed.info/sct#263730007 ^designation[0].value = "unverändert"
* http://snomed.info/sct#255314001 "Progressive (qualifier value)"
* http://snomed.info/sct#255314001 ^designation[0].language = #de-DE
* http://snomed.info/sct#255314001 ^designation[0].value = "progredient"
* http://snomed.info/sct#37865006 "Regressive (qualifier value)"
* http://snomed.info/sct#37865006 ^designation[0].language = #de-DE
* http://snomed.info/sct#37865006 ^designation[0].value = "regredient"
* http://snomed.info/sct#103338009 "In full remission (qualifier value)"
* http://snomed.info/sct#103338009 ^designation[0].language = #de-DE
* http://snomed.info/sct#103338009 ^designation[0].value = "remittiert"
* http://snomed.info/sct#255341006 "Fluctuating (qualifier value)"
* http://snomed.info/sct#255341006 ^designation[0].language = #de-DE
* http://snomed.info/sct#255341006 ^designation[0].value = "fluktuierend"
* http://snomed.info/sct#7087005 "Intermittent (qualifier value)"
* http://snomed.info/sct#7087005 ^designation[0].language = #de-DE
* http://snomed.info/sct#7087005 ^designation[0].value = "intermittierend"
