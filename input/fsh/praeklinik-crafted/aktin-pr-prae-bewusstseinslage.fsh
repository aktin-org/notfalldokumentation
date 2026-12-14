// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_bewusstseinslage
Parent: Observation
Id: aktin-pr-prae-bewusstseinslage
Title: "Bewusstseinslage (Präklinik)"
Description: "Bewusstseinslage im Erstbefund oder Abschlussbefund des Notfalleinsatzes"
* . ^comment = "Abbildung: Bewusstsein1 (5075), Bewusstsein2. Die ConceptMap aktin-cm-prae-bewusstseinslage übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 6942003, [[Level of consciousness]], [[Bewusstseinslage]] )
* insert PraeCodeLOINCZusatz ( 67775-7, [[Level of responsiveness]] )
* insert PraeKodierterWert ( aktin-vs-prae-bewusstseinslage-sct )
