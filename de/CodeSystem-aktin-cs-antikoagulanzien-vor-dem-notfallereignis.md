# Antikoagulanzien vor dem Notfallereignis (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Antikoagulanzien vor dem Notfallereignis (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Antikoagulanzien vor dem Notfallereignis](ValueSet-aktin-vs-antikoagulanzien-vor-dem-notfallereignis.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-antikoagulanzien-vor-dem-notfallereignis",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-antikoagulanzien-vor-dem-notfallereignis",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.23"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_antikoagulanzien_vor_dem_notfallereignis",
  "title" : "Antikoagulanzien vor dem Notfallereignis (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Antikoagulanzien vor dem Notfallereignis“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AntikoagulanzienVorEreignis.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht bekannt"
  },
  {
    "code" : "01",
    "display" : "TZ-Aggregationshemmer"
  },
  {
    "code" : "02",
    "display" : "Vit.K Antagonist"
  },
  {
    "code" : "03",
    "display" : "Heparin(oide)"
  },
  {
    "code" : "04",
    "display" : "DOAK Thrombinhemmer"
  },
  {
    "code" : "05",
    "display" : "DOAK Xa-Hemmer"
  },
  {
    "code" : "99",
    "display" : "Sonstige bzw. unklar welche"
  }]
}

```
