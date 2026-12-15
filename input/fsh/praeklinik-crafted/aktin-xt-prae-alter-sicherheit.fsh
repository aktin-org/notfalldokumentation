// Präklinik Priorität 1. Nach dem Vorbild von aktin-xt-prae-symptombeginn-sicherheit.
Extension: AKTIN_XT_prae_alter_sicherheit
Id: aktin-xt-prae-alter-sicherheit
Title: "Alter gesichert oder geschätzt"
Description: "Gibt an, ob das Alter der Patientin oder des Patienten gesichert oder geschätzt ist (ValiditaetAlter, 5053)."
Context: Observation
* insert Meta
* insert Version
* insert Publisher
* value[x] only Coding
* valueCoding 1..1
* valueCoding from aktin-vs-gesichert-geschaetzt (required)
