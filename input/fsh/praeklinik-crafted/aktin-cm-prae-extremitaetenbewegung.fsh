// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-extremitaetenbewegung
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Extremitätenbewegung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-extremitaetenbewegung"
* version = "2.0.0"
* name = "AKTIN_CM_prae_extremitaetenbewegung"
* title = "ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Extremitätenbewegung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-extremitaetenbewegung"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-extremitaetenbewegung"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "keine Bewegung"
    * target[0]
      * code = #249949001
      * display = "No active muscle contraction"
      * equivalence = #inexact
      * comment = "Der Zielcode bezeichnet die fehlende Muskelkontraktion, der Quellcode die fehlende Bewegung der Extremität."
  * element[+]
    * code = #01
    * display = "kein Anheben"
    * target[0]
      * code = #26544005
      * display = "Muscle weakness"
      * equivalence = #wider
      * comment = "SNOMED CT kennt keinen Code für das fehlende Anheben gegen die Schwerkraft."
  * element[+]
    * code = #02
    * display = "einseitiges Absinken"
    * target[0]
      * code = #428334004
      * display = "Pronator drift"
      * equivalence = #inexact
      * comment = "Der Zielcode beschreibt das Absinken des Arms. Für das Bein ist kein eigener Code gefunden."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-extremitaetenbewegung"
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
