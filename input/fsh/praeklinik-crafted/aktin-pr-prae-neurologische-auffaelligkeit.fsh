// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_neurologische_auffaelligkeit
Parent: Observation
Id: aktin-pr-prae-neurologische-auffaelligkeit
Title: "Neurologische Auffälligkeit (Präklinik)"
Description: "Akute neurologische Auffälligkeit (sNIHSS-EMS, BEFAST) im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: NeurologischeAuffaelligkeiten1 (5077), Freitext NeurologischeAuffaelligkeitenSonstige1 (5102) in valueCodeableConcept.text mit dem Code 74964007 Other. Die ConceptMap aktin-cm-prae-neurologische-auffaelligkeiten übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen. Das Feld ist mehrfach belegbar: Je Ausprägung entsteht eine eigene Observation."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 102957003, [[Neurological finding]], [[Neurologische Auffälligkeit]] )
* insert PraeKodierterWert ( aktin-vs-prae-neurologische-auffaelligkeiten-sct )
