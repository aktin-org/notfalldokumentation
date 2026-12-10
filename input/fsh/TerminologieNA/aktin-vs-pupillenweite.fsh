ValueSet: AKTIN_VS_pupillenweite
Id: aktin-vs-pupillenweite
Title: "Pupillenweite"
Description: "Pupillenweite nach der Konzeptliste der Datenelemente 18 und 20018"
* insert Meta
* insert AKTIN_CS_VS_Version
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
* $SCT#37125009 "Dilated pupil (finding)"
* $SCT#420335002 "Medium size pupil (finding)"
* $SCT#301939004 "Constricted pupil (finding)"
