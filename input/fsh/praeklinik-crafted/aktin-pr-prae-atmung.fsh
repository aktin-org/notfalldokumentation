// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_atmung
Parent: Observation
Id: aktin-pr-prae-atmung
Title: "Atmung (klinisch) (Präklinik)"
Description: "Klinischer Befund der Atmung im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: Atmung1 (5089). Die ConceptMap aktin-cm-prae-atmung übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen. Das Feld ist mehrfach belegbar: Je Ausprägung entsteht eine eigene Observation."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 106048009, [[Respiratory finding]], [[Atmung (klinisch)]] )
* insert PraeCodeLOINCZusatz ( 11443-9, [[Physical findings of Respiratory system]] )
* insert PraeKodierterWert ( aktin-vs-prae-atmung-sct )
