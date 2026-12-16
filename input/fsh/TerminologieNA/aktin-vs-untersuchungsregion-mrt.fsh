// Die Konzeptliste in ART-DECOR führt "Untere Extremität" zweimal. Hier nur einmal aufgenommen.
ValueSet: AKTIN_VS_untersuchungsregion_mrt
Id: aktin-vs-untersuchungsregion-mrt
Title: "Untersuchungsregion MRT (Entwurf)"
Description: "Untersuchungsregion der Magnetresonanztomographie nach der Konzeptliste des Datenelements 20726"
* insert Meta
* insert AKTIN_CS_VS_Version
* insert Publisher
* ^meta.profile = $shareablevalueset
* ^url = "http://aktin.org/fhir/ValueSet/aktin-vs-untersuchungsregion-mrt"
* ^status = #draft
* ^experimental = true
* insert SNOMEDCopyrightForVS

* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#abdomen "Abdomen"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#knochen "Knochen"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#brust "Brust"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#hws "Halswirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#thorax "Thorax"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#gesicht "Gesicht"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#kopf "Kopf"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#untere-extremitaet "Untere Extremität"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#lws "Lumbale Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#hals "Hals"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#becken "Becken"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#wirbelsaeule "Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#bws "Thorakale Wirbelsäule"
* http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion#ganzkoerper "Ganzkörper"
* $SCT#74964007 "Other (qualifier value)"
* $SCT#74964007 ^designation[0].language = #de-DE
* $SCT#74964007 ^designation[0].value = "Sonstige Entlassung"
