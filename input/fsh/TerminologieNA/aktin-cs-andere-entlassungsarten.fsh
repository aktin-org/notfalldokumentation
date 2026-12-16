CodeSystem: Andere_entlassungsarten
Id: aktin-cs-andere-entlassungsarten
Title: "Andere Entlassungsarten (Code System)"
Description: "Entlassungsart (discharge disposition code) für \"kein Arztkontakt\" - AKTIN Notfalldokumentation"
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

* ^count = 1

// Anzeigename korrigiert am 16.12.2026: Der Code steht laut Beschreibung des Code Systems für „kein Arztkontakt“.
// „Entlassung gegen ärztlichen Rat“ trägt in der Werteliste der Entlassungsarten den SNOMED-CT-Code 225928004.
* #6 "Kein Arztkontakt"