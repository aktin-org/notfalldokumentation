// Identifier-Typen für AKTIN, die in den deutschen Basisprofilen und in HL7 v2-0203 fehlen
CodeSystem: AKTIN_CS_identifier_type
Id: aktin-cs-identifier-type
Title: "Identifier-Typen (AKTIN, Entwurf) (Code System)"
Description: "Identifier-Typen der AKTIN Notfalldokumentation, die nicht in v2-0203 oder identifier-type-de-basis enthalten sind"
* ^language = #de-DE
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type"
* ^status = #draft
* ^experimental = true
* ^caseSensitive = true
* ^content = #complete

* #EPI "Episodennummer" "Kennzeichen einer Behandlungsepisode in der Notaufnahme (Datenelement 20093)"
* #EINSATZ "Einsatznummer" "Einsatznummer des Rettungsdienstes, unter der die Leitstelle oder der Rettungsdienst einen Einsatz führt (Notfalleinsatzprotokoll, Datenelement 5007)"
* #PROJEKT "Projekt-ID" "Kennung des Standorts, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel einer Rettungswache (Notfalleinsatzprotokoll, Datenelement 5004)"
