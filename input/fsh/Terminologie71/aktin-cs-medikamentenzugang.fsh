// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.5.67, Version 7.1.2, Stand 2026-09-21
CodeSystem: AKTIN_CS_medikamentenzugang
Id: aktin-cs-medikamentenzugang
Title: "Medikamentenzugang (Code System)"
Description: "Kodesystem mit den gültigen Kodes der Werteliste „Medikamentenzugang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: CirculationZugang."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamentenzugang"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.5.67"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* #-1 "kein Zugang gelegt"
* #01 "PVK"
* #02 "ZVK"
* #03 "Shaldon- oder anderer großlumiger Katheter"
* #04 "IO Punktion"
* #97 "Zugang vorhanden/durch Andere"
* #98 "Sonstige"
