// Notaufnahme. Zuordnung der Codes zwischen der Werteliste des CDA-Leitfadens der Transitionsversion (bisherige Version in ART-DECOR) und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-unfallursache
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Codes der Werteliste „Unfallursache“ (1.2.276.0.76.3.1.195.11.6) in der Version vom 2024-02-14, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die neue Version nutzt die Antwortcodes von LOINC 11375-3 „Injury intent“. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-unfallursache"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.1"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_unfallursache"
* title = "ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Unfallursache“ (1.2.276.0.76.3.1.195.11.6) in der Version vom 2024-02-14, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die neue Version nutzt die Antwortcodes von LOINC 11375-3 „Injury intent“. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* copyright = "This material contains content from LOINC (http://loinc.org). LOINC is copyright © Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://snomed.info/sct"
  * target = "http://loinc.org"
  * element[0]
    * code = #418019003
    * display = "Accidental event (event)"
    * target[0]
      * code = #LA14094-9
      * display = "Unintentional"
      * equivalence = #equivalent
  * element[+]
    * code = #68023007
    * display = "Undetermined manner of death, suicide suspected (event)"
    * target[0]
      * code = #LA14096-4
      * display = "Intentional self-inflicted suspected"
      * equivalence = #inexact
      * comment = "Der bisherige Code bezeichnet eine Todesart. Gemeint war der Verdacht auf Suizid beziehungsweise Suizidversuch."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations"
  * target = "http://loinc.org"
  * element[0]
    * code = #SCTPOCC-52684005
    * display = "Verdacht auf Gewaltverbrechen"
    * target[0]
      * code = #LA14098-0
      * display = "Assault suspected"
      * equivalence = #equivalent
