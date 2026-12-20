// Aus input/resources/aktin-vs-aufenthaltsorte.json nach FSH übertragen
ValueSet: Aufenthaltsorte
Id: aktin-vs-aufenthaltsorte
Title: "Aufenthaltsorte"
Description: "Aufenthaltsorte"
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-09-16T15:21:34+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-aufenthaltsorte"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.5.11.28"
* ^version = "2024-09-16T15:21:34"
* ^status = #draft
* ^experimental = false
* ^date = "2025-08-08T16:16:05+02:00"
* ^publisher = "AKTIN e. V."
* ^contact[0].name = "AKTIN e. V."
* ^contact[0].telecom[0].system = #phone
* ^contact[0].telecom[0].value = "Tel. +49 391 67 28186"
* ^contact[0].telecom[1].system = #email
* ^contact[0].telecom[1].value = "office@aktin.org"
* ^immutable = false
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO). Implementers of these artefacts must have the appropriate SNOMED CT Affiliate license - for more information contact http://www.snomed.org/snomed-ct/getsnomed-ct or info@snomed.org."

* http://snomed.info/sct#224884006 "Location within hospital premises (environment)"
* http://snomed.info/sct#224884006 ^designation[0].language = #de-DE
* http://snomed.info/sct#224884006 ^designation[0].value = "Krankenhausanteil"
* http://snomed.info/sct#224890005 "Hospital reception area (environment)"
* http://snomed.info/sct#224890005 ^designation[0].language = #de-DE
* http://snomed.info/sct#224890005 ^designation[0].value = "Tresen"
* http://snomed.info/sct#225741006 "Resuscitation room (environment)"
* http://snomed.info/sct#225741006 ^designation[0].language = #de-DE
* http://snomed.info/sct#225741006 ^designation[0].value = "Schockraum"
* http://snomed.info/sct#224886008 "Treatment room (environment)"
* http://snomed.info/sct#224886008 ^designation[0].language = #de-DE
// Korrigiert am 20.12.2026: 224886008 steht im Datensatz für „Behandlungsplatz ohne Monitoring“, der bisherige deutsche Anzeigename war vertauscht.
* http://snomed.info/sct#224886008 ^designation[0].value = "Behandlungsplatz ohne Monitoring"
// Technische Korrektur 20.12.2026: Der postkoordinierte Ausdruck 224886008:116682006=706643005 stand hier direkt als SNOMED-CT-Code.
// Er ist durch SCTPOCC-706643005 aus aktin-cs-snomed-postcoordinations ersetzt (am Ende dieser Datei). In ART-DECOR bleibt er als veraltet (type="D") im Value Set.
* http://snomed.info/sct#224887004 "Hospital waiting room (environment)"
* http://snomed.info/sct#224887004 ^designation[0].language = #de-DE
* http://snomed.info/sct#224887004 ^designation[0].value = "Wartefläche"
* http://snomed.info/sct#225746001 "Ward (environment)"
* http://snomed.info/sct#225746001 ^designation[0].language = #de-DE
* http://snomed.info/sct#225746001 ^designation[0].value = "Aufnahmestation"
* http://snomed.info/sct#224880002 "Location within general practice premises (environment)"
* http://snomed.info/sct#224880002 ^designation[0].language = #de-DE
* http://snomed.info/sct#224880002 ^designation[0].value = "Vertragsärztlicher Anteil"
* http://snomed.info/sct#288569007 "General practice reception area (environment)"
* http://snomed.info/sct#288569007 ^designation[0].language = #de-DE
* http://snomed.info/sct#288569007 ^designation[0].value = "Tresen (Praxis)"
* http://snomed.info/sct#288570008 "General practice waiting room (environment)"
* http://snomed.info/sct#288570008 ^designation[0].language = #de-DE
* http://snomed.info/sct#288570008 ^designation[0].value = "Wartefläche"
* http://snomed.info/sct#288567009 "General practice treatment room (environment)"
* http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations#SCTPOCC-706643005 "Behandlungsplatz mit Monitoring"
