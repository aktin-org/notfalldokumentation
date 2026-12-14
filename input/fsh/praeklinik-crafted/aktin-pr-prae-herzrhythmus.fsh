// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_herzrhythmus
Parent: Observation
Id: aktin-pr-prae-herzrhythmus
Title: "Herzaktion rhythmisch (Präklinik)"
Description: "Regelmäßigkeit der Herzaktion im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: HerzfrequenzRhythmisch1 (5113): Ja = Regular heart rhythm, Nein = Irregular heart beat, leer = keine Observation. Die ConceptMap aktin-cm-prae-herzrhythmus übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 364074009, [[Regularity of heart rhythm]], [[Herzaktion rhythmisch]] )
* insert PraeCodeLOINCZusatz ( 88104-5, [[Rhythmic or arrhythmic heart rate]] )
* insert PraeKodierterWert ( aktin-vs-prae-herzrhythmus-sct )
