// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-pupillenweite-seite
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT und LOINC"
Description: "Ordnet die Codes der Werteliste „Pupillenweite je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite-seite"
* version = "2.0.0"
* name = "AKTIN_CM_prae_pupillenweite_seite"
* title = "ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT und LOINC"
* status = #draft
* experimental = false
* date = "2026-12-15"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Pupillenweite je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-pupillenweite-rechts"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "keine"
    * target[0]
      * equivalence = #unmatched
      * comment = "Die Bedeutung von „keine“ als Pupillenweite ist ungeklärt. Kein Ziel. Die Transformation meldet den Wert."
  * element[+]
    * code = #01
    * display = "eng"
    * target[0]
      * code = #301939004
      * display = "Constricted pupil"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "mittel"
    * target[0]
      * code = #420335002
      * display = "Medium size pupil"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "weit"
    * target[0]
      * code = #188557000
      * display = "Large pupil"
      * equivalence = #equivalent
* group[2]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts"
  * target = "http://loinc.org"
  * element[0]
    * code = #04
    * display = "entrundet"
    * target[0]
      * code = #LA19583-6
      * display = "Irregular"
      * equivalence = #equivalent
      * comment = "Die Entrundung ist keine Weite. Die Transformation legt dafür eine Observation zur Pupillenform an (aktin-pr-prae-pupillenform), mit dem LOINC-Antwortcode der MII."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-pupillenweite-rechts"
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
