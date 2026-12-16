// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.5.66, Version 7.1.2, Stand 2026-09-21
CodeSystem: AKTIN_CS_atemunterstuetzung_beatmung
Id: aktin-cs-atemunterstuetzung-beatmung
Title: "Atemunterstützung - Beatmung (Code System)"
Description: "Kodesystem mit den gültigen Kodes der Werteliste „Atemunterstützung - Beatmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atemunterst."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-atemunterstuetzung-beatmung"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.5.66"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* #-1 "keine Atemunterstützung durchgeführt"
* #01 "Sauerstoffgabe (Sonde/Maske)"
* #02 "manuell unterstützte Spontanatmung (Maske/Beutel)"
* #03 "manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel)"
* #04 "maschinell unterstützte Maskenbeatmung (NIV)"
* #05 "maschinelle invasive Beatmung (unterstützt oder kontrolliert)"
* #98 "Sonstige"
