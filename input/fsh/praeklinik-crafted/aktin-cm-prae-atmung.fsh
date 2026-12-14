// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-atmung
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Klinische Befunde Atmung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-atmung"
* version = "2.0.0"
* name = "AKTIN_CM_prae_atmung"
* title = "ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Klinische Befunde Atmung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-klinische-befunde-atmung"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-klinische-befunde-atmung"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "unauffällige Spontanatmung"
    * target[0]
      * code = #276888009
      * display = "Normal spontaneous respiration"
      * equivalence = #equivalent
  * element[+]
    * code = #01
    * display = "Dyspnoe"
    * target[0]
      * code = #267036007
      * display = "Dyspnea"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "Zyanose"
    * target[0]
      * code = #3415004
      * display = "Cyanosis"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "Spastik"
    * target[0]
      * code = #4386001
      * display = "Bronchospasm"
      * equivalence = #inexact
      * comment = "Gemeint ist die Spastik als Auskultationsbefund, der Zielcode bezeichnet den Bronchospasmus."
  * element[+]
    * code = #04
    * display = "Rasselgeräusche"
    * target[0]
      * code = #48409008
      * display = "Respiratory crackles"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "Stridor"
    * target[0]
      * code = #70407001
      * display = "Stridor"
      * equivalence = #equivalent
  * element[+]
    * code = #06
    * display = "Atemwegsverlegung"
    * target[0]
      * code = #79688008
      * display = "Respiratory obstruction"
      * equivalence = #equivalent
  * element[+]
    * code = #07
    * display = "Schnappatmung"
    * target[0]
      * code = #430546009
      * display = "Agonal respiration"
      * equivalence = #equivalent
  * element[+]
    * code = #08
    * display = "Apnoe"
    * target[0]
      * code = #1023001
      * display = "Apnea"
      * equivalence = #equivalent
  * element[+]
    * code = #09
    * display = "Beatmung"
    * target[0]
      * code = #40617009
      * display = "Artificial ventilation"
      * equivalence = #relatedto
      * comment = "Der Zielcode ist eine Prozedur und kein Befund. Ein Befundcode für den beatmeten Zustand ist noch zu bestimmen."
  * element[+]
    * code = #10
    * display = "Hyperventilation"
    * target[0]
      * code = #68978004
      * display = "Hyperventilation"
      * equivalence = #equivalent
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * code = #74964007
      * display = "Other"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-klinische-befunde-atmung"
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
