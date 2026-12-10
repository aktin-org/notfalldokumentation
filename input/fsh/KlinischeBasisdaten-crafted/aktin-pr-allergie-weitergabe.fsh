// AKTIN Profile - abgeleitete Allergie-Informationen zur Weitergabe
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.29219
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21598
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.21599
//
// Die Ja/Nein-Angaben des Datensatzes werden als AllergyIntolerance mit festem Agens abgebildet:
// ja = verificationStatus confirmed, nein = verificationStatus refuted.

Profile: AKTIN_PR_antibiotikaallergie
Parent:  ISiKAllergieUnvertraeglichkeit
Id:      aktin-pr-antibiotikaallergie
Title:   "Antibiotikaallergie (AKTIN)"
Description: "Abgeleitete Angabe, ob eine Allergie gegen Antibiotika besteht (Datenelement 21598)"
* . ^definition = "Antibiotikaallergie: ja (verificationStatus = confirmed) oder nein (verificationStatus = refuted)"
* insert ProfileOnKnownProfile ( AllergyIntolerance, ISiKAllergieUnvertraeglichkeit )
* insert Meta
* insert Version
* insert Publisher
* verificationStatus 1..1
* category = #medication
* code.coding[snomed-ct] = $SCT#419241000 "Antibacterial (substance)"
* code.coding[atc] = $ATC#J01 "Antibiotika zur systemischen Anwendung"
* code.text = "Antibiotikaallergie"
* patient only Reference(AKTIN_PR_patient)

Profile: AKTIN_PR_kontrastmittelallergie
Parent:  ISiKAllergieUnvertraeglichkeit
Id:      aktin-pr-kontrastmittelallergie
Title:   "Kontrastmittelallergie (AKTIN)"
Description: "Abgeleitete Angabe, ob eine Allergie gegen Kontrastmittel besteht (Datenelement 21599)"
* . ^definition = "Kontrastmittelallergie: ja (verificationStatus = confirmed) oder nein (verificationStatus = refuted)"
* insert ProfileOnKnownProfile ( AllergyIntolerance, ISiKAllergieUnvertraeglichkeit )
* insert Meta
* insert Version
* insert Publisher
* verificationStatus 1..1
* category = #medication
* code.coding[snomed-ct] = $SCT#385420005 "Contrast media (substance)"
* code.coding[atc] = $ATC#V08 "Kontrastmittel"
* code.text = "Kontrastmittelallergie"
* patient only Reference(AKTIN_PR_patient)
