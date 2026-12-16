# Lagerungs- und Rettungstechnik (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Lagerungs- und Rettungstechnik (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Lagerungs- und Rettungstechnik](ValueSet-aktin-vs-lagerungs-und-rettungstechnik.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-lagerungs-und-rettungstechnik",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lagerungs-und-rettungstechnik",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.71"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_lagerungs_und_rettungstechnik",
  "title" : "Lagerungs- und Rettungstechnik (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lagerungs- und Rettungstechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: LagTrans.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 15,
  "concept" : [{
    "code" : "-1",
    "display" : "keine Lagerungs- und Rettungstechnik"
  },
  {
    "code" : "01",
    "display" : "OK Hochlagerung"
  },
  {
    "code" : "02",
    "display" : "Flachlagerung"
  },
  {
    "code" : "03",
    "display" : "Schocklagerung"
  },
  {
    "code" : "04",
    "display" : "stabile Seitenlage"
  },
  {
    "code" : "05",
    "display" : "sitzender Transport"
  },
  {
    "code" : "06",
    "display" : "Cervicalstütze/HWS-Immobilisation"
  },
  {
    "code" : "07",
    "display" : "Spineboard"
  },
  {
    "code" : "08",
    "display" : "Schaufeltrage"
  },
  {
    "code" : "09",
    "display" : "Vakuummatratze"
  },
  {
    "code" : "10",
    "display" : "(Extremitäten-)Schienung"
  },
  {
    "code" : "11",
    "display" : "Reposition"
  },
  {
    "code" : "12",
    "display" : "Verband"
  },
  {
    "code" : "13",
    "display" : "Beckenschlinge"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
