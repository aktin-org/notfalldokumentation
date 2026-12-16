// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-gcs-verbal
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
Description: "Ordnet die Codes der Werteliste „GCS beste verbale Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-verbal"
* version = "2.0.0"
* name = "AKTIN_CM_prae_gcs_verbal"
* title = "ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „GCS beste verbale Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-beste-verbale-reaktion"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-verbale-reaktion"
  * target = "http://loinc.org"
  * element[0]
    * code = #00
    * display = "keine"
    * target[0]
      * code = #LA6557-8
      * display = "No verbal response (>2 yrs); no vocal response (<=2 yrs)"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "Laute"
    * target[0]
      * code = #LA6558-6
      * display = "Incomprehensible sounds"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "Wörter"
    * target[0]
      * code = #LA6559-4
      * display = "Inappropriate words"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "Konversationsfähig verwirrt"
    * target[0]
      * code = #LA6560-2
      * display = "Confused"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "Konversationsfähig orientiert"
    * target[0]
      * code = #LA6561-0
      * display = "Oriented"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-beste-verbale-reaktion"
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
