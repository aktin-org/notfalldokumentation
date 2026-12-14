// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_blutzucker
Parent: Observation
Id: aktin-pr-prae-blutzucker
Title: "Blutzucker (Präklinik)"
Description: "Blutzuckermessung im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: Blutzuckerwert1 (5086) mit BlutzuckerEinheit (5087: 01 = mg/dL, 02 = mmol/L). Sonderwerte: -1 nicht gemessen = dataAbsentReason not-performed, 999 nicht messbar = dataAbsentReason unknown, 997 low = interpretation < (unterhalb des Messbereichs) und 998 high = interpretation > (oberhalb des Messbereichs), jeweils ohne Wert und mit dataAbsentReason unknown."
* insert PraeBefund ( laboratory, Laboratory )
* insert PraeCodeSCT ( 434912009, [[Blood glucose concentration]], [[Blutzucker]] )
* value[x] MS
* value[x] only Quantity
* valueQuantity.value 1..1 MS
* valueQuantity.system 1..1 MS
* valueQuantity.system = $UCUM
* valueQuantity.code 1..1 MS
* valueQuantity.code from AKTIN_VS_prae_blutzucker_einheit (required)
* valueQuantity.code ^short = "mg/dL | mmol/L"
* interpretation MS
* interpretation ^short = "< unterhalb des Messbereichs (low), > oberhalb des Messbereichs (high)"
