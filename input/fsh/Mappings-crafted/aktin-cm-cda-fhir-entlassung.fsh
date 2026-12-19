// Notaufnahme. Zuordnung der Codes zwischen der Werteliste, die das CDA-Template der Transitionsversion bindet, und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-entlassung
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Codes der Werteliste „Discharge Disposition Codes“ (1.2.276.0.76.11.56) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion (encompassingEncounter) bindet, den Codes der Werteliste „Typ Entlassung“ (1.2.276.0.76.3.1.195.11.7) zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Werteliste. Der Code 6 „kein Arztkontakt“ ist in beiden gleich."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-entlassung"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.6"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_entlassung"
* title = "ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Discharge Disposition Codes“ (1.2.276.0.76.11.56) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion (encompassingEncounter) bindet, den Codes der Werteliste „Typ Entlassung“ (1.2.276.0.76.3.1.195.11.7) zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Werteliste. Der Code 6 „kein Arztkontakt“ ist in beiden gleich."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-andere-entlassungsarten"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #1
    * display = "Tod"
    * target[0]
      * code = #371828006
      * display = "Patient deceased during stay (discharge status = dead) (finding)"
      * equivalence = #equivalent
  * element[+]
    * code = #2
    * display = "Entlassung gegen ärztlichen Rat"
    * target[0]
      * code = #225928004
      * display = "Patient self-discharge against medical advice (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #3
    * display = "Behandlung durch Pat. abgebrochen"
    * target[0]
      * code = #34596002
      * display = "Patient discharge, elopement (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #4
    * display = "Entlassung nach Hause"
    * target[0]
      * code = #306689006
      * display = "Discharge to home (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #5
    * display = "Entlassung zu weiterbehandelnden Arzt"
    * target[0]
      * code = #183515008
      * display = "Referral to physician (procedure)"
      * equivalence = #equivalent
* group[1]
  * source = "http://terminology.hl7.org/CodeSystem/v3-NullFlavor"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #OTH
    * display = "other"
    * target[0]
      * code = #74964007
      * display = "Other (qualifier value)"
      * equivalence = #equivalent
