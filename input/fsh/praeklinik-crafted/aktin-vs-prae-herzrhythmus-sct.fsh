// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_herzrhythmus_sct
Id: aktin-vs-prae-herzrhythmus-sct
Title: "Regelmäßigkeit des Herzrhythmus (SNOMED CT)"
Description: "SNOMED-CT-Codes für Regelmäßigkeit des Herzrhythmus in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-herzrhythmus."
* insert AKTIN_CS_VS_Version
* insert Publisher
* insert SNOMEDCopyrightForVS
* ^status = #draft
* ^experimental = false
* $SCT#4251000202104 "Regular heart rhythm"
* $SCT#4251000202104 ^designation[0].language = #de-DE
* $SCT#4251000202104 ^designation[0].value = "Ja"
* $SCT#361137007 "Irregular heart beat"
* $SCT#361137007 ^designation[0].language = #de-DE
* $SCT#361137007 ^designation[0].value = "Nein"
