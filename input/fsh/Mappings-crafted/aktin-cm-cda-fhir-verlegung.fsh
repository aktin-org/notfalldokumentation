// Notaufnahme. Zuordnung der Codes zwischen der Werteliste, die das CDA-Template der Transitionsversion bindet, und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-verlegung
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Codes der Werteliste „Referral actions“ (1.2.276.0.76.11.53) in der Version vom 2015-11-17 den Codes der Werteliste „Typ Verlegung“ (1.2.276.0.76.3.1.195.11.26) zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Wertelisten zu (NOTD-58, NOTD-63). Die internen Verlegungen 1, 3 und 5 sind in beiden gleich und stehen nicht in der ConceptMap."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-verlegung"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.9"
* version = "2.0.0"
* name = "AKTIN_CM_cda_fhir_verlegung"
* title = "ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Referral actions“ (1.2.276.0.76.11.53) in der Version vom 2015-11-17 den Codes der Werteliste „Typ Verlegung“ (1.2.276.0.76.3.1.195.11.26) zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Wertelisten zu (NOTD-58, NOTD-63). Die internen Verlegungen 1, 3 und 5 sind in beiden gleich und stehen nicht in der ConceptMap."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #2
    * display = "extern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)"
    * target[0]
      * code = #429202003
      * display = "Transfer of care to hospital (procedure)"
      * equivalence = #wider
      * comment = "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #4
    * display = "extern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)"
    * target[0]
      * code = #429202003
      * display = "Transfer of care to hospital (procedure)"
      * equivalence = #wider
      * comment = "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #6
    * display = "extern: Normalstation"
    * target[0]
      * code = #429202003
      * display = "Transfer of care to hospital (procedure)"
      * equivalence = #wider
      * comment = "Die Art der Weiterbehandlung im anderen Krankenhaus ist im Ziel nicht ausgedrückt."
