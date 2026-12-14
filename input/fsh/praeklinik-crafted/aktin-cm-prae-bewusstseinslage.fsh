// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-bewusstseinslage
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Bewusstseinslage“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage"
* version = "2.0.0"
* name = "AKTIN_CM_prae_bewusstseinslage"
* title = "ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Bewusstseinslage“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-bewusstseinslage"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #01
    * display = "analgosediert/Narkose"
    * target[0]
      * code = #17971005
      * display = "Sedated"
      * equivalence = #inexact
      * comment = "SNOMED CT benennt die Sedierung, die Narkose ist nicht eigens ausgedrückt."
  * element[+]
    * code = #02
    * display = "wach"
    * target[0]
      * code = #248234008
      * display = "Mentally alert"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "reagiert auf Ansprache"
    * target[0]
      * code = #300202002
      * display = "Responds to voice"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "reagiert auf Schmerzreiz"
    * target[0]
      * code = #450847001
      * display = "Responds to pain"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "bewusstlos"
    * target[0]
      * code = #418107008
      * display = "Unconscious"
      * equivalence = #equivalent
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * code = #74964007
      * display = "Other"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-bewusstseinslage"
  * target = "http://terminology.hl7.org/CodeSystem/data-absent-reason"
  * element[0]
    * code = #-1
    * display = "nicht untersucht"
    * target[0]
      * code = #not-performed
      * display = "Not Performed"
      * equivalence = #equivalent
  * element[+]
    * code = #99
    * display = "nicht beurteilbar"
    * target[0]
      * code = #unknown
      * display = "Unknown"
      * equivalence = #equivalent
