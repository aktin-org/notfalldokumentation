// Aus input/resources/aktin-vs-fahrzeug-des-verunfallten.json nach FSH übertragen
ValueSet: Fahrzeug_des_verunfallten
Id: aktin-vs-fahrzeug-des-verunfallten
Title: "Fahrzeug des Verunfallten"
Description: "Fahrzeug des Verunfallten"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-06-26T13:29:30+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-fahrzeug-des-verunfallten"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.8"
// 16.12.2026: NullFlavor OTH durch SNOMED CT 74964007 ersetzt, wie im ValueSet in ART-DECOR schon geführt (NOTD-13). Die Version bleibt deshalb unverändert.
* ^version = "2024-06-26T13:29:30"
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

* http://hl7.org/fhir/sid/icd-10#V09.3 "Pedestrian injured in unspecified traffic accident"
* http://hl7.org/fhir/sid/icd-10#V09.3 ^designation[0].language = #de-DE
* http://hl7.org/fhir/sid/icd-10#V09.3 ^designation[0].value = "kein Fahrzeug - als Fußgänger angefahren"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "Andere"
* http://snomed.info/sct#71783008 "Automobile, device (physical object)"
* http://snomed.info/sct#71783008 ^designation[0].language = #de-DE
* http://snomed.info/sct#71783008 ^designation[0].value = "PKW"
* http://snomed.info/sct#12247004 "Truck, device (physical object)"
* http://snomed.info/sct#12247004 ^designation[0].language = #de-DE
* http://snomed.info/sct#12247004 ^designation[0].value = "LKW"
* http://snomed.info/sct#22674006 "Motor bus, device (physical object)"
* http://snomed.info/sct#22674006 ^designation[0].language = #de-DE
* http://snomed.info/sct#22674006 ^designation[0].value = "Bus"
* http://snomed.info/sct#90748009 "Motorcycle, device (physical object)"
* http://snomed.info/sct#90748009 ^designation[0].language = #de-DE
* http://snomed.info/sct#90748009 ^designation[0].value = "Motorrad"
* http://snomed.info/sct#303973000 "Agricultural vehicle (physical object)"
* http://snomed.info/sct#303973000 ^designation[0].language = #de-DE
* http://snomed.info/sct#303973000 ^designation[0].value = "Traktor"
* http://snomed.info/sct#31493009 "Pedal cycle, device (physical object)"
* http://snomed.info/sct#31493009 ^designation[0].language = #de-DE
* http://snomed.info/sct#31493009 ^designation[0].value = "Fahrrad"
* http://snomed.info/sct#705415002 "Assistive cycle (physical object)"
* http://snomed.info/sct#705415002 ^designation[0].language = #de-DE
* http://snomed.info/sct#705415002 ^designation[0].value = "unterstütztes Fahrrad"
* http://snomed.info/sct#465073007 "Assistive scooter, electric-motor-driven (physical object)"
* http://snomed.info/sct#465073007 ^designation[0].language = #de-DE
* http://snomed.info/sct#465073007 ^designation[0].value = "E-Scooter"
* http://snomed.info/sct#38548008 "Streetcar, device (physical object)"
* http://snomed.info/sct#38548008 ^designation[0].language = #de-DE
* http://snomed.info/sct#38548008 ^designation[0].value = "Straßenbahn"
* http://snomed.info/sct#62193008 "Railway train, device (physical object)"
* http://snomed.info/sct#62193008 ^designation[0].language = #de-DE
* http://snomed.info/sct#62193008 ^designation[0].value = "Zug"
// Korrektur: 62193008 stand im JSON doppelt, zweiter Eintrag entfernt
* http://snomed.info/sct#21753002 "Aircraft, device (physical object)"
* http://snomed.info/sct#21753002 ^designation[0].language = #de-DE
* http://snomed.info/sct#21753002 ^designation[0].value = "Flugzeug"
* http://snomed.info/sct#12561005 "Watercraft, device (physical object)"
* http://snomed.info/sct#12561005 ^designation[0].language = #de-DE
* http://snomed.info/sct#12561005 ^designation[0].value = "Schiff"
