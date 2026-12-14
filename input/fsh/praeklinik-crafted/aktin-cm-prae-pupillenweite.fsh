// Präklinik Priorität 1: Pupillenweite ohne Seitenangabe
Instance: aktin-cm-prae-pupillenweite
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Pupillenweite ohne Seitenangabe (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Pupillenweite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-pupillenweite"
* version = "2.0.0"
* name = "AKTIN_CM_prae_pupillenweite"
* title = "ConceptMap Präklinik: Pupillenweite ohne Seitenangabe (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Pupillenweite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-prae-pupillenweite"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #01
    * display = "beidseits eng"
    * target[0]
      * code = #301939004
      * display = "Constricted pupil"
      * equivalence = #wider
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine."
  * element[+]
    * code = #02
    * display = "beidseits mittelweit"
    * target[0]
      * code = #420335002
      * display = "Medium size pupil"
      * equivalence = #wider
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine."
  * element[+]
    * code = #03
    * display = "beidseits weit"
    * target[0]
      * code = #37125009
      * display = "Dilated pupil"
      * equivalence = #wider
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine."
  * element[+]
    * code = #04
    * display = "Anisokorie"
    * target[0]
      * equivalence = #unmatched
      * comment = "Die Angabe lässt sich nicht je Auge mit einem Wert ausdrücken. Kein Ziel, Entscheidung offen."
  * element[+]
    * code = #05
    * display = "entrundet"
    * target[0]
      * equivalence = #unmatched
      * comment = "Die Angabe nennt keine Seite. Kein Ziel, Entscheidung offen."
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * equivalence = #unmatched
      * comment = "Kein Ziel, Entscheidung offen."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-pupillenweite"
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
