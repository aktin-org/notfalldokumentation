// AKTIN Profil - Notfallepisode
// http://aktin.org/fhir/StructureDefinition/aktin-pr-notfallepisode
// Verbindet den Einsatz des Rettungsdienstes (aktin-pr-prae-einsatz) und den Aufenthalt in der Notaufnahme (aktin-pr-aufenthalt).
// Kein Datenelement der Transaktion Notaufnahmeregister Transitionsversion: Die Einsatznummer ist eine Ergänzung dieses Leitfadens.
Profile: AKTIN_PR_notfallepisode
Parent:  EpisodeOfCare
Id:      aktin-pr-notfallepisode
Title:   "Notfallepisode (AKTIN)"
Description: "Notfallepisode von der präklinischen Versorgung bis zur Notaufnahme. Der Einsatz des Rettungsdienstes und der Aufenthalt in der Notaufnahme verweisen auf dieselbe Episode. Gemeinsamer Schlüssel ist die Einsatznummer."
* . ^definition = "Notfallepisode, die den Einsatz des Rettungsdienstes und den Aufenthalt in der Notaufnahme verbindet"
* insert Meta
* insert Version
* insert Publisher
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.rules = #open
* identifier contains Einsatznummer 1..1 MS
* identifier[Einsatznummer] ^patternIdentifier.type.coding = $aktin-cs-identifier-type#EINSATZ "Einsatznummer"
* identifier[Einsatznummer]
  * ^short = "Einsatznummer des Rettungsdienstes (Notfalleinsatzprotokoll, Datenelement 5007)"
  * ^definition = "Einsatznummer, unter der die Leitstelle oder der Rettungsdienst den Einsatz führt. Sie ordnet das Notfalleinsatzprotokoll dem Aufenthalt in der Notaufnahme zu."
  * type 1..1 MS
  * system MS
  * system ^short = "Namensraum der vergebenden Stelle, zum Beispiel der Leitstelle"
  * value 1..1 MS
* status MS
* patient MS
* patient only Reference(AKTIN_PR_patient)
* period MS
* period ^short = "Zeitraum der Notfallepisode, vom Beginn des Einsatzes bis zum Ende des Aufenthalts in der Notaufnahme"
