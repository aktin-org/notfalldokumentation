// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_extremitaetenbewegung_sct
Id: aktin-vs-prae-extremitaetenbewegung-sct
Title: "Extremitätenbewegung (SNOMED CT)"
Description: "SNOMED-CT-Codes für Extremitätenbewegung in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-extremitaetenbewegung."
* insert AKTIN_CS_VS_Version
* insert Publisher
* insert SNOMEDCopyrightForVS
* ^status = #draft
* ^experimental = false
* $SCT#249949001 "No active muscle contraction"
* $SCT#26544005 "Muscle weakness"
* $SCT#26544005 ^designation[0].language = #de-DE
* $SCT#26544005 ^designation[0].value = "kein Anheben"
* $SCT#428334004 "Pronator drift"
