// Notaufnahme. Zuordnung der Codes zwischen der Werteliste, die das CDA-Template der Transitionsversion bindet, und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-pupillenreaktion
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Pupillenreaktion, CDA-Transitionsversion nach FHIR"
Description: "Ordnet den Ausnahmewert der Werteliste „Pupillenreaktion“ (1.2.276.0.76.11.50) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes prompt, träge und keine gelten in FHIR unverändert, die Werteliste führt zusätzlich die LOINC-Antwortcodes der MII. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-pupillenreaktion"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.8"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_pupillenreaktion"
* title = "ConceptMap Notaufnahme: Pupillenreaktion, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet den Ausnahmewert der Werteliste „Pupillenreaktion“ (1.2.276.0.76.11.50) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes prompt, träge und keine gelten in FHIR unverändert, die Werteliste führt zusätzlich die LOINC-Antwortcodes der MII. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason."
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
