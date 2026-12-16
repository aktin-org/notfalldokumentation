// Aus input/resources/aktin-vs-discharge-disposition.json nach FSH übertragen
ValueSet: Discharge_disposition
Id: aktin-vs-discharge-disposition
Title: "Typ Entlassung"
Description: "Typ Entlassung"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T13:43:46+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-discharge-disposition"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.7"
// 16.12.2026: NullFlavor OTH durch SNOMED CT 74964007 ersetzt, wie im ValueSet in ART-DECOR schon geführt (NOTD-13). Die Version bleibt deshalb unverändert.
* ^version = "2024-02-14T13:43:46"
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

* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "Sonstiges"
* http://aktin.org/fhir/CodeSystem/aktin-cs-andere-entlassungsarten#6 "Kein Arztkontakt"
* http://snomed.info/sct#371828006 "Patient deceased during stay (discharge status = dead) (finding)"
* http://snomed.info/sct#371828006 ^designation[0].language = #de-DE
* http://snomed.info/sct#371828006 ^designation[0].value = "Tod"
* http://snomed.info/sct#225928004 "Patient self-discharge against medical advice (procedure)"
* http://snomed.info/sct#225928004 ^designation[0].language = #de-DE
* http://snomed.info/sct#225928004 ^designation[0].value = "Entlassung gegen ärztlichen Rat"
* http://snomed.info/sct#34596002 "Patient discharge, elopement (procedure)"
* http://snomed.info/sct#34596002 ^designation[0].language = #de-DE
* http://snomed.info/sct#34596002 ^designation[0].value = "Behandlung durch Pat. abgebrochen"
* http://snomed.info/sct#306689006 "Discharge to home (procedure)"
* http://snomed.info/sct#306689006 ^designation[0].language = #de-DE
* http://snomed.info/sct#306689006 ^designation[0].value = "Entlassung nach Hause"
* http://snomed.info/sct#306205009 "Referral to hospice (procedure)"
* http://snomed.info/sct#307374004 "Referral to rehabilitation service (procedure)"
* http://snomed.info/sct#25675004 "Patient transfer to skilled nursing facility (procedure)"
* http://snomed.info/sct#183515008 "Referral to physician (procedure)"
* http://snomed.info/sct#183515008 ^designation[0].language = #de-DE
* http://snomed.info/sct#183515008 ^designation[0].value = "Entlassung zu weiterbehandelnden Arzt"
