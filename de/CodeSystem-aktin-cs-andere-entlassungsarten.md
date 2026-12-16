# Andere Entlassungsarten (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Andere Entlassungsarten (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Typ Entlassung](ValueSet-aktin-vs-discharge-disposition.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-andere-entlassungsarten",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2015-09-18T00:00:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-andere-entlassungsarten",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.56"
  }],
  "version" : "2.0.0",
  "name" : "Andere_entlassungsarten",
  "title" : "Andere Entlassungsarten (Code System)",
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
  "description" : "Entlassungsart (discharge disposition code) für \"kein Arztkontakt\" - AKTIN Notfalldokumentation",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : false,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "6",
    "display" : "Kein Arztkontakt"
  }]
}

```
