// Entwurf Präklinik Priorität 1
Profile: AKTIN_PR_prae_standort
Parent: Organization
Id: aktin-pr-prae-standort
Title: "Standort des Rettungsmittels (Präklinik)"
Description: "Standort, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel eine Rettungswache oder ein Notarztstandort. Der Standort ist Autor der präklinischen Episodenzusammenfassung, wenn keine dokumentierende Person genannt ist."
* . ^comment = "Abbildung: Projekt-ID (ProjektID, 5004). Die Projekt-ID bezeichnet den Standort des dokumentierenden Rettungsmittels. Die zuständige Stelle vergibt sie, sie wird einmalig in den Stammdaten hinterlegt und beim Export übernommen. Dieselbe Projekt-ID steht deshalb in vielen Einsätzen. Den einzelnen Einsatz bezeichnet die Einsatznummer am Einsatz. Die Heimatleitstelle (5005) und der Gemeindeschlüssel des Standorts (5003) sind noch nicht abgebildet."
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "type"
* identifier ^slicing.rules = #open
* identifier contains ProjektID 1..1 MS
* identifier[ProjektID] ^patternIdentifier.type.coding = $aktin-cs-identifier-type#PROJEKT "Projekt-ID"
* identifier[ProjektID]
  * ^short = "Projekt-ID des Standorts (Datenelement 5004)"
  * type 1..1 MS
  * system MS
  * system ^short = "Namensraum der vergebenden Stelle"
  * value 1..1 MS
* name MS
* name ^short = "Name des Standorts, zum Beispiel der Rettungswache. Kein Datenelement des Protokolls."
