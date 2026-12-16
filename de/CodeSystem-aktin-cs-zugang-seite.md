# Zugang Seite (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Zugang Seite (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Zugang Seite](ValueSet-aktin-vs-zugang-seite.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-zugang-seite",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zugang-seite",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.77"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_zugang_seite",
  "title" : "Zugang Seite (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Seite“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangSeite.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 4,
  "concept" : [{
    "code" : "01",
    "display" : "links"
  },
  {
    "code" : "02",
    "display" : "rechts"
  },
  {
    "code" : "03",
    "display" : "keine Seite"
  },
  {
    "code" : "97",
    "display" : "unbekannt"
  }]
}

```
