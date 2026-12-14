// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_schmerz_tolerabel
Parent: Observation
Id: aktin-pr-prae-schmerz-tolerabel
Title: "Schmerz tolerabel (Präklinik)"
Description: "Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel"
* . ^comment = "Abbildung: Schmerzerleben (5085): 00 tolerabel = true, 01 nicht tolerabel = false. Für die Beobachtung ist noch kein SNOMED-CT- oder LOINC-Code festgelegt, deshalb ein AKTIN-Code aus aktin-cs-beobachtungen. Die Schmerzstärke selbst folgt dem Profil aktin-pr-vitalsigns-schmerz."
* insert PraeBefund ( survey, Survey )
* insert PraeCodeLokal ( schmerz-tolerabel, [[Schmerz tolerabel]] )
* value[x] MS
* value[x] only boolean
