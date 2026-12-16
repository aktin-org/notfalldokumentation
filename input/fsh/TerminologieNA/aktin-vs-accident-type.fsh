// Aus input/resources/aktin-vs-accident-type.json nach FSH übertragen
ValueSet: Accident_type
Id: aktin-vs-accident-type
Title: "Unfallkinetik"
Description: "Unfallkinetik"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T12:41:43+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-accident-type"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.5"
// 16.12.2026: NullFlavor OTH durch SNOMED CT 74964007 ersetzt, wie im ValueSet in ART-DECOR schon geführt (NOTD-13). Die Version bleibt deshalb unverändert.
* ^version = "2024-02-14T12:41:43"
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
* http://snomed.info/sct#74964007 ^designation[0].value = "Andere"
* http://loinc.org#LA28131-3 "Height range of fall - Less than 3 meters"
* http://loinc.org#LA28131-3 ^designation[0].language = #de-DE
* http://loinc.org#LA28131-3 ^designation[0].value = "Sturz mit Fallhöhe < 3 m"
* http://loinc.org#LA28130-5 "Height range of fall - Greater than 3 meters"
* http://loinc.org#LA28130-5 ^designation[0].language = #de-DE
* http://loinc.org#LA28130-5 ^designation[0].value = "Sturz mit Fallhöhe >= 3 m"
* http://snomed.info/sct#33036003 "Fall on same level (event)"
* http://snomed.info/sct#33036003 ^designation[0].language = #de-DE
* http://snomed.info/sct#33036003 ^designation[0].value = "Ebenerdiger Sturz"
* http://snomed.info/sct#269796009 "Shotgun accident (event)"
* http://snomed.info/sct#269796009 ^designation[0].language = #de-DE
* http://snomed.info/sct#269796009 ^designation[0].value = "Schuss"
* http://snomed.info/sct#274923000 "Accident caused by edge tool (event)"
* http://snomed.info/sct#274923000 ^designation[0].language = #de-DE
* http://snomed.info/sct#274923000 ^designation[0].value = "Stich"
* http://snomed.info/sct#429061003 "Injury due to impact of moving subject with the stationary object (disorder)"
* http://snomed.info/sct#429061003 ^designation[0].language = #de-DE
* http://snomed.info/sct#429061003 ^designation[0].value = "Fahrzeug gegen (fest)stehendes Objekt"
* http://snomed.info/sct#39826003 "Struck by explosion (event)"
* http://snomed.info/sct#39826003 ^designation[0].language = #de-DE
* http://snomed.info/sct#39826003 ^designation[0].value = "Explosion"
* http://snomed.info/sct#33980000 "Deflagration (physical force)"
* http://snomed.info/sct#33980000 ^designation[0].language = #de-DE
* http://snomed.info/sct#33980000 ^designation[0].value = "Verpuffung"
* http://snomed.info/sct#219236005 "Assault by striking with blunt object (event)"
* http://snomed.info/sct#219236005 ^designation[0].language = #de-DE
* http://snomed.info/sct#219236005 ^designation[0].value = "Schlag"
* http://snomed.info/sct#242984003 "Injury of unknown intent due to impact with moving vehicle (disorder)"
* http://snomed.info/sct#242984003 ^designation[0].language = #de-DE
* http://snomed.info/sct#242984003 ^designation[0].value = "Fahrzeug gegen sich bewegendes Objekt"
* http://snomed.info/sct#242023009 "Asphyxia by burial under powder or solid matter (event)"
* http://snomed.info/sct#242023009 ^designation[0].language = #de-DE
* http://snomed.info/sct#242023009 ^designation[0].value = "Verschüttung"
* http://snomed.info/sct#242559006 "Accident caused by surface earth or water movement (event)"
* http://snomed.info/sct#242559006 ^designation[0].language = #de-DE
* http://snomed.info/sct#242559006 ^designation[0].value = "Lawine"
