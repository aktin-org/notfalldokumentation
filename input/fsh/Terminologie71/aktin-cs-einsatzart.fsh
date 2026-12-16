// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.5.4, Version 7.1.2, Stand 2026-09-21
CodeSystem: AKTIN_CS_einsatzart
Id: aktin-cs-einsatzart
Title: "Einsatzart (Code System)"
Description: "Kodesystem mit den gültigen Kodes der Werteliste „Einsatzart“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EinsatzArt."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-einsatzart"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.5.4"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* #01 "Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA"
* #02 "Notfallrettung - Primäreinsatz nur mit TNA"
* #03 "Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA"
* #04 "Notfallrettung - Primäreinsatz ohne NA"
* #05 "Notfallrettung - Verlegung nur mit (physisch anwesendem) NA"
* #06 "Notfallrettung - Verlegung nur mit TNA"
* #07 "Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA"
* #08 "Notfallrettung - Verlegung ohne NA"
* #09 "Intensivtransport"
* #10 "Krankentransport"
* #11 "Dienstfahrt"
* #12 "Pause"
