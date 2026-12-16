# Untersuchungsregion Bildgebung (AKTIN, Entwurf) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Untersuchungsregion Bildgebung (AKTIN, Entwurf) (Code System) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Untersuchungsregion MRT (Entwurf)](ValueSet-aktin-vs-untersuchungsregion-mrt.md)
* [Untersuchungsregion Röntgen (Entwurf)](ValueSet-aktin-vs-untersuchungsregion-roentgen.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-untersuchungsregion",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-untersuchungsregion",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_untersuchungsregion",
  "title" : "Untersuchungsregion Bildgebung (AKTIN, Entwurf) (Code System)",
  "status" : "draft",
  "experimental" : true,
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
  "description" : "Vorläufige Codes für die Untersuchungsregion der bildgebenden Diagnostik (Datenelemente 20726 und 20729). Die Konzeptlisten haben in ART-DECOR noch keine Codes.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 17,
  "concept" : [{
    "code" : "abdomen",
    "display" : "Abdomen"
  },
  {
    "code" : "knochen",
    "display" : "Knochen"
  },
  {
    "code" : "brust",
    "display" : "Brust"
  },
  {
    "code" : "hws",
    "display" : "Halswirbelsäule"
  },
  {
    "code" : "thorax",
    "display" : "Thorax"
  },
  {
    "code" : "gesicht",
    "display" : "Gesicht"
  },
  {
    "code" : "kopf",
    "display" : "Kopf"
  },
  {
    "code" : "obere-extremitaet",
    "display" : "Obere Extremität"
  },
  {
    "code" : "untere-extremitaet",
    "display" : "Untere Extremität"
  },
  {
    "code" : "lws",
    "display" : "Lumbale Wirbelsäule"
  },
  {
    "code" : "hals",
    "display" : "Hals"
  },
  {
    "code" : "becken",
    "display" : "Becken"
  },
  {
    "code" : "wirbelsaeule",
    "display" : "Wirbelsäule"
  },
  {
    "code" : "bws",
    "display" : "Thorakale Wirbelsäule"
  },
  {
    "code" : "thorakolumbale-ws",
    "display" : "Thorakolumbale Wirbelsäule"
  },
  {
    "code" : "ganze-ws",
    "display" : "Gesamte Wirbelsäule"
  },
  {
    "code" : "ganzkoerper",
    "display" : "Ganzkörper"
  }]
}

```
