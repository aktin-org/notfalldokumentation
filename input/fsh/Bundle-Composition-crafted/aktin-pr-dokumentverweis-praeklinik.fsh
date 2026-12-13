// AKTIN Profil - Verweis auf das Notfalleinsatzprotokoll
// http://aktin.org/fhir/StructureDefinition/aktin-pr-dokumentverweis-praeklinik
// Entspricht im CDA-Leitfaden dem Eintrag „Zusätzliche externe Dokumentation“ im Abschnitt „Zusatzmodule“.
Profile: AKTIN_PR_dokumentverweis_praeklinik
Parent:  DocumentReference
Id:      aktin-pr-dokumentverweis-praeklinik
Title:   "Verweis auf das Notfalleinsatzprotokoll (AKTIN)"
Description: "Verweis der Episodenzusammenfassung der Notaufnahme auf die präklinische Episodenzusammenfassung oder das Notfalleinsatzprotokoll des Rettungsdienstes. Die Notaufnahme wiederholt die präklinischen Angaben nicht, sie verweist auf das Dokument."
* . ^definition = "Verweis auf die präklinische Dokumentation des Rettungsdienstes"
* insert Meta
* insert Version
* insert Publisher
* masterIdentifier MS
* masterIdentifier ^short = "Kennung des präklinischen Dokuments, zum Beispiel Bundle.identifier der präklinischen Episodenzusammenfassung"
* status MS
* type 1..1 MS
* type = $LOINC#67796-3 "EMS patient care report - version 3 Document NEMSIS"
* type ^short = "Rettungsdienstprotokoll (LOINC 67796-3)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* date MS
* description MS
* content MS
* content.attachment MS
* content.attachment.contentType MS
* content.attachment.url MS
* content.attachment.url ^short = "Adresse, unter der das Dokument abrufbar ist"
* context MS
* context.encounter 0..1 MS
* context.encounter only Reference(AKTIN_PR_prae_einsatz)
* context.encounter ^short = "Einsatz des Rettungsdienstes. Eine logische Referenz mit der Einsatznummer in Reference.identifier ist zulässig."
* context.period MS
* context.period ^short = "Einsatzzeitraum"
