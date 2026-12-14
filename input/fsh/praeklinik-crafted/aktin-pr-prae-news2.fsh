// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_news2
Parent: Observation
Id: aktin-pr-prae-news2
Title: "NEWS2-Score (Präklinik)"
Description: "NEWS2-Score zu Beginn des Einsatzes"
* . ^comment = "Abbildung: NEWS2Score (5115), Wertebereich 0 bis 20. Für den Score ist noch kein geprüfter Code für die Beobachtung festgelegt (SNOMED CT kennt 1287358002 National Early Warning Score nur als Skala), deshalb ein AKTIN-Code aus aktin-cs-beobachtungen. Sonderwerte löst das FML-Mapping in dataAbsentReason auf."
* insert PraeBefund ( survey, Survey )
* insert PraeCodeLokal ( news2, [[NEWS2-Score]] )
* value[x] MS
* value[x] only integer
* valueInteger ^minValueInteger = 0
* valueInteger ^maxValueInteger = 20
