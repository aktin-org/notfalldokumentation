// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
CodeSystem: AKTIN_CS_prae_befundzeitpunkt
Id: aktin-cs-prae-befundzeitpunkt
Title: "Befundzeitpunkt Präklinik (Code System)"
Description: "Kennzeichnet, ob ein Befund des Notfalleinsatzes zum Erstbefund oder zum Abschlussbefund bei Übergabe gehört. Die Kennzeichnung steht als zusätzliche Kategorie in Observation.category."
* ^language = #de-DE
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^url = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #erstbefund "Erstbefund" "Erste Messwerte und Befunde beim Eintreffen (Gruppe „Erste Messwerte und Befunde“ des DIVI-Notfalleinsatzprotokolls)"
* #abschlussbefund "Abschlussbefund bei Übergabe" "Abschließende Messwerte und Befunde bei Transport und Übergabe (Gruppe „Abschlussbefunde bei Transport“)"

ValueSet: AKTIN_VS_prae_befundzeitpunkt
Id: aktin-vs-prae-befundzeitpunkt
Title: "Befundzeitpunkt Präklinik"
Description: "Erstbefund oder Abschlussbefund bei Übergabe"
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^status = #draft
* ^experimental = false
* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt
