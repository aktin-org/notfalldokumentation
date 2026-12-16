ValueSet: AKTIN_VS_untersuchungsregion_roentgen
Id: aktin-vs-untersuchungsregion-roentgen
Title: "Untersuchungsregion Röntgen (Entwurf)"
Description: "Untersuchungsregion des Röntgens nach der Konzeptliste des Datenelements 20729"
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-untersuchungsregion-roentgen"
* ^status = #draft
* ^experimental = true
* insert SNOMEDCopyrightForVS

* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#abdomen "Abdomen"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#thorax "Thorax"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#kopf "Kopf"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#obere-extremitaet "Obere Extremität"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#untere-extremitaet "Untere Extremität"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#ganze-ws "Gesamte Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#hws "Halswirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#bws "Thorakale Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#lws "Lumbale Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#thorakolumbale-ws "Thorakolumbale Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#hals "Hals"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#becken "Becken"
* $SCT#74964007 "Other (qualifier value)"
* $SCT#74964007 ^designation[0].language = #de-DE
* $SCT#74964007 ^designation[0].value = "Sonstige Entlassung"
