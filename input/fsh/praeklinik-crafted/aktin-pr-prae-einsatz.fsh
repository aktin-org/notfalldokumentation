// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
// Der Einsatz gehört nicht zu den Elementen der Priorität 1. Das Profil ist als Bezugspunkt der Befunde nötig und deshalb bewusst knapp gehalten.
Profile: AKTIN_PR_prae_einsatz
Parent: Encounter
Id: aktin-pr-prae-einsatz
Title: "Notfalleinsatz (Präklinik)"
Description: "Notfalleinsatz des Rettungsdienstes als Bezugspunkt der präklinischen Befunde, Diagnosen und Medikationsgaben"
* . ^comment = "Vorläufiges Minimalprofil. Einsatzzeiten, Einsatzort, Rettungsmittel und Zielklinik folgen mit den späteren Prioritäten."
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* identifier MS
* identifier ^short = "Einsatznummer"
* episodeOfCare MS
* episodeOfCare only Reference(AKTIN_PR_notfallepisode)
* episodeOfCare ^short = "Notfallepisode, die den Einsatz mit dem Aufenthalt in der Notaufnahme verbindet"
* status MS
* class MS
* class = $v3-act-code#FLD "field"
* class ^short = "Kontakt außerhalb einer Einrichtung (Einsatzort)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* serviceProvider MS
* serviceProvider only Reference(AKTIN_PR_prae_standort)
* serviceProvider ^short = "Standort des dokumentierenden Rettungsmittels (Projekt-ID, Datenelement 5004)"
* period MS
* period ^short = "Einsatzzeitraum"
