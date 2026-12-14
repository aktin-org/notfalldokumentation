// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_ekg_befund
Parent: Observation
Id: aktin-pr-prae-ekg-befund
Title: "EKG-Befund (Präklinik)"
Description: "EKG-Befund im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: EKGBefund1 (5079). Die ConceptMap aktin-cm-prae-ekg-befund übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen. Das Feld ist mehrfach belegbar: Je Ausprägung entsteht eine eigene Observation."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 271921002, [[Electrocardiogram finding]], [[EKG-Befund]] )
* insert PraeCodeLOINCZusatz ( 8601-7, [[EKG impression]] )
* insert PraeKodierterWert ( aktin-vs-prae-ekg-befund-sct )
