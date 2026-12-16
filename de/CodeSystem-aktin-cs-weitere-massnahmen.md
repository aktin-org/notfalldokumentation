# weitere Massnahmen (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: weitere Massnahmen (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [weitere Massnahmen](ValueSet-aktin-vs-weitere-massnahmen.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-weitere-massnahmen",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-weitere-massnahmen",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.82"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_weitere_massnahmen",
  "title" : "weitere Massnahmen (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „weitere Massnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: MassnahmenWeitere.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 12,
  "concept" : [{
    "code" : "01",
    "display" : "Impella"
  },
  {
    "code" : "02",
    "display" : "IABP"
  },
  {
    "code" : "03",
    "display" : "ECMO"
  },
  {
    "code" : "04",
    "display" : "Thoraxdrainage rechts"
  },
  {
    "code" : "05",
    "display" : "Thoraxdrainage links"
  },
  {
    "code" : "06",
    "display" : "Entlastungspunktion rechts"
  },
  {
    "code" : "07",
    "display" : "Entlastungspunktion links"
  },
  {
    "code" : "08",
    "display" : "Thorakotomie"
  },
  {
    "code" : "09",
    "display" : "Thoraxverschlusspflaster"
  },
  {
    "code" : "10",
    "display" : "Magensonde"
  },
  {
    "code" : "11",
    "display" : "Blasenkatheter"
  },
  {
    "code" : "12",
    "display" : "besondere Hygienemaßnahmen"
  }]
}

```
