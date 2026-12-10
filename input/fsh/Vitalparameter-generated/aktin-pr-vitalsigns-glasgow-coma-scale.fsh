// AKTIN Profil - Glasgow Coma Scale (GCS)
// http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale
// FHIR Core Type: Observation
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.10007
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.13
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.14
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.16
// ART-DECOR Scenario/Dataset Item#: 2.16.840.1.113883.2.6.60.3.2.9.17
Profile: AKTIN_PR_vitalsigns_glasgow_coma_scale
Parent:  ISiKGCS
Id:      aktin-pr-vitalsigns-glasgow-coma-scale
Title:   "Glasgow Coma Scale (GCS)"
Description: "Glasgow Coma Scale (GCS) mit Summe und Einzelwerten"
* . ^definition = "Glasgow Coma Scale (GCS): Summe (Datenelement 17) und Einzelwerte Augenöffnen (13), verbale Antwort (14), motorische Antwort (16)"
* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"
* insert Meta
* insert Version
* insert Publisher
* insert ProfileOnKnownProfile ( Observation, ISiKGCS )
* code.coding[snomed] = $SCT#248241002 "Glasgow coma score (observable entity)"
* code.text =  "Glasgow Coma Scale (GCS)"
* value[x] ^short = "GCS Summe (Datenelement 17)"
* component[Eye] ^short = "GCS Augenöffnen (Datenelement 13)"
* component[Verbal] ^short = "GCS verbale Antwort (Datenelement 14)"
* component[Motor] ^short = "GCS motorische Antwort (Datenelement 16)"
