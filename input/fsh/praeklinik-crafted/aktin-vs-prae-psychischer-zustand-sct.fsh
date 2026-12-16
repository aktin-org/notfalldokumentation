// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_psychischer_zustand_sct
Id: aktin-vs-prae-psychischer-zustand-sct
Title: "Psychischer Zustand (SNOMED CT)"
Description: "SNOMED-CT-Codes für Psychischer Zustand in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-psychischer-zustand."
* insert AKTIN_CS_VS_Version
* insert Publisher
* insert SNOMEDCopyrightForVS
* ^status = #draft
* ^experimental = false
* $SCT#281900007 "No abnormality detected"
* $SCT#61372001 "Aggressive behavior"
* $SCT#61372001 ^designation[0].language = #de-DE
* $SCT#61372001 ^designation[0].value = "aggressiv"
* $SCT#366979004 "Depressed mood"
* $SCT#366979004 ^designation[0].language = #de-DE
* $SCT#366979004 ^designation[0].value = "depressiv"
* $SCT#2073000 "Delusion"
* $SCT#2073000 ^designation[0].language = #de-DE
* $SCT#2073000 ^designation[0].value = "wahnhaft"
* $SCT#286933003 "Confusional state"
* $SCT#286933003 ^designation[0].language = #de-DE
* $SCT#286933003 ^designation[0].value = "verwirrt"
* $SCT#398991009 "Motor retardation"
* $SCT#231494001 "Mania"
* $SCT#231494001 ^designation[0].language = #de-DE
* $SCT#231494001 ^designation[0].value = "manisch"
* $SCT#24199005 "Feeling agitated"
* $SCT#24199005 ^designation[0].language = #de-DE
* $SCT#24199005 ^designation[0].value = "erregt"
* $SCT#48694002 "Anxiety"
* $SCT#48694002 ^designation[0].language = #de-DE
* $SCT#48694002 ^designation[0].value = "ängstlich"
* $SCT#6471006 "Suicidal thoughts"
* $SCT#47295007 "Psychomotor agitation"
* $SCT#47295007 ^designation[0].language = #de-DE
* $SCT#47295007 ^designation[0].value = "motorisch unruhig"
* $SCT#74964007 "Other"
* $SCT#74964007 ^designation[0].language = #de-DE
* $SCT#74964007 ^designation[0].value = "Sonstige"
