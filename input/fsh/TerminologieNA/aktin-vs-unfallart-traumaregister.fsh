// Aus input/resources/aktin-vs-unfallart-traumaregister.json nach FSH übertragen
ValueSet: Unfallart_traumaregister
Id: aktin-vs-unfallart-traumaregister
Title: "Unfallart Traumaregister"
Description: "Unfallart Traumaregister"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-08-08T20:33:01+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-unfallart-traumaregister"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.18"
// Neue Version zum 16.12.2026: V29.91 und V29.99 durch SNOMED CT ersetzt. Die Version 2024-08-08T20:33:01 bleibt in ART-DECOR für das CDA der Transitionsversion gültig.
* ^version = "2026-12-16T00:00:00"
* ^status = #draft
* ^experimental = false
* ^date = "2026-12-16"
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org."

* http://hl7.org/fhir/sid/icd-10#V49 "Car occupant injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V49 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V49 ^designation[0].value = "Verkehr - PKW-Insasse"
* http://hl7.org/fhir/sid/icd-10#V69 "Occupant of heavy transport vehicle injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V69 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V69 ^designation[0].value = "Verkehr - LKW-Insasse"
* http://hl7.org/fhir/sid/icd-10#V79 "Bus occupant injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V79 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V79 ^designation[0].value = "Verkehr - Bus-Insasse"
* http://hl7.org/fhir/sid/icd-10#X59.9 "Exposure to unspecified factor causing other and unspecified injury"
* http://hl7.org/fhir/sid/icd-10#X59.9 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#X59.9 ^designation[0].value = "Sonstige - andere Unfallarten"
* http://hl7.org/fhir/sid/icd-10#W20 "Struck by thrown, projected or falling object"
* http://hl7.org/fhir/sid/icd-10#W20 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#W20 ^designation[0].value = "Sonstige - Verschüttung"
* http://hl7.org/fhir/sid/icd-10#Y00 "Assault by blunt object"
* http://hl7.org/fhir/sid/icd-10#Y00 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#Y00 ^designation[0].value = "Sonstige - Schlagverletzung"
* http://hl7.org/fhir/sid/icd-10#X96 "Assault by explosive material"
* http://hl7.org/fhir/sid/icd-10#X96 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#X96 ^designation[0].value = "Sonstige - Explosion/Verpuffung"
* http://hl7.org/fhir/sid/icd-10#X99 "Assault by sharp object"
* http://hl7.org/fhir/sid/icd-10#X99 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#X99 ^designation[0].value = "Sonstige - Stichverletzung"
* http://hl7.org/fhir/sid/icd-10#X93 "Assault by handgun discharge"
* http://hl7.org/fhir/sid/icd-10#X93 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#X93 ^designation[0].value = "Sonstige - Schussverletzung"
* http://hl7.org/fhir/sid/icd-10#V99 "Unspecified transport accident"
* http://hl7.org/fhir/sid/icd-10#V99 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V99 ^designation[0].value = "Verkehr - Sonstiger Verkehrsunfall"
* http://hl7.org/fhir/sid/icd-10#V09 "Pedestrian injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V09 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V09 ^designation[0].value = "Verkehr - Fußgänger angefahren"
* http://hl7.org/fhir/sid/icd-10#V19 "Pedal cycle rider injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V19 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V19 ^designation[0].value = "Verkehr – Fahrrad"
* http://loinc.org#LA28130-5 "Height range of fall - Greater than 3 meters"
* http://loinc.org#LA28130-5 ^designation[0].language = #de-DE
* http://loinc.org#LA28130-5 ^designation[0].value = "Sturz - Sturz mit Fallhöhe >= 3m"
* http://loinc.org#LA28131-3 "Height range of fall - Less than 3 meters"
* http://loinc.org#LA28131-3 ^designation[0].language = #de-DE
* http://loinc.org#LA28131-3 ^designation[0].value = "Sturz - Sturz mit Fallhöhe < 3m"
* http://snomed.info/sct#33036003 "Fall on same level (event)"
* http://snomed.info/sct#33036003 ^designation[0].language = #de-DE
* http://snomed.info/sct#33036003 ^designation[0].value = "Sturz - ebenerdiger Sturz"
* http://snomed.info/sct#1264045009 "Electric scooter accident (event)"
* http://snomed.info/sct#1264045009 ^designation[0].language = #de-DE
* http://snomed.info/sct#1264045009 ^designation[0].value = "Verkehr - E-Scooter"
// Seit 16.12.2026 statt der Codes V29.91 und V29.99 aus der US-Fassung ICD-10-CM, die es in der ICD-10 der WHO nicht gibt
* http://snomed.info/sct#1395876000 "Electric bicycle accident (event)"
* http://snomed.info/sct#1395876000 ^designation[0].language = #de-DE
* http://snomed.info/sct#1395876000 ^designation[0].value = "Verkehr – unterstütztes Fahrrad"
* http://snomed.info/sct#297186008 "Motorcycle accident (event)"
* http://snomed.info/sct#297186008 ^designation[0].language = #de-DE
* http://snomed.info/sct#297186008 ^designation[0].value = "Verkehr – Motorradfahrer/-sozius"
