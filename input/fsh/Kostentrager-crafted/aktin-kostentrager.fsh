// AKTIN Profil - Kostenträger
// http://aktin.org/fhir/StructureDefinition/aktin-kostentrager
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.20096
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21578
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21579
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21581
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21582
Profile: AKTIN_PR_kostentrager
Parent:  ISiKVersicherungsverhaeltnisGesetzlich
Id:      aktin-kostentrager
Title:   "Kostenträger (AKTIN)"
Description: "Hauptkostenträger des Falles bei gesetzlicher Krankenversicherung, auf Basis von ISiKVersicherungsverhaeltnisGesetzlich"
* insert ProfileOnKnownProfile ( Coverage, ISiKVersicherungsverhaeltnisGesetzlich )
* insert Meta
* insert Version
* insert Publisher
* . ^short = "Kostenträger"
* . ^definition = """
Hauptkostenträger des Falles (Datenelement 20096). Für die gesetzliche Krankenversicherung gilt dieses Profil.
Bei Selbstzahlern gilt ISiKVersicherungsverhaeltnisSelbstzahler, bei sonstigen Kostenträgern ISiKVersicherungsverhaeltnisSonstige.
"""
* payor.display ^short = "Name des Kostenträgers (Datenelement 21579)"
* payor.identifier ^comment = "ISiK verlangt das Institutionskennzeichen des Kostenträgers. Der Datensatz der Transitionsversion enthält es nicht."
* subscriber.identifier ^short = "Versichertennummer (Datenelement 21582, Identifikation des Versicherungsverhältnisses)"
* subscriber.identifier.value ^short = "Versichertennummer"
* beneficiary only Reference(AKTIN_PR_patient)
