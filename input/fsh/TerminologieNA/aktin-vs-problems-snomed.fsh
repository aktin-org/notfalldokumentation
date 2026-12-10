// Aus input/resources/aktin-vs-problems-snomed.json nach FSH übertragen
ValueSet: Problems_snomed
Id: aktin-vs-problems-snomed
Title: "Problems (SNOMED)"
Description: "Liste der entsprechenden Zweige in SNOMED-CT zur Angabe von Gesundheitsproblemen (Conditions). Diese Zusammenstellung ist identisch mit dem Value Set *IPS Problems* (2.16.840.1.113883.11.22.73) der International Patient Summary (IPS)"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-19T12:55:34+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-problems-snomed"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.1"
* ^version = "2024-02-19T12:55:34"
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

* http://snomed.info/sct#160245001 "No current problems or disability (situation)"
* include codes from system http://snomed.info/sct where concept descendent-of #404684003
* include codes from system http://snomed.info/sct where concept descendent-of #243796009
* include codes from system http://snomed.info/sct where concept descendent-of #272379006
