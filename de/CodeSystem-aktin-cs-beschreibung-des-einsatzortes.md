# Beschreibung des Einsatzortes (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Beschreibung des Einsatzortes (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Beschreibung des Einsatzortes](ValueSet-aktin-vs-beschreibung-des-einsatzortes.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-beschreibung-des-einsatzortes",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beschreibung-des-einsatzortes",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.7"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_beschreibung_des_einsatzortes",
  "title" : "Beschreibung des Einsatzortes (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beschreibung des Einsatzortes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EinsatzortTyp.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 14,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht dokumentiert"
  },
  {
    "code" : "01",
    "display" : "Wohnung"
  },
  {
    "code" : "02",
    "display" : "Pflegeeinrichtung"
  },
  {
    "code" : "03",
    "display" : "Arbeitsplatz"
  },
  {
    "code" : "04",
    "display" : "Arztpraxis"
  },
  {
    "code" : "05",
    "display" : "Straße"
  },
  {
    "code" : "06",
    "display" : "öffentlicher Raum"
  },
  {
    "code" : "07",
    "display" : "Krankenhaus"
  },
  {
    "code" : "08",
    "display" : "Massenveranstaltung"
  },
  {
    "code" : "09",
    "display" : "Bildungseinrichtung"
  },
  {
    "code" : "10",
    "display" : "Sportstätte"
  },
  {
    "code" : "11",
    "display" : "Geburtshaus/-einrichtung"
  },
  {
    "code" : "12",
    "display" : "unwegsames Gelände"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
