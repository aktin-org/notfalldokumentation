# Rettungsdienstlicher Transport (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Rettungsdienstlicher Transport (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Rettungsdienstlicher Transport](ValueSet-aktin-vs-rettungsdienstlicher-transport.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-rettungsdienstlicher-transport",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-rettungsdienstlicher-transport",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.8"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_rettungsdienstlicher_transport",
  "title" : "Rettungsdienstlicher Transport (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Rettungsdienstlicher Transport“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: RDTransport.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 10,
  "concept" : [{
    "code" : "01",
    "display" : "kein Patiententransport, trotz Patientenkontakt"
  },
  {
    "code" : "02",
    "display" : "kein Patiententransport, da kein Patientenkontakt"
  },
  {
    "code" : "03",
    "display" : "Transport durch RTW"
  },
  {
    "code" : "04",
    "display" : "Transport durch NAW"
  },
  {
    "code" : "05",
    "display" : "Transport durch RTH / ITH"
  },
  {
    "code" : "06",
    "display" : "Transport durch KTW"
  },
  {
    "code" : "07",
    "display" : "Transport durch N-KTW"
  },
  {
    "code" : "08",
    "display" : "Transport durch S-RTW"
  },
  {
    "code" : "09",
    "display" : "Transport durch ITW"
  },
  {
    "code" : "98",
    "display" : "Transport durch sonstige Rettungsmittel"
  }]
}

```
