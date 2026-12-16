// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_ekg_befund_sct
Id: aktin-vs-prae-ekg-befund-sct
Title: "EKG-Befund (SNOMED CT)"
Description: "SNOMED-CT-Codes für EKG-Befund in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-ekg-befund."
* insert AKTIN_CS_VS_Version
* insert Publisher
* insert SNOMEDCopyrightForVS
* ^status = #draft
* ^experimental = false
* $SCT#64730000 "Normal sinus rhythm"
* $SCT#49436004 "Atrial fibrillation"
* $SCT#195042002 "Second degree atrioventricular block"
* $SCT#195042002 ^designation[0].language = #de-DE
* $SCT#195042002 ^designation[0].value = "AV-Block II"
* $SCT#27885002 "Complete atrioventricular block"
* $SCT#27885002 ^designation[0].language = #de-DE
* $SCT#27885002 ^designation[0].value = "AV-Block III"
* $SCT#6456007 "Supraventricular tachycardia"
* $SCT#1220643007 "Regular wide QRS complex tachycardia"
* $SCT#71908006 "Ventricular fibrillation"
* $SCT#71908006 ^designation[0].language = #de-DE
* $SCT#71908006 ^designation[0].value = "Kammerflimmern"
* $SCT#234172002 "Pulseless electrical activity"
* $SCT#234172002 ^designation[0].language = #de-DE
* $SCT#234172002 ^designation[0].value = "pulslose elektrische Aktivität"
* $SCT#397829000 "Asystole"
* $SCT#397829000 ^designation[0].language = #de-DE
* $SCT#397829000 ^designation[0].value = "Asystolie"
* $SCT#10370003 "Rhythm from artificial pacing"
* $SCT#10370003 ^designation[0].language = #de-DE
* $SCT#10370003 ^designation[0].value = "Schrittmacherrhythmus"
* $SCT#76388001 "ST segment elevation"
* $SCT#76388001 ^designation[0].language = #de-DE
* $SCT#76388001 ^designation[0].value = "signifikante ST-Hebungen"
* $SCT#6374002 "Bundle branch block"
* $SCT#6374002 ^designation[0].language = #de-DE
* $SCT#6374002 ^designation[0].value = "Schenkelblock"
* $SCT#74964007 "Other"
* $SCT#74964007 ^designation[0].language = #de-DE
* $SCT#74964007 ^designation[0].value = "Sonstige"
