// Notaufnahme. Zuordnung der Codes zwischen der Werteliste, die das CDA-Template der Transitionsversion bindet, und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-pupillenweite
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR"
Description: "Ordnet den Ausnahmewert der Werteliste „Pupillenweite (quantitativ)“ (1.2.276.0.76.11.49) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes eng, mittel und weit gelten in FHIR unverändert, die Werteliste führt zusätzlich SNOMED CT. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-pupillenweite"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.7"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_pupillenweite"
* title = "ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet den Ausnahmewert der Werteliste „Pupillenweite (quantitativ)“ (1.2.276.0.76.11.49) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes eng, mittel und weit gelten in FHIR unverändert, die Werteliste führt zusätzlich SNOMED CT. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason."
* group[0]
  * source = "http://terminology.hl7.org/CodeSystem/v3-NullFlavor"
  * target = "http://terminology.hl7.org/CodeSystem/data-absent-reason"
  * element[0]
    * code = #UNK
    * display = "unknown"
    * target[0]
      * code = #unknown
      * display = "Unknown"
      * equivalence = #equivalent
      * comment = "Als Observation.dataAbsentReason, nicht als Wert."
