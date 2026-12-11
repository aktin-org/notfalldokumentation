// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Fachliche Prüfung der Zuordnungen steht aus.
Profile: AKTIN_PR_prae_qsofa
Parent: Observation
Id: aktin-pr-prae-qsofa
Title: "qSOFA-Score (Präklinik)"
Description: "qSOFA-Score zu Beginn des Einsatzes"
* . ^comment = "Abbildung: qSOFA (5114), Wertebereich 0 bis 3. Für den Score ist noch kein geprüfter SNOMED-CT- oder LOINC-Code festgelegt, deshalb ein vorläufiger Code aus aktin-cs-prae-beobachtung. Sonderwerte löst das FML-Mapping in dataAbsentReason auf."
* insert PraeBefund ( survey, Survey )
* insert PraeCodeLokal ( qsofa, [[qSOFA-Score]] )
* value[x] MS
* value[x] only integer
* valueInteger ^minValueInteger = 0
* valueInteger ^maxValueInteger = 3
