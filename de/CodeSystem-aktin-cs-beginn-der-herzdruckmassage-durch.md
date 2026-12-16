# Beginn der Herzdruckmassage durch (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Beginn der Herzdruckmassage durch (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Beginn der Herzdruckmassage durch](ValueSet-aktin-vs-beginn-der-herzdruckmassage-durch.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-beginn-der-herzdruckmassage-durch",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-beginn-der-herzdruckmassage-durch",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.97"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_beginn_der_herzdruckmassage_durch",
  "title" : "Beginn der Herzdruckmassage durch (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beginn der Herzdruckmassage durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZCHDM.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 9,
  "concept" : [{
    "code" : "-1",
    "display" : "keine Herzdruckmassage durchgeführt"
  },
  {
    "code" : "01",
    "display" : "Ersthelfende"
  },
  {
    "code" : "02",
    "display" : "aktivierte Ersthelfende (z.B. App-Ersthelfende)"
  },
  {
    "code" : "03",
    "display" : "First Responder"
  },
  {
    "code" : "04",
    "display" : "KTW-Besatzung"
  },
  {
    "code" : "05",
    "display" : "RTW-Besatzung"
  },
  {
    "code" : "06",
    "display" : "NA-Rettungsmittel"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  },
  {
    "code" : "99",
    "display" : "nicht bekannt"
  }]
}

```
