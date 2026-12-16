// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.5.30, Version 7.1.2, Stand 2026-09-21
CodeSystem: AKTIN_CS_ekg_befund
Id: aktin-cs-ekg-befund
Title: "EKG-Befund (Code System)"
Description: "Kodesystem mit den gültigen Kodes der Werteliste „EKG-Befund“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EKGBefund1, EKGBefund2."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.5.30"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* #-1 "kein EKG durchgeführt"
* #01 "Sinusrhythmus"
* #02 "absolute Arrhythmie"
* #03 "AV-Block II"
* #04 "AV-Block III"
* #05 "schmale QRS-Tachykardie"
* #06 "breite QRS-Tachykardie"
* #07 "Kammerflimmern"
* #08 "pulslose elektrische Aktivität"
* #09 "Asystolie"
* #10 "Schrittmacherrhythmus"
* #11 "signifikante ST-Hebungen"
* #12 "Schenkelblock"
* #98 "Sonstige"
* #99 "nicht durchführbar/nicht beurteilbar"
