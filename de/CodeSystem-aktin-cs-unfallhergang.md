# Unfallhergang (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Unfallhergang (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Unfallhergang](ValueSet-aktin-vs-unfallhergang.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-unfallhergang",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-unfallhergang",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.57"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_unfallhergang",
  "title" : "Unfallhergang (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallhergang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallhergang.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 22,
  "concept" : [{
    "code" : "01",
    "display" : "PKW-Insasse"
  },
  {
    "code" : "02",
    "display" : "LKW-Insasse"
  },
  {
    "code" : "03",
    "display" : "Bus-Insasse"
  },
  {
    "code" : "04",
    "display" : "Motorradfahrer/-sozius"
  },
  {
    "code" : "05",
    "display" : "Fahrrad"
  },
  {
    "code" : "06",
    "display" : "unterstütztes Fahrrad (E-Bike/Pedelec)"
  },
  {
    "code" : "07",
    "display" : "E-Scooter"
  },
  {
    "code" : "08",
    "display" : "Fußgänger angefahren"
  },
  {
    "code" : "09",
    "display" : "sonstiger Verkehrsunfall"
  },
  {
    "code" : "10",
    "display" : "(Ab)Sturz mit Fallhöhe mehr als 3m (Kinder jünger als 2 Jahre: Fallhöhe mehr als 90cm, Kinder 2-14 Jahre: Fallhöhe mehr als 1,5m)"
  },
  {
    "code" : "11",
    "display" : "(Ab)Sturz mit Fallhöhe maximal 3m (Kinder jünger als 2 Jahre: Fallhöhe maximal 90cm, Kinder 2-14 Jahre: Fallhöhe maximal 1,5m)"
  },
  {
    "code" : "12",
    "display" : "ebenerdiger Sturz"
  },
  {
    "code" : "13",
    "display" : "Schlagverletzung (Gegenstand, Ast,…)"
  },
  {
    "code" : "14",
    "display" : "Schussverletzung"
  },
  {
    "code" : "15",
    "display" : "Stichverletzung"
  },
  {
    "code" : "16",
    "display" : "Gewaltverbrechen"
  },
  {
    "code" : "17",
    "display" : "Explosion/Verpuffung (thermomech. Kombiverletzung)"
  },
  {
    "code" : "18",
    "display" : "Verschüttung"
  },
  {
    "code" : "19",
    "display" : "Arbeitsunfall"
  },
  {
    "code" : "20",
    "display" : "Sportunfall"
  },
  {
    "code" : "98",
    "display" : "andere Unfallarten"
  },
  {
    "code" : "99",
    "display" : "nicht bekannt"
  }]
}

```
