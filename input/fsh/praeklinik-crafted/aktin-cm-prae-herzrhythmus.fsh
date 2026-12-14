// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-herzrhythmus
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Herzaktion rhythmisch“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-herzrhythmus"
* version = "2.0.0"
* name = "AKTIN_CM_prae_herzrhythmus"
* title = "ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Herzaktion rhythmisch“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-ja-nein"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #01
    * display = "Ja"
    * target[0]
      * code = #4251000202104
      * display = "Regular heart rhythm"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "Nein"
    * target[0]
      * code = #361137007
      * display = "Irregular heart beat"
      * equivalence = #equivalent
