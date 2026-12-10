ValueSet: AKTIN_VS_pupillenreaktion
Id: aktin-vs-pupillenreaktion
Title: "Pupillenreaktion"
Description: "Pupillenreaktion nach der Konzeptliste der Datenelemente 19 und 20019"
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenreaktion"
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.11.50"
* ^status = #draft
* ^experimental = false
* insert SNOMEDCopyrightForVS

* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#B "prompt"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#D "träge"
* http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenreaktion#A "keine"
* $SCT#301949001 "Brisk pupil near reaction (finding)"
* $SCT#301948009 "Delayed pupil near reaction (finding)"
* $SCT#13353005 "Absent pupil reaction (finding)"
