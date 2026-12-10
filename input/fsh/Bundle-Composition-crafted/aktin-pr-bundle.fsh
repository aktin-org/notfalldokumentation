Profile: AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister
Parent: Bundle
Id: aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister
Title: "Bundle (Episodenzusammenfassung Notaufnahmeregister)"
Description: "Bundle für Informationen zu einer Behandlungsepisode in der Notaufnahme."

* . ^short = "Bundle Episodenzusammenfassung Notaufnahmeregister"
* . ^definition = "Bundle Episodenzusammenfassung Notaufnahmeregister."

* identifier 1.. MS
  * ^short = "Instance identifier des Bundles"
* type = #document (exactly)
* timestamp 1.. MS 
  * ^short = "Zeitstempel der Erzeugung des Bundles"

* link ..0

* entry 1..
* entry ^slicing.discriminator[0].type = #type
* entry ^slicing.discriminator[=].path = "resource"
* entry ^slicing.discriminator[+].type = #profile
* entry ^slicing.discriminator[=].path = "resource"
* entry ^slicing.rules = #open
* entry ^short = "Entry resource im Bundle Episodenzusammenfassung Notaufnahmeregister"
* entry ^definition = "Eine Entry resource die im Bundle Episodenzusammenfassung Notaufnahmeregister enthalten ist."
* entry ^comment = "Muss das Bundle Episodenzusammenfassung Notaufnahmeregister als estes enthalten. Weitere Constraints sind im Composition-Profil spezifiziert."
* entry.fullUrl 1.. MS
* entry.search ..0
* entry.request ..0
* entry.response ..0

* entry.resource 1.. MS
* entry contains
    composition 1..1 MS and
    patient 1..1 MS and
    aufenthalt 1..1 MS and
    kostentraeger 0..1 MS

* entry[composition].resource 1.. MS
* entry[composition].resource only AKTIN_PR_episodenzusammenfassung_notaufnahmeregister

* entry[patient].resource 1.. MS
* entry[patient].resource only AKTIN_PR_patient

* entry[aufenthalt].resource 1.. MS
* entry[aufenthalt].resource only AKTIN_PR_aufenthalt
* entry[aufenthalt] ^short = "Aufenthalt in der Notaufnahme mit Fallnummer und Episodennummer"

* entry[kostentraeger].resource 1.. MS
* entry[kostentraeger].resource only Coverage
* entry[kostentraeger] ^short = "Hauptkostenträger"
* entry[kostentraeger] ^comment = "Gesetzlich versichert: AKTIN_PR_kostentrager. Selbstzahler: ISiKVersicherungsverhaeltnisSelbstzahler. Sonstige: ISiKVersicherungsverhaeltnisSonstige."
