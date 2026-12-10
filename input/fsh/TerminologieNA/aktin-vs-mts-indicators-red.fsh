ValueSet:    AKTIN_VS_mts_indicators_red
Id:          aktin-vs-mts-indicators-red
Title:       "MTS-Indikatoren ROT"
Description: "MTS-Indikatoren ROT"
* insert Meta
* insert Version
* insert Publisher
* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.3.1.195.11.13"
* ^meta.profile = $shareablevalueset
* ^experimental = false

* include codes from system http://aktin.org/fhir/CodeSystem/aktin-cs-mts-indicators where concept is-a #red
