// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_extremitaetenbewegung
Parent: Observation
Id: aktin-pr-prae-extremitaetenbewegung
Title: "Kraft der Extremität (Präklinik)"
Description: "Kraft der Extremitätenbewegung je Extremität im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: ExtremitaetenbewegungArmRechts1 (5103), ArmLinks1 (5104), BeinRechts1 (5105), BeinLinks1 (5106). Je Extremität eine Observation, die Extremität steht in bodySite. Die ConceptMap aktin-cm-prae-extremitaetenbewegung übersetzt die Codes der Spezifikation in SNOMED CT und die Sonderwerte in dataAbsentReason. Der ursprüngliche Code der Spezifikation DARF als zusätzliches Coding im Wert stehen."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 271708004, [[Finding of power of skeletal muscle]], [[Kraft der Extremität]] )
* insert PraeKodierterWert ( aktin-vs-prae-extremitaetenbewegung-sct )
* bodySite 1..1 MS
* bodySite from AKTIN_VS_prae_extremitaet (required)
* bodySite ^short = "Arm rechts: 6921000, Arm links: 80768000, Bein rechts: 62175007, Bein links: 32153003"
