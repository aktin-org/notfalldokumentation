// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_qsofa
Parent: Observation
Id: aktin-pr-prae-qsofa
Title: "qSOFA-Score (Präklinik)"
Description: "qSOFA-Score zu Beginn des Einsatzes"
* . ^comment = "Abbildung: qSOFA (5114), Wertebereich 0 bis 3. Code der Beobachtung ist LOINC 96791-9. Sonderwerte löst das FML-Mapping in dataAbsentReason auf."
* insert PraeBefund ( survey, Survey )
* insert PraeCodeLOINC ( 96791-9, [[Quick SOFA score]], [[qSOFA-Score]] )
* value[x] MS
* value[x] only integer
* valueInteger ^minValueInteger = 0
* valueInteger ^maxValueInteger = 3
