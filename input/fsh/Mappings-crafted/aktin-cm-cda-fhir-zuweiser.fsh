// Notaufnahme. Zuordnung der Codes zwischen der Werteliste, die das CDA-Template der Transitionsversion bindet, und der Werteliste dieses Leitfadens.
Instance: aktin-cm-cda-fhir-zuweiser
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR"
Description: "Ordnet die Codes der Werteliste „Zuweiser“ (1.2.276.0.76.11.42) in der Version vom 2015-09-18, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Version. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-cda-fhir-zuweiser"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.3.24.5"
* version = "2.0.0"
* name = "AKTIN_CM__cda_fhir_zuweiser"
* title = "ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Zuweiser“ (1.2.276.0.76.11.42) in der Version vom 2015-09-18, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Version. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #VAP
    * display = "Vertragsarzt/Praxis"
    * target[0]
      * code = #305931005
      * display = "Referral by general practitioner (procedure)"
      * equivalence = #equivalent
      * comment = "Der Vertragsarzt umfasst auch Fachärztinnen und Fachärzte, das Ziel nennt die Allgemeinmedizin."
  * element[+]
    * code = #RD
    * display = "Rettungsdienst"
    * target[0]
      * code = #397721007
      * display = "Referral by Accident and Emergency (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #NA
    * display = "Notarzt"
    * target[0]
      * code = #305925007
      * display = "Referral by Accident and Emergency doctor (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #KLINV
    * display = "Klinik/Verlegung"
    * target[0]
      * code = #107724000
      * display = "Patient transfer (procedure)"
      * equivalence = #equivalent
  * element[+]
    * code = #NPHYS
    * display = "Zuweisung nicht durch Arzt"
    * target[0]
      * code = #183877003
      * display = "Private referral (procedure)"
      * equivalence = #inexact
      * comment = "Die neue Version bezeichnet den Wert als „ohne“."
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
