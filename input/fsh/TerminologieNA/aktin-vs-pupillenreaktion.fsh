ValueSet: AKTIN_VS_pupillenreaktion
Id: aktin-vs-pupillenreaktion
Title: "Pupillenreaktion"
Description: "Direkte Lichtreaktion der Pupille nach der Konzeptliste der Datenelemente 19 und 20019, mit den LOINC-Antwortcodes der MII"
* insert Meta
// Neue Version zum 18.12.2026: LOINC-Antwortcodes der MII ergänzt, „Unbekannt“ (UNK) ist kein Antwortwert, sondern dataAbsentReason.
// Die Version 2015-11-17 bleibt in ART-DECOR für die CDA-Templates gültig, die sie statisch binden.
* ^version = "2026-12-18T00:00:00"
* ^date = "2026-12-18"
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenreaktion"
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.50"
* ^status = #draft
* ^experimental = false
* ^copyright = "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc."

* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#B "prompt"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#D "träge"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#A "keine"
// LOINC-Antwortcodes seit 15.12.2026, wie im MII-Profil zur direkten Lichtreaktion (zuvor SNOMED CT 301949001, 301948009, 13353005)
* $LOINC#LA25441-9 "Reactive to light"
* $LOINC#LA25441-9 ^designation[0].language = #de-DE
* $LOINC#LA25441-9 ^designation[0].value = "prompt"
* $LOINC#LA24899-9 "Sluggishly reactive to light"
* $LOINC#LA24899-9 ^designation[0].language = #de-DE
* $LOINC#LA24899-9 ^designation[0].value = "träge"
* $LOINC#LA25442-7 "Not reactive to light"
* $LOINC#LA25442-7 ^designation[0].language = #de-DE
* $LOINC#LA25442-7 ^designation[0].value = "keine"
