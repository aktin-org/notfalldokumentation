# Referral actions (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Referral actions (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Typ Verlegung](ValueSet-aktin-vs-referral-actions.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-referral-actions",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2015-11-17T00:00:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-referral-actions",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.53"
  }],
  "version" : "2.0.0",
  "name" : "Referral_actions",
  "title" : "Referral actions (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-23T13:59:39+00:00",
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
  "description" : "Referral actions",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : false,
  "content" : "complete",
  "count" : 7,
  "property" : [{
    "code" : "status",
    "uri" : "http://hl7.org/fhir/concept-properties#status",
    "description" : "A code that indicates the status of the concept. Values found in this version of the code system are: draft",
    "type" : "code"
  }],
  "concept" : [{
    "code" : "1",
    "display" : "intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "2",
    "display" : "extern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...)",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "3",
    "display" : "intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "4",
    "display" : "extern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke)",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "5",
    "display" : "intern: Normalstation",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "6",
    "display" : "extern: Normalstation",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  },
  {
    "code" : "7",
    "display" : "intern: Beobachtungsstation der Notaufnahme/INZ",
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    }]
  }]
}

```
