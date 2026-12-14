// Präklinik Priorität 1: Geschlecht des Patienten (5054) nach Patient.gender, genutzt vom Hauptskript aktin-sm-prae-episodenzusammenfassung
Instance: aktin-cm-prae-geschlecht
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht"
Description: "Ordnet die Codes der Werteliste „Geschlecht des Patienten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes für Patient.gender zu. Der Sonderwert „nicht dokumentiert“ wird auf unknown abgebildet."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-geschlecht"
* version = "2.0.0"
* name = "AKTIN_CM_prae_geschlecht"
* title = "ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Geschlecht des Patienten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes für Patient.gender zu. Der Sonderwert „nicht dokumentiert“ wird auf unknown abgebildet."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-geschlecht-des-patienten"
* targetUri = "http://hl7.org/fhir/ValueSet/administrative-gender"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-geschlecht-des-patienten"
  * target = "http://hl7.org/fhir/administrative-gender"
  * element[0]
    * code = #01
    * display = "männlich"
    * target[0]
      * code = #male
      * display = "Male"
      * equivalence = #equivalent
  * element[+]
    * code = #02
    * display = "weiblich"
    * target[0]
      * code = #female
      * display = "Female"
      * equivalence = #equivalent
  * element[+]
    * code = #03
    * display = "divers"
    * target[0]
      * code = #other
      * display = "Other"
      * equivalence = #equivalent
  * element[+]
    * code = #-1
    * display = "nicht dokumentiert"
    * target[0]
      * code = #unknown
      * display = "Unknown"
      * equivalence = #equivalent
