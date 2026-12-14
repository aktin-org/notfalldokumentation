// Präklinik Priorität 1: Lichtreaktion ohne Seitenangabe
Instance: aktin-cm-prae-lichtreaktion
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Lichtreaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-lichtreaktion"
* version = "2.0.0"
* name = "AKTIN_CM_prae_lichtreaktion"
* title = "ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Lichtreaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-lichtreaktion"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #00
    * display = "beidseits prompt"
    * target[0]
      * code = #301949001
      * display = "Brisk pupil near reaction"
      * equivalence = #inexact
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine. Ziel wie in aktin-cm-prae-lichtreaktion-seite."
  * element[+]
    * code = #01
    * display = "beidseits träge"
    * target[0]
      * code = #301948009
      * display = "Delayed pupil near reaction"
      * equivalence = #inexact
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine. Ziel wie in aktin-cm-prae-lichtreaktion-seite."
  * element[+]
    * code = #02
    * display = "beidseits keine"
    * target[0]
      * code = #13353005
      * display = "Absent pupil reaction"
      * equivalence = #wider
      * comment = "Die Angabe „beidseits“ geht in zwei Observations auf, je Auge eine."
  * element[+]
    * code = #03
    * display = "Seitendifferenz"
    * target[0]
      * equivalence = #unmatched
      * comment = "Die Angabe lässt sich nicht je Auge mit einem Wert ausdrücken. Kein Ziel, Entscheidung offen."
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * equivalence = #unmatched
      * comment = "Kein Ziel, Entscheidung offen."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-lichtreaktion"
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
