// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-psychischer-zustand
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Psychischer Zustand“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-psychischer-zustand"
* version = "2.0.0"
* name = "AKTIN_CM_prae_psychischer_zustand"
* title = "ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Psychischer Zustand“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-psychischer-zustand"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-psychischer-zustand"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "unauffällig"
    * target[0]
      * code = #281900007
      * display = "No abnormality detected"
      * equivalence = #wider
      * comment = "Der Zielcode ist nicht auf den psychischen Befund eingeschränkt, der Bezug ergibt sich aus Observation.code."
  * element[+]
    * code = #01
    * display = "aggressiv"
    * target[0]
      * code = #61372001
      * display = "Aggressive behavior"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "depressiv"
    * target[0]
      * code = #366979004
      * display = "Depressed mood"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "wahnhaft"
    * target[0]
      * code = #2073000
      * display = "Delusion"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "verwirrt"
    * target[0]
      * code = #286933003
      * display = "Confusional state"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "verlangsamt"
    * target[0]
      * code = #398991009
      * display = "Motor retardation"
      * equivalence = #inexact
      * comment = "Der Zielcode bezeichnet die motorische Verlangsamung."
  * element[+]
    * code = #06
    * display = "manisch"
    * target[0]
      * code = #231494001
      * display = "Mania"
      * equivalence = #equivalent
  * element[+]
    * code = #07
    * display = "erregt"
    * target[0]
      * code = #24199005
      * display = "Feeling agitated"
      * equivalence = #equivalent
  * element[+]
    * code = #08
    * display = "ängstlich"
    * target[0]
      * code = #48694002
      * display = "Anxiety"
      * equivalence = #equivalent
  * element[+]
    * code = #09
    * display = "suizidal"
    * target[0]
      * code = #6471006
      * display = "Suicidal thoughts"
      * equivalence = #inexact
      * comment = "Der Zielcode bezeichnet Suizidgedanken. Ein erhöhtes Suizidrisiko wäre 225444004."
  * element[+]
    * code = #10
    * display = "motorisch unruhig"
    * target[0]
      * code = #47295007
      * display = "Psychomotor agitation"
      * equivalence = #equivalent
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * code = #74964007
      * display = "Other"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-psychischer-zustand"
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
