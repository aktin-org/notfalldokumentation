// Aus input/resources/aktin-vs-injury-body-regions.json nach FSH übertragen
ValueSet: Injury_body_regions
Id: aktin-vs-injury-body-regions
Title: "Körperregionen der Verletzung"
Description: "Körperregionen der Verletzung"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-07-24T21:43:39+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-injury-body-regions"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.11.81"
* ^version = "2024-07-24T21:43:39"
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

* http://snomed.info/sct#89546000 "Bone structure of cranium (body structure)"
* http://snomed.info/sct#89545001 "Face structure (body structure)"
* http://snomed.info/sct#51185008 "Thoracic structure (body structure)"
* http://snomed.info/sct#113345001 "Abdominal structure (body structure)"
* http://snomed.info/sct#12921003 "Pelvic structure (body structure)"
* http://snomed.info/sct#120574008 "Upper extremity part (body structure)"
* http://snomed.info/sct#120575009 "Lower extremity part (body structure)"
* http://snomed.info/sct#87784001 "Soft tissues (body structure)"
* http://snomed.info/sct#44300000 "Entire vertebral column (body structure)"
