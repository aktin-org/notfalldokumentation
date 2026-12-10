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
* ^version = "2024-08-08T20:33:01"
* ^status = #draft
* ^experimental = false
* ^date = "2024-08-08T20:46:21+02:00"
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org."

* http://hl7.org/fhir/sid/icd-10#V49 "Car occupant injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V69 "Occupant of heavy transport vehicle injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V79 "Bus occupant injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#X59.9 "Exposure to unspecified factor causing other and unspecified injury"
* http://hl7.org/fhir/sid/icd-10#W20 "Struck by thrown, projected or falling object"
* http://hl7.org/fhir/sid/icd-10#Y00 "Assault by blunt object"
* http://hl7.org/fhir/sid/icd-10#X96 "Assault by explosive material"
* http://hl7.org/fhir/sid/icd-10#X99 "Assault by sharp object"
* http://hl7.org/fhir/sid/icd-10#X93 "Assault by handgun discharge"
* http://hl7.org/fhir/sid/icd-10#V99 "Unspecified transport accident"
* http://hl7.org/fhir/sid/icd-10#V09 "Pedestrian injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V29.91 "Electric (assisted) bicycle rider (driver) (passenger) injured in unspecified traffic accident"
* http://hl7.org/fhir/sid/icd-10#V19 "Pedal cycle rider injured in other and unspecified transport accidents"
* http://hl7.org/fhir/sid/icd-10#V29.99 "Rider (driver) (passenger) of other motorcycle injured in unspecified traffic accident"
* http://loinc.org#LA28130-5 "Height range of fall - Greater than 3 meters"
* http://loinc.org#LA28131-3 "Height range of fall - Less than 3 meters"
* http://snomed.info/sct#33036003 "Fall on same level (event)"
* http://snomed.info/sct#1264045009 "Electric scooter accident (event)"
