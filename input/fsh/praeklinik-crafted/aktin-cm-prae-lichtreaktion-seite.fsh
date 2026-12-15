// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-lichtreaktion-seite
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC"
Description: "Ordnet die Codes der Werteliste „Lichtreaktion je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion-seite"
* version = "2.0.0"
* name = "AKTIN_CM_prae_lichtreaktion_seite"
* title = "ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC"
* status = #draft
* experimental = false
* date = "2026-12-15"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Lichtreaktion je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion-rechts"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts"
  * target = "http://loinc.org"
  * element[0]
    * code = #00
    * display = "keine"
    * target[0]
      * code = #LA25442-7
      * display = "Not reactive to light"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "träge"
    * target[0]
      * code = #LA24899-9
      * display = "Sluggishly reactive to light"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "prompt"
    * target[0]
      * code = #LA25441-9
      * display = "Reactive to light"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion-rechts"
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
