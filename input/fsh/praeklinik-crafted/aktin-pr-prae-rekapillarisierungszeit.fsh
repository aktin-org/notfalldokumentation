// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_rekapillarisierungszeit
Parent: Observation
Id: aktin-pr-prae-rekapillarisierungszeit
Title: "Rekapillarisierungszeit (Präklinik)"
Description: "Rekapillarisierungszeit in Sekunden im Erstbefund"
* . ^comment = "Abbildung: Rekapillarisierungszeit (5083). Sonderwerte der Spezifikation (nicht gemessen, nicht messbar) löst das FML-Mapping in dataAbsentReason auf (not-performed, unknown)."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 15527001, [[Capillary filling]], [[Rekapillarisierungszeit]] )
* value[x] MS
* value[x] only Quantity
* valueQuantity = $UCUM#s "s"
* valueQuantity.value 1..1 MS
* valueQuantity.value ^minValueDecimal = 1
* valueQuantity.value ^maxValueDecimal = 10
