// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.5.92, Version 7.1.2, Stand 2026-09-21
CodeSystem: AKTIN_CS_zustand_vor_eintritt_des_notfalls
Id: aktin-cs-zustand-vor-eintritt-des-notfalls
Title: "Zustand vor Eintritt des Notfalls (Code System)"
Description: "Kodesystem mit den gültigen Kodes der Werteliste „Zustand vor Eintritt des Notfalls“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: PreEmergencyStatus."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-zustand-vor-eintritt-des-notfalls"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.5.92"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* #01 "ohne Vorerkrankungen (VE)"
* #02 "VE ohne nennenswerte Einschränkung des tgl. Lebens"
* #03 "VE mit nennenswerter Einschränkung des tgl. Lebens"
* #04 "normales tgl. Leben unmöglich"
* #05 "Pat. wird in den nächsten 24 Std. sterben, mit und ohne medizinische/-r Hilfe"
* #99 "nicht bekannt"
