// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_psychischer_zustand
Parent: Observation
Id: aktin-pr-prae-psychischer-zustand
Title: "Psychischer Zustand (Präklinik)"
Description: "Psychischer Zustand im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: Psyche1 (5091). Die ConceptMap aktin-cm-prae-psychischer-zustand übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen. Das Feld ist mehrfach belegbar: Je Ausprägung entsteht eine eigene Observation."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 363870007, [[Mental state, behavior / psychosocial function observable]], [[Psychischer Zustand]] )
* insert PraeCodeLOINCZusatz ( 8693-4, [[Mental status]] )
* insert PraeKodierterWert ( aktin-vs-prae-psychischer-zustand-sct )
