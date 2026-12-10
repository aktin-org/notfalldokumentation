// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Fachliche Prüfung der Zuordnungen steht aus.
CodeSystem: AKTIN_CS_prae_beobachtung
Id: aktin-cs-prae-beobachtung
Title: "Beobachtungen Präklinik ohne Standardcode"
Description: "Vorläufige Codes für Beobachtungen der Präklinik, für die noch kein geprüfter SNOMED-CT- oder LOINC-Code festgelegt ist. Die Codes werden ersetzt, sobald ein Standardcode bestimmt ist."
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-beobachtung"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #schmerz-tolerabel "Schmerz tolerabel" "Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel"
* #qsofa "qSOFA-Score" "quick Sequential Organ Failure Assessment, Wertebereich 0 bis 3"
* #news2 "NEWS2-Score" "National Early Warning Score 2, Wertebereich 0 bis 20"
