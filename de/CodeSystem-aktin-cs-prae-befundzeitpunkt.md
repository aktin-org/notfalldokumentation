# Befundzeitpunkt Präklinik (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Befundzeitpunkt Präklinik (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Befundzeitpunkt Präklinik](ValueSet-aktin-vs-prae-befundzeitpunkt.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-prae-befundzeitpunkt",
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_prae_befundzeitpunkt",
  "title" : "Befundzeitpunkt Präklinik (Code System)",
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
  "description" : "Kennzeichnet, ob ein Befund des Notfalleinsatzes zum Erstbefund oder zum Abschlussbefund bei Übergabe gehört. Die Kennzeichnung steht als zusätzliche Kategorie in Observation.category.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "erstbefund",
    "display" : "Erstbefund",
    "definition" : "Erste Messwerte und Befunde beim Eintreffen (Gruppe „Erste Messwerte und Befunde“ des DIVI-Notfalleinsatzprotokolls)"
  },
  {
    "code" : "abschlussbefund",
    "display" : "Abschlussbefund bei Übergabe",
    "definition" : "Abschließende Messwerte und Befunde bei Transport und Übergabe (Gruppe „Abschlussbefunde bei Transport“)"
  }]
}

```
