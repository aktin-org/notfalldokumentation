ValueSet: AKTIN_VS_pupillenweite
Id: aktin-vs-pupillenweite
Title: "Pupillenweite"
Description: "Pupillenweite nach der Konzeptliste der Datenelemente 18 und 20018"
* insert Meta
// Neue Version zum 18.12.2026: SNOMED CT ergänzt, „Unbekannt“ (UNK) ist kein Antwortwert, sondern dataAbsentReason.
// Die Version 2015-11-17 bleibt in ART-DECOR für die CDA-Templates gültig, die sie statisch binden.
* ^version = "2026-12-18T00:00:00"
* ^date = "2026-12-18"
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite"
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.49"
* ^status = #draft
* ^experimental = false
* insert SNOMEDCopyrightForVS

* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite#D "weit"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite#M "mittel"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite#C "eng"
// "weit" seit 15.12.2026 als 188557000 "Large pupil" (zuvor das Kindkonzept 37125009 "Dilated pupil"):
// dieselbe Ebene unter 301938007 "Finding of size of pupil" wie "mittel" und "eng", wie in den Pupillenprofilen der MII.
* $SCT#188557000 "Large pupil (finding)"
* $SCT#188557000 ^designation[0].language = #de-DE
* $SCT#188557000 ^designation[0].value = "weit"
* $SCT#420335002 "Medium size pupil (finding)"
* $SCT#420335002 ^designation[0].language = #de-DE
* $SCT#420335002 ^designation[0].value = "mittel"
* $SCT#301939004 "Constricted pupil (finding)"
* $SCT#301939004 ^designation[0].language = #de-DE
* $SCT#301939004 ^designation[0].value = "eng"
