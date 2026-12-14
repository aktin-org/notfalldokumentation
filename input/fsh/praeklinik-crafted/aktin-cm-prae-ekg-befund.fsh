// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Instance: aktin-cm-prae-ekg-befund
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „EKG-Befund“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-ekg-befund"
* version = "2.0.0"
* name = "AKTIN_CM_prae_ekg_befund"
* title = "ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „EKG-Befund“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-ekg-befund"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #01
    * display = "Sinusrhythmus"
    * target[0]
      * code = #64730000
      * display = "Normal sinus rhythm"
      * equivalence = #inexact
      * comment = "Der Zielcode bezeichnet den normalen Sinusrhythmus, der Quellcode jeden Sinusrhythmus."
  * element[+]
    * code = #02
    * display = "absolute Arrhythmie"
    * target[0]
      * code = #49436004
      * display = "Atrial fibrillation"
      * equivalence = #inexact
      * comment = "Die absolute Arrhythmie ist als Vorhofflimmern abgebildet."
  * element[+]
    * code = #03
    * display = "AV-Block II"
    * target[0]
      * code = #195042002
      * display = "Second degree atrioventricular block"
      * equivalence = #equivalent
  * element[+]
    * code = #04
    * display = "AV-Block III"
    * target[0]
      * code = #27885002
      * display = "Complete atrioventricular block"
      * equivalence = #equivalent
  * element[+]
    * code = #05
    * display = "schmale QRS-Tachykardie"
    * target[0]
      * code = #6456007
      * display = "Supraventricular tachycardia"
      * equivalence = #inexact
      * comment = "SNOMED CT kennt keinen Code für die Schmalkomplextachykardie als EKG-Beschreibung."
  * element[+]
    * code = #06
    * display = "breite QRS-Tachykardie"
    * target[0]
      * code = #1220643007
      * display = "Regular wide QRS complex tachycardia"
      * equivalence = #narrower
      * comment = "Der Zielcode deckt nur die regelmäßige Breitkomplextachykardie ab."
  * element[+]
    * code = #07
    * display = "Kammerflimmern"
    * target[0]
      * code = #71908006
      * display = "Ventricular fibrillation"
      * equivalence = #equivalent
  * element[+]
    * code = #08
    * display = "pulslose elektrische Aktivität"
    * target[0]
      * code = #234172002
      * display = "Pulseless electrical activity"
      * equivalence = #equivalent
  * element[+]
    * code = #09
    * display = "Asystolie"
    * target[0]
      * code = #397829000
      * display = "Asystole"
      * equivalence = #equivalent
  * element[+]
    * code = #10
    * display = "Schrittmacherrhythmus"
    * target[0]
      * code = #10370003
      * display = "Rhythm from artificial pacing"
      * equivalence = #equivalent
  * element[+]
    * code = #11
    * display = "signifikante ST-Hebungen"
    * target[0]
      * code = #76388001
      * display = "ST segment elevation"
      * equivalence = #wider
      * comment = "Die Einschränkung auf signifikante Hebungen ist im Zielcode nicht enthalten."
  * element[+]
    * code = #12
    * display = "Schenkelblock"
    * target[0]
      * code = #6374002
      * display = "Bundle branch block"
      * equivalence = #equivalent
  * element[+]
    * code = #98
    * display = "Sonstige"
    * target[0]
      * code = #74964007
      * display = "Other"
      * equivalence = #equivalent
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund"
  * target = "http://terminology.hl7.org/CodeSystem/data-absent-reason"
  * element[0]
    * code = #-1
    * display = "kein EKG durchgeführt"
    * target[0]
      * code = #not-performed
      * display = "Not Performed"
      * equivalence = #equivalent
  * element[+]
    * code = #99
    * display = "nicht durchführbar/nicht beurteilbar"
    * target[0]
      * code = #unknown
      * display = "Unknown"
      * equivalence = #equivalent
