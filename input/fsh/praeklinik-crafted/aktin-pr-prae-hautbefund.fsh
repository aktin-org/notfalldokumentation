// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_hautbefund
Parent: Observation
Id: aktin-pr-prae-hautbefund
Title: "Hautbefund (Präklinik)"
Description: "Hautbefund im Erstbefund"
* . ^comment = "Abbildung: Hautbefunde (5090). Die ConceptMap aktin-cm-prae-hautbefund übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen. Das Feld ist mehrfach belegbar: Je Ausprägung entsteht eine eigene Observation."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 106076001, [[Skin finding]], [[Hautbefund]] )
* insert PraeCodeLOINCZusatz ( 8709-8, [[Physical findings of Skin]] )
* insert PraeKodierterWert ( aktin-vs-prae-hautbefund-sct )
