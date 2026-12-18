// Notaufnahme. Zuordnung der Codes zwischen der Werteliste des CDA-Leitfadens der Transitionsversion (bisherige Version in ART-DECOR) und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-cedis
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Ausnahmewerte der Werteliste „CEDIS Presenting Complaint List 3.0“ (1.2.276.0.76.11.61) in der Version vom 2016-02-21, an die das CDA-Template der Transitionsversion bindet, der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. „Sonstiges“ wird zu SNOMED CT 74964007. „Unbekannt“ ist in diesem Leitfaden kein Code, sondern eine fehlende Angabe mit der Erweiterung data-absent-reason. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-cedis"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.3"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_cedis"
* title = "ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Ausnahmewerte der Werteliste „CEDIS Presenting Complaint List 3.0“ (1.2.276.0.76.11.61) in der Version vom 2016-02-21, an die das CDA-Template der Transitionsversion bindet, der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. „Sonstiges“ wird zu SNOMED CT 74964007. „Unbekannt“ ist in diesem Leitfaden kein Code, sondern eine fehlende Angabe mit der Erweiterung data-absent-reason. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://terminology.hl7.org/CodeSystem/v3-NullFlavor"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #OTH
    * display = "other"
    * target[0]
      * code = #74964007
      * display = "Other (qualifier value)"
      * equivalence = #equivalent
* group[1]
  * source = "http://terminology.hl7.org/CodeSystem/v3-NullFlavor"
  * target = "http://terminology.hl7.org/CodeSystem/data-absent-reason"
  * element[0]
    * code = #UNK
    * display = "unknown"
    * target[0]
      * code = #unknown
      * display = "Unknown"
      * equivalence = #equivalent
      * comment = "Im Profil Beschwerden nach CEDIS als Erweiterung data-absent-reason am Element code, nicht als Coding."
