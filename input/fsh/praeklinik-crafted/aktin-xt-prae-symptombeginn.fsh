// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Extension: AKTIN_XT_prae_symptombeginn_sicherheit
Id: aktin-xt-prae-symptombeginn-sicherheit
Title: "Symptombeginn gesichert oder geschätzt"
Description: "Gibt an, ob der Zeitpunkt des Symptombeginns gesichert oder geschätzt ist (SymptombeginnGesichert, 5041)."
Context: Condition
* insert Meta
* insert Version
* insert Publisher
* value[x] only Coding
* valueCoding 1..1
* valueCoding from aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt (required)

Extension: AKTIN_XT_prae_symptombeginn_vor_24h
Id: aktin-xt-prae-symptombeginn-vor-24h
Title: "Symptombeginn länger als 24 Stunden"
Description: "Gibt an, ob die Symptome länger als 24 Stunden bestehen: ja, nein oder unbekannt (SymptombeginnVor24h, 5039)."
Context: Condition
* insert Meta
* insert Version
* insert Publisher
* value[x] only Coding
* valueCoding 1..1
* valueCoding from aktin-vs-unbekannt-ja-nein (required)
