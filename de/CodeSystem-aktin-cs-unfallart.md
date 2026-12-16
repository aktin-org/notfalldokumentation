# Unfallart (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Unfallart (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Unfallart](ValueSet-aktin-vs-unfallart.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-unfallart",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-unfallart",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.62"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_unfallart",
  "title" : "Unfallart (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallhergang2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 8,
  "concept" : [{
    "code" : "01",
    "display" : "Fraktur von > 2 gr. Röhrenknochen"
  },
  {
    "code" : "02",
    "display" : "Verätzung"
  },
  {
    "code" : "03",
    "display" : "Einklemmung"
  },
  {
    "code" : "04",
    "display" : "Inhalationstrauma"
  },
  {
    "code" : "05",
    "display" : "Elektrounfall"
  },
  {
    "code" : "06",
    "display" : "(Beinahe-)Ertrinken"
  },
  {
    "code" : "07",
    "display" : "Tauchunfall"
  },
  {
    "code" : "08",
    "display" : "Hochrasanztrauma"
  }]
}

```
