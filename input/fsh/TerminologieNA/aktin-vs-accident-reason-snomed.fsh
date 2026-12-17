// Aus input/resources/aktin-vs-accident-reason-snomed.json nach FSH übertragen
ValueSet: Accident_reason_snomed
Id: aktin-vs-accident-reason-snomed
Title: "Unfallursache (Notaufnahme)"
Description: "Unfallursache als Absicht hinter der Verletzung. Seit der Version vom 16.12.2026 mit den Antwortcodes von LOINC 11375-3 „Injury intent“. Die Id enthält aus historischen Gründen „snomed“."
* ^meta.profile[0] = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^extension[0].url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension[0].valuePeriod.start = "2024-02-14T13:19:28+02:00"
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-accident-reason-snomed"
* ^identifier[0].use = #official
* ^identifier[0].system = "urn:ietf:rfc:3986"
* ^identifier[0].value = "urn:oid:1.2.276.0.76.3.1.195.11.6"
// Neue Version zum 16.12.2026: Antwortcodes von LOINC 11375-3 statt 418019003, 68023007 (eine Todesart) und des Platzhalters SCTPOCC-52684005 (NOTD-26).
// Die Version 2024-02-14T13:19:28 bleibt in ART-DECOR für das CDA-Template Unfallursache/-kinetik in der Version vom 13.08.2024 gültig.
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
* ^copyright = "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO)."

* http://loinc.org#LA14094-9 "Unintentional"
* http://loinc.org#LA14094-9 ^designation[0].language = #de-DE
* http://loinc.org#LA14094-9 ^designation[0].value = "Unfall"
* http://loinc.org#LA14096-4 "Intentional self-inflicted suspected"
* http://loinc.org#LA14096-4 ^designation[0].language = #de-DE
* http://loinc.org#LA14096-4 ^designation[0].value = "Verdacht auf Suizid"
* http://loinc.org#LA14098-0 "Assault suspected"
* http://loinc.org#LA14098-0 ^designation[0].language = #de-DE
* http://loinc.org#LA14098-0 ^designation[0].value = "Verdacht auf Gewaltverbrechen"
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "andere"
