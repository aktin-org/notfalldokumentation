// AKTIN Profil - Aufenthalt
// http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20099
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.58
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20094
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20093
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21607
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20021
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20022
Profile: AKTIN_PR_aufenthalt
Parent:  ISiKKontaktGesundheitseinrichtung
Id:      aktin-pr-aufenthalt
Title:   "Aufenthalt (AKTIN)"
Description: "Aufenthalt in der Notaufnahme."
* . ^definition = "Aufenthalt in der Notaufnahme"
* insert Meta
* insert Version
* insert Publisher

* id 0..1 MS

* identifier[Aufnahmenummer] MS
  * ^short = "Fallnummer (Datenelement 20094)"
  * ^definition = "Krankenhausinternes Kennzeichen des Behandlungsfalles (Fallnummer)"
* identifier contains Episodennummer 1..1 MS
* identifier[Episodennummer] ^patternIdentifier.type.coding = $aktin-cs-identifier-type#EPI "Episodennummer"
* identifier[Episodennummer]
  * ^short = "Episodennummer (Datenelement 20093)"
  * ^definition = "Kennzeichen der Behandlungsepisode in der Notaufnahme"
  * type 1..1 MS
  * system MS
  * value 1..1 MS

* status MS
  * ^short = "in-progress | onleave | finished"
  * ^definition = "in-progress | onleave | finished"
  * ^binding.description = "Eingeschränkter Status, z. B. vgl. FHIR R5"

* class MS
  * ^comment = "Nach ISiK (ISiKEncounterClassDE) ambulant (AMB) oder stationär (IMP). EMER ist dort nicht zugelassen. Die Notaufnahme kennzeichnen serviceType (4525004 Emergency department patient visit) und hospitalization.admitSource (N = Notfall)."

* subject only Reference(AKTIN_PR_patient)

* episodeOfCare MS
* episodeOfCare only Reference(AKTIN_PR_notfallepisode)
* episodeOfCare ^short = "Notfallepisode, die den Aufenthalt mit dem Einsatz des Rettungsdienstes verbindet. Trägt die Einsatznummer."
* serviceType 1.. MS
  * coding = $SCT#4525004 "Emergency department patient visit (procedure)"

* participant MS
* participant.type
* participant.period
  * ^short = "Arztkontakt (Zeitraum)"
* participant.period.start 0.. MS
  * ^short = "Zeitpunkt erster Arztkontakt"
* participant.individual only Reference(AKTIN_PR_practitioner_role_physician)

* period MS
  * ^short = "Aufnahmezeitraum"
* period.start MS
  * ^short = "Aufnahmezeitpunkt (Datenelement 58), Datum und Zeit genau bis auf die Minute"
* period.end 0..1
  * ^short = "Ende Patientenkontakt (Datum und Zeit) = Zeitpunkt der Verlegung/Entlassung"

* diagnosis MS
* diagnosis.rank MS
  * ^short = "Reihenfolge der Abschlussdiagnosen, Rang 1 = führende Abschlussdiagnose (Datenelement 20023)"

* hospitalization MS
  * admitSource = http://fhir.de/CodeSystem/dgkev/Aufnahmeanlass#N "Notfall"
  * dischargeDisposition from http://aktin.org/fhir/ValueSet/aktin-vs-referral-discharge
  * dischargeDisposition ^short = "Typ Verlegung (Datenelement 20021) oder Typ Entlassung (Datenelement 20022)"
  * dischargeDisposition ^comment = "Die Episodenzusammenfassung hat für Verlegung und Entlassung keinen eigenen Abschnitt. Die Angabe steht nur hier, kodiert in coding und als Text in text."
  * dischargeDisposition.text MS
  * dischargeDisposition.text ^short = "Verlegung oder Entlassung als Text"

* location MS
  * ^short = "Liste der Aufenthaltsorte, z. B. Schockraum (in der Transitionsversion nicht enthalten)"
  * status MS
    * ^short = "active | completed"
  * physicalType MS
  * physicalType.coding from http://aktin.org/fhir/ValueSet/aktin-vs-aufenthaltsorte
  * period 1..1 MS
    * ^short = "Zeitraum (Start, ggf. Ende) des Aufenthalts des Patienten an diesem Ort"
    * start 1..1 MS
    * end 0..1 MS

// AKTIN Profil - Aufenthalt
// http://aktin.org/fhir/StructureDefinition/aktin-pr-practitioner-role-physician
Profile: AKTIN_PR_practitioner_role_physician
Parent:  ISiKRolleImKrankenhaus
Id:      aktin-pr-practitioner-role-physician
Title:   "Rolle (nur Arzt)"
Description: "Rolle des Gesundheitsdienstleistenden in der Notaufnahme, hier: nur vom Typ Arzt"
* insert Meta
* insert Version
* insert Publisher
* insert ProfileOnKnownProfile ( PractitionerRole, ISiKRolleImKrankenhaus )

* code 1..1 MS
* code = $SCT#309343006 "Physician"
