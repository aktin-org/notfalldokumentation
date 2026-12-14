// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_spo2_raumluft
Parent: Observation
Id: aktin-pr-prae-spo2-raumluft
Title: "SpO₂ bei Raumluft gemessen (Präklinik)"
Description: "Angabe, ob die Sauerstoffsättigung bei Raumluft oder unter Sauerstoffgabe gemessen wurde"
* . ^comment = "Abbildung: SauerstoffsaettigungRaumluft1 (5112): Ja = true (bei Raumluft gemessen), Nein = false (unter Sauerstoffgabe gemessen), leer = keine Observation. Die Sauerstoffsättigung selbst folgt dem Profil aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung. Beide Observations tragen denselben Befundzeitpunkt und denselben Zeitpunkt."
* insert PraeBefund ( exam, Exam )
* insert PraeCodeSCT ( 722742002, [[Breathing room air]], [[SpO₂ bei Raumluft gemessen]] )
* value[x] MS
* value[x] only boolean
