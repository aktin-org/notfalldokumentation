// Aus input/resources/aktin-vs-transportmethod.json nach FSH übertragen
ValueSet: Transportmethod
Id: aktin-vs-transportmethod
Title: "Transportmethode"
Description: "Transportmethode"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T09:42:48+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-transportmethod"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.11.41"
* ^version = "2024-02-14T09:42:48"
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

* http://snomed.info/sct#73957001 "Air transport ambulance, device (physical object)"
* http://snomed.info/sct#44613004 "Ground transport ambulance (physical object)"
* http://snomed.info/sct#260413007 "None (qualifier value)"
* http://snomed.info/sct#260413007 ^designation[0].language = #de-DE
* http://snomed.info/sct#260413007 ^designation[0].value = "keines"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "sonstige"
