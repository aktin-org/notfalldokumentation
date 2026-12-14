// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-gcs-motorik
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
Description: "Ordnet die Codes der Werteliste „GCS beste motorische Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-motorik"
* version = "2.0.0"
* name = "AKTIN_CM_prae_gcs_motorik"
* title = "ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „GCS beste motorische Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-motorische-reaktion"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion"
  * target = "http://loinc.org"
  * element[0]
    * code = #00
    * display = "keine"
    * target[0]
      * code = #LA6562-8
      * display = "No motor response"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "Streckt"
    * target[0]
      * code = #LA6563-6
      * display = "Extension to pain"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "Beugt abnormal"
    * target[0]
      * code = #LA6564-4
      * display = "Flexion to pain"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "Beugt normal"
    * target[0]
      * code = #LA6565-1
      * display = "Withdrawal from pain"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "lokalisiert"
    * target[0]
      * code = #LA6566-9
      * display = "Localizing pain"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "folgt Aufforderung"
    * target[0]
      * code = #LA6567-7
      * display = "Obeys commands"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-motorische-reaktion"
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
