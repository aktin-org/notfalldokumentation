// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-gcs-augen
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
Description: "Ordnet die Codes der Werteliste „GCS Augenöffnen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-gcs-augen"
* version = "2.0.0"
* name = "AKTIN_CM_prae_gcs_augen"
* title = "ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „GCS Augenöffnen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-augen-oeffnen"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen"
  * target = "http://loinc.org"
  * element[0]
    * code = #00
    * display = "nicht vorhanden"
    * target[0]
      * code = #LA6553-7
      * display = "No eye opening"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "auf Druck"
    * target[0]
      * code = #LA6554-5
      * display = "Eye opening to pain"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "auf Geräusch"
    * target[0]
      * code = #LA6555-2
      * display = "Eye opening to verbal command"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "Spontan"
    * target[0]
      * code = #LA6556-0
      * display = "Eye opening spontaneously"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-augen-oeffnen"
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
