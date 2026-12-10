ValueSet:    AKTIN_VS_mts_indicators_green
Id:          aktin-vs-mts-indicators-green
Title:       "MTS-Indikatoren GRÜN"
Description: "MTS-Indikatoren GRÜN"
* insert Meta
* insert Version
* insert Publisher
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.3.1.195.11.16"
* ^meta.profile = $shareablevalueset
* ^experimental = false

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-mts-indicators where concept is-a #green
