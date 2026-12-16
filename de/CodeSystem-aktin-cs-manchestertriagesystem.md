# Manchester-Triage-System (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Manchester-Triage-System (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Manchestertriagesystem](ValueSet-aktin-vs-manchestertriagesystem.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-manchestertriagesystem",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2015-03-03T00:00:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-manchestertriagesystem",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.5.438"
  }],
  "version" : "2.0.0",
  "name" : "Manchestertriagesystem",
  "title" : "Manchester-Triage-System (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-16T13:05:20+00:00",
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
  "description" : "Manchester-Triage-System",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "content" : "complete",
  "count" : 5,
  "property" : [{
    "code" : "status",
    "uri" : "http://hl7.org/fhir/concept-properties#status",
    "description" : "A code that indicates the status of the concept. Values found in this version of the code system are: active",
    "type" : "code"
  },
  {
    "code" : "effectiveDate",
    "uri" : "http://hl7.org/fhir/concept-properties#effectiveDate",
    "description" : "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'",
    "type" : "dateTime"
  }],
  "concept" : [{
    "code" : "1",
    "display" : "sofort - rot - 0 Minuten",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-03-03"
    }]
  },
  {
    "code" : "2",
    "display" : "sehr dringend - orange - 10 Minuten",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-03-03"
    }]
  },
  {
    "code" : "3",
    "display" : "dringend - gelb - 30 Minuten",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-03-03"
    }]
  },
  {
    "code" : "4",
    "display" : "normal - grün - 90 Minuten",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-03-03"
    }]
  },
  {
    "code" : "5",
    "display" : "nicht dringend - blau - 120 Minuten",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-03-03"
    }]
  }]
}

```
