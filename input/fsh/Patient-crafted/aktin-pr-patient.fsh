// AKTIN Profil - Patient
// http://aktin.org/fhir/StructureDefinition/aktin-pr-patient
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10002
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20119
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20123
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20187
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.3
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21582
Profile: AKTIN_PR_patient
Parent:  Patient
Id:      aktin-pr-patient
Title:   "Patient (AKTIN)"
Description: "Demografische Informationen zum Patienten in der Notaufnahme sowie im Notarzt- und Rettungsdiensteinsatz"
* . ^definition = "Demografische Informationen zum Patienten"
* . ^comment = """
Vorlage für dieses Profil ist ISiKPatient (ISiK 6.0.0). Struktur, Slices und Identifier-Typen sind von dort übernommen.
Die Kardinalitäten sind gelockert, damit das Profil auch für das Notarzt- und Rettungsdienstprotokoll gilt.
Im Rettungsdienst sind Patientennummer, Name und Geburtsdatum oft nicht bekannt, und die Meldung an das Notaufnahmeregister
(Transaktion 2.16.840.1.113883.2.6.60.3.4.60) enthält weder Geburtsdatum noch Geschlecht.
Ein Krankenhaus, das ISiK umsetzt, kann eine Patient-Ressource liefern, die zugleich ISiKPatient und diesem Profil entspricht.
"""
* insert Meta
* insert Version
* insert Publisher

* identifier MS
* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier contains
    Patientennummer 0..1 MS and
    VersichertenId 0..1 MS and
    Versichertennummer_PKV 0..1
* identifier[Patientennummer] only $identifier-pid
* identifier[Patientennummer] ^patternIdentifier.type.coding = $v2-0203#MR
* identifier[Patientennummer] ^short = "Patienten ID (Datenelement 3)"
* identifier[Patientennummer] ^definition = "Eindeutige organisationsspezifische Patienten-ID, z. B. im KIS des Krankenhauses"
* identifier[Patientennummer].system MS
* identifier[Patientennummer].value MS
* identifier[VersichertenId] only $identifier-kvid-10
* identifier[VersichertenId] ^patternIdentifier.system = "http://fhir.de/sid/gkv/kvid-10"
* identifier[VersichertenId] ^short = "Versichertennummer der GKV (Datenelement 21582)"
* identifier[VersichertenId].value MS
* identifier[Versichertennummer_PKV] only $identifier-pkv
* identifier[Versichertennummer_PKV] ^patternIdentifier.type.coding = $identifier-type-de-basis#PKV

* name MS
* gender MS
* birthDate MS
* deceased[x] MS

* address MS
* address only AddressDeBasis
* address ^short = "Anschrift (Datenelement 20119)"
* address.postalCode MS
* address.postalCode ^short = "Postleitzahl (Datenelement 20123), in der Transitionsversion Pflicht, wenn eine Anschrift angegeben ist"
