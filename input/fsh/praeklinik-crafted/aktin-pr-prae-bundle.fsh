// Entwurf Präklinik Priorität 1
Profile: AKTIN_PR_prae_bundle_episodenzusammenfassung
Parent: Bundle
Id: aktin-pr-prae-bundle-episodenzusammenfassung
Title: "Bundle (Präklinische Episodenzusammenfassung)"
Description: "Dokument-Bundle der präklinischen Episodenzusammenfassung. Erste Ressource ist die Composition."
* . ^short = "Bundle Präklinische Episodenzusammenfassung"
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* identifier 1.. MS
  * ^short = "Kennung des Dokuments. Auf sie verweist die Notaufnahme mit aktin-pr-dokumentverweis-praeklinik."
* type = #document (exactly)
* timestamp 1.. MS
* link ..0
* entry 1..
* entry ^slicing.discriminator[0].type = #type
* entry ^slicing.discriminator[=].path = "resource"
* entry ^slicing.discriminator[+].type = #profile
* entry ^slicing.discriminator[=].path = "resource"
* entry ^slicing.rules = #open
* entry.fullUrl 1.. MS
* entry.search ..0
* entry.request ..0
* entry.response ..0
* entry.resource 1.. MS
* entry contains
    composition 1..1 MS and
    patient 1..1 MS and
    einsatz 1..1 MS and
    notfallepisode 0..1 MS and
    standort 0..1 MS
* entry[composition].resource only AKTIN_PR_prae_episodenzusammenfassung
* entry[patient].resource only AKTIN_PR_patient
* entry[einsatz].resource only AKTIN_PR_prae_einsatz
* entry[einsatz] ^short = "Notfalleinsatz mit der Einsatznummer"
* entry[notfallepisode].resource only AKTIN_PR_notfallepisode
* entry[notfallepisode] ^short = "Notfallepisode, die den Einsatz mit dem Aufenthalt in der Notaufnahme verbindet"
* entry[standort].resource only AKTIN_PR_prae_standort
* entry[standort] ^short = "Standort des dokumentierenden Rettungsmittels"
