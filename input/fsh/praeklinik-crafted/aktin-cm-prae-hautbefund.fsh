// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-hautbefund
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Hautbefunde“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-hautbefund"
* version = "2.0.0"
* name = "AKTIN_CM_prae_hautbefund"
* title = "ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Hautbefunde“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-hautbefunde"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-hautbefunde"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "unauffällig"
    * target[0]
      * code = #225544001
      * display = "Skin appearance normal"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "Kalt-Schweissigkeit"
    * target[0]
      * code = #102598000
      * display = "Clammy skin"
      * equivalence = #inexact
      * comment = "Der Zielcode bezeichnet die feucht-kühle Haut."
  * element[+]
    * code = #02
    * display = "Stehende Hautfalten"
    * target[0]
      * code = #425244000
      * display = "Decreased skin turgor"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "Ödeme"
    * target[0]
      * code = #267038008
      * display = "Edema"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "blass/fahl"
    * target[0]
      * code = #398979000
      * display = "Pale complexion"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "Dekubitus"
    * target[0]
      * code = #1163215007
      * display = "Pressure injury"
      * equivalence = #equivalent
  * element[+]
    * code = #06
    * display = "Exanthem/Erythem"
    * target[0]
      * code = #271807003
      * display = "Eruption"
      * equivalence = #inexact
      * comment = "Der Zielcode deckt das Exanthem ab. Das Erythem allein wäre 247441003 Erythema."
  * element[+]
    * code = #07
    * display = "Marmorierung"
    * target[0]
      * code = #406128001
      * display = "Mottling of skin"
      * equivalence = #equivalent
  * element[+]
    * code = #08
    * display = "Ikterus"
    * target[0]
      * code = #18165001
      * display = "Jaundice"
      * equivalence = #equivalent
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * code = #74964007
      * display = "Other"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-hautbefunde"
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
