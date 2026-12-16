# nicht gemessen / nicht beurteilbar (Variante 2) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: nicht gemessen / nicht beurteilbar (Variante 2) (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [nicht gemessen / nicht beurteilbar (Variante 2)](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-nicht-gemessen-nicht-beurteilbar-2",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-nicht-gemessen-nicht-beurteilbar-2",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.32"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_nicht_gemessen_nicht_beurteilbar_2",
  "title" : "nicht gemessen / nicht beurteilbar (Variante 2) (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-14",
  "publisher" : "AKTIN e.V.",
  "contact" : [{
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org"
    }]
  },
  {
    "name" : "AKTIN e.V.",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.aktin.org/"
    }]
  }],
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atemfrequenz1, Schmerzempfinden1, Atemfrequenz2, Schmerzempfinden2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht gemessen"
  },
  {
    "code" : "99",
    "display" : "nicht beurteilbar"
  }]
}

```
