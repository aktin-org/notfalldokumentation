CodeSystem: Andere_entlassungsarten
Id: aktin-cs-andere-entlassungsarten
Title: "Andere Entlassungsarten (Code System)"
Description: "Entlassungsarten (discharge disposition codes) der AKTIN Notfalldokumentation. In FHIR wird nur der Code 6 „Kein Arztkontakt“ verwendet. Die Codes 1 bis 5 gelten nur noch in der CDA-Transitionsversion und sind in FHIR durch SNOMED-CT-Codes ersetzt."
* ^language = #de-DE
* insert Meta
* insert Version
* insert Publisher
* ^meta.profile = $shareablecodesystem
* ^content = #complete
* ^experimental = false

* ^extension.url = "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod"
* ^extension.valuePeriod.start = "2015-09-18T00:00:00+02:00"

* ^identifier.use = #official
* ^identifier.system = "urn:ietf:rfc:3986"
* ^identifier.value = "urn:oid:1.2.276.0.76.3.1.195.5.56"

* ^version = "2015-09-18T00:00:00"
* ^status = #draft

* ^experimental = false

* ^caseSensitive = false

* ^content = #complete

* ^count = 6

* ^property[0].code = #status
* ^property[0].uri = "http://hl7.org/fhir/concept-properties#status"
* ^property[0].description = "Status des Konzepts. Werte in dieser Version: active, deprecated"
* ^property[0].type = #code

// Anzeigename korrigiert am 16.12.2026: Der Code steht laut Beschreibung des Code Systems für „kein Arztkontakt“.
// „Entlassung gegen ärztlichen Rat“ trägt in der Werteliste der Entlassungsarten den SNOMED-CT-Code 225928004.
* #6 "Kein Arztkontakt"
* #6 ^property[0].code = #status
* #6 ^property[0].valueCode = #active

// Ergänzt am 20.12.2026: Die Codes 1 bis 5 stehen in der Werteliste „Discharge Disposition Codes“ (1.2.276.0.76.11.56) in der Version vom 2015-11-17,
// die die CDA-Transitionsversion bindet. In der FHIR-Werteliste sind sie durch SNOMED-CT-Codes ersetzt, siehe ConceptMap aktin-cm-cda-fhir-entlassung.
* #1 "Tod" "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung)."
* #1 ^property[0].code = #status
* #1 ^property[0].valueCode = #deprecated
* #2 "Entlassung gegen ärztlichen Rat" "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung)."
* #2 ^property[0].code = #status
* #2 ^property[0].valueCode = #deprecated
* #3 "Behandlung durch Pat. abgebrochen" "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung)."
* #3 ^property[0].code = #status
* #3 ^property[0].valueCode = #deprecated
* #4 "Entlassung nach Hause" "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung)."
* #4 ^property[0].code = #status
* #4 ^property[0].valueCode = #deprecated
* #5 "Entlassung zu weiterbehandelnden Arzt" "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung)."
* #5 ^property[0].code = #status
* #5 ^property[0].valueCode = #deprecated