// Notaufnahme. Zuordnung der Codes zwischen der Werteliste des CDA-Leitfadens der Transitionsversion (bisherige Version in ART-DECOR) und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-unfallart-traumaregister
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Unfallart Traumaregister, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Codes der Werteliste „Unfallart Traumaregister“ (1.2.276.0.76.3.1.195.11.18) in der Version vom 2024-08-08, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die bisherigen Codes V29.91 und V29.99 stammen aus der US-Fassung ICD-10-CM und sind in der ICD-10 der WHO nicht enthalten. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-unfallart-traumaregister"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.2"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_unfallart_traumaregister"
* title = "ConceptMap Notaufnahme: Unfallart Traumaregister, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Unfallart Traumaregister“ (1.2.276.0.76.3.1.195.11.18) in der Version vom 2024-08-08, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die bisherigen Codes V29.91 und V29.99 stammen aus der US-Fassung ICD-10-CM und sind in der ICD-10 der WHO nicht enthalten. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://hl7.org/fhir/sid/icd-10-cm"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #V29.91
    * display = "Electric (assisted) bicycle rider (driver) (passenger) injured in unspecified traffic accident"
    * target[0]
      * code = #1395876000
      * display = "Electric bicycle accident (event)"
      * equivalence = #wider
      * comment = "Das Ziel umfasst jeden Unfall mit einem Elektrofahrrad, nicht nur den Verkehrsunfall des Fahrenden."
  * element[+]
    * code = #V29.99
    * display = "Rider (driver) (passenger) of other motorcycle injured in unspecified traffic accident"
    * target[0]
      * code = #297186008
      * display = "Motorcycle accident (event)"
      * equivalence = #wider
      * comment = "Das Ziel umfasst jeden Motorradunfall, nicht nur den Verkehrsunfall des Fahrenden."
