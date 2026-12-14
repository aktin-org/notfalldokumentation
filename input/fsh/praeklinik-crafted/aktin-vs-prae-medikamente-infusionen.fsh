// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
ValueSet: AKTIN_VS_prae_medikamente_infusionen
Id: aktin-vs-prae-medikamente-infusionen
Title: "Medikamente und Infusionen (DIVI/MIND 7.1)"
Description: "Alle Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation 7.1.2 (7.1 R2). Die Codes verbinden Wirkstoff und Applikationsweg."
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^status = #draft
* ^experimental = false
* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente
* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen
