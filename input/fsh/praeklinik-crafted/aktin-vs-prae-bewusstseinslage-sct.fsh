// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_bewusstseinslage_sct
Id: aktin-vs-prae-bewusstseinslage-sct
Title: "Bewusstseinslage (SNOMED CT)"
Description: "SNOMED-CT-Codes für Bewusstseinslage in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-bewusstseinslage."
* insert AKTIN_CS_VS_Version
* insert Publisher
* insert SNOMEDCopyrightForVS
* ^status = #draft
* ^experimental = false
* $SCT#17971005 "Sedated"
* $SCT#248234008 "Mentally alert"
* $SCT#248234008 ^designation[0].language = #de-DE
* $SCT#248234008 ^designation[0].value = "wach"
* $SCT#300202002 "Responds to voice"
* $SCT#300202002 ^designation[0].language = #de-DE
* $SCT#300202002 ^designation[0].value = "reagiert auf Ansprache"
* $SCT#450847001 "Responds to pain"
* $SCT#450847001 ^designation[0].language = #de-DE
* $SCT#450847001 ^designation[0].value = "reagiert auf Schmerzreiz"
* $SCT#418107008 "Unconscious"
* $SCT#418107008 ^designation[0].language = #de-DE
* $SCT#418107008 ^designation[0].value = "bewusstlos"
* $SCT#74964007 "Other"
* $SCT#74964007 ^designation[0].language = #de-DE
* $SCT#74964007 ^designation[0].value = "Sonstige"
