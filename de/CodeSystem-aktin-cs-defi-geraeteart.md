# Defi Geräteart (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Defi Geräteart (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Defi Geräteart](ValueSet-aktin-vs-defi-geraeteart.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-defi-geraeteart",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-defi-geraeteart",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.81"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_defi_geraeteart",
  "title" : "Defi Geräteart (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Defi Geräteart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: DefiArtGeraet.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "01",
    "display" : "Defibrillation"
  },
  {
    "code" : "02",
    "display" : "Kardioversion"
  },
  {
    "code" : "03",
    "display" : "Defi"
  },
  {
    "code" : "04",
    "display" : "AED"
  },
  {
    "code" : "05",
    "display" : "publicAED"
  }]
}

```
