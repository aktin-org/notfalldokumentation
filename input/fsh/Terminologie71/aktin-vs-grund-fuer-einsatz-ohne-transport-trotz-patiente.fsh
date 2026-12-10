// ART-DECOR notap-: 2.16.840.1.113883.2.6.60.9.11.10, Version 7.1.2, Stand 2026-09-21
ValueSet: AKTIN_VS_grund_fuer_einsatz_ohne_transport_trotz_patiente
Id: aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente
Title: "Grund für Einsatz ohne Transport trotz Patientenkontakt"
Description: "Value Set für die Werteliste „Grund für Einsatz ohne Transport trotz Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2))."
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente"
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:2.16.840.1.113883.2.6.60.9.11.10"
* ^status = #draft
* ^experimental = false
* ^copyright = "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI)."

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente
