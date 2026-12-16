ValueSet: AKTIN_VS_cedis30
Id: aktin-vs-cedis30
Title: "CEDIS Presenting Complaint List 3.0"
Description: "CEDIS Presenting Complaint List 3.0"
* insert Meta
* insert Publisher
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.61"
* ^meta.profile = $shareablevalueset
* ^experimental = false
* ^version = "2026-12-16T00:00:00"
* ^copyright = "This artefact includes content from SNOMED Clinical Terms® (SNOMED CT®) which is copyright of the International Health Terminology Standards Development Organisation (IHTSDO)."

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-cedis30
// Neue Version zum 16.12.2026: Sonstiges als SNOMED CT 74964007 statt NullFlavor OTH. „Unbekannt“ (bisher UNK) ist kein Antwortwert,
// es steht im Profil Beschwerden bei Vorstellung als data-absent-reason (NOTD-13).
// Die Version 2016-02-21 bleibt in ART-DECOR für die CDA-Templates gültig, die sie statisch binden.
* http://snomed.info/sct#74964007 "Other (qualifier value)"
* http://snomed.info/sct#74964007 ^designation[0].language = #de-DE
* http://snomed.info/sct#74964007 ^designation[0].value = "Sonstiges"