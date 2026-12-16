// Aus input/resources/aktin-vs-referral-setting.json nach FSH übertragen
ValueSet: Referral_setting
Id: aktin-vs-referral-setting
Title: "Zuweiser"
Description: "Zuweiser"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T10:48:01+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-referral-setting"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.11.42"
* ^version = "2024-02-14T10:48:01"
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

* http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser#KVNPIK "KV-Notfallpraxis am Krankenhaus"
* http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser#KVNDAK "KV-Notdienst außerhalb des Krankenhauses"
* http://snomed.info/sct#305931005 "Referral by general practitioner (procedure)"
* http://snomed.info/sct#305931005 ^designation[0].language = #de-DE
* http://snomed.info/sct#305931005 ^designation[0].value = "Vertragsarzt/Praxis"
* http://snomed.info/sct#397721007 "Referral by Accident and Emergency (procedure)"
* http://snomed.info/sct#397721007 ^designation[0].language = #de-DE
* http://snomed.info/sct#397721007 ^designation[0].value = "Rettungsdienst"
* http://snomed.info/sct#305925007 "Referral by Accident and Emergency doctor (procedure)"
* http://snomed.info/sct#305925007 ^designation[0].language = #de-DE
* http://snomed.info/sct#305925007 ^designation[0].value = "Notarzt"
* http://snomed.info/sct#107724000 "Patient transfer (procedure)"
* http://snomed.info/sct#107724000 ^designation[0].language = #de-DE
* http://snomed.info/sct#107724000 ^designation[0].value = "Klinik/Verlegung"
* http://snomed.info/sct#183877003 "Private referral (procedure)"
* http://snomed.info/sct#183877003 ^designation[0].language = #de-DE
* http://snomed.info/sct#183877003 ^designation[0].value = "ohne"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "Andere"
