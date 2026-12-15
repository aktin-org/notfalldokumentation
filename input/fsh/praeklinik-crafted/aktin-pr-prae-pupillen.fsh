// Präklinik Priorität 1: Pupillensymmetrie und Pupillenform.
// Vorbild sind die Pupillenprofile der MII (Modul Intensivmedizin), wie sie das Paket de.gematik.isik 6.0.0 führt.
// Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.

Profile: AKTIN_PR_prae_pupillensymmetrie
Parent: Observation
Id: aktin-pr-prae-pupillensymmetrie
Title: "Pupillensymmetrie (Präklinik)"
Description: "Seitenvergleich der Pupillen im Erstbefund des Notfalleinsatzes: Anisokorie"
* . ^comment = "Abbildung: Pupillenweite1 (5092), Wert „Anisokorie“. Eigenständiges Profil nach dem Vorbild des MII-Profils zur Pupillensymmetrie: Code der Beobachtung, Werteliste und Seitenangabe für beide Augen sind übernommen. Abweichung: Der Wert DARF neben dem SNOMED-CT-Code den Code der Spezifikation als weiteres Coding führen, und category trägt zusätzlich den Befundzeitpunkt. Das MII-Profil schließt beides aus."
* insert ProfileNachVorbild ( Observation, mii-pr-icu-untersuchung-pupillensymmetrie )
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 301942005, [[Finding of proportion of pupil (finding)]], [[Pupillensymmetrie]] )
* insert PraeKodierterWert ( $mii-vs-pupillensymmetrie )
* bodySite 1..1 MS
* bodySite = $SCT#67019001
* bodySite ^short = "beide Augen: 67019001"

Profile: AKTIN_PR_prae_pupillenform
Parent: Observation
Id: aktin-pr-prae-pupillenform
Title: "Pupillenform (Präklinik)"
Description: "Form der Pupille rechts oder links im Erstbefund des Notfalleinsatzes: entrundet"
* . ^comment = "Abbildung: PupillenweiteRechts1 (5107), PupillenweiteLinks1 (5108), Wert „entrundet“. Die Spezifikation führt die Entrundung in der Werteliste der Pupillenweite. Eigenständiges Profil nach dem Vorbild des MII-Profils zur Pupillenform: Code der Beobachtung, LOINC-Antwortcodes und Seitenangabe sind übernommen. Abweichung: Der Wert DARF neben dem LOINC-Code den Code der Spezifikation als weiteres Coding führen, und category trägt zusätzlich den Befundzeitpunkt. Das MII-Profil schließt beides aus."
* insert ProfileNachVorbild ( Observation, mii-pr-icu-untersuchung-pupillenform )
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 363954009, [[Pupil shape]], [[Pupillenform]] )
* insert PraeKodierterWert ( $mii-vs-pupillenform )
* bodySite 1..1 MS
* bodySite from $mii-vs-pupillen-bodysite (required)
* bodySite ^short = "rechts: 52378001, links: 16089004"
