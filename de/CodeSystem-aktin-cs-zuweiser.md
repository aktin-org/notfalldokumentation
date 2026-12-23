# Zuweiser (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Zuweiser (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Zuweiser](ValueSet-aktin-vs-referral-setting.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-zuweiser",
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
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zuweiser",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.5.440"
  }],
  "version" : "2.0.0",
  "name" : "Zuweiser",
  "title" : "Zuweiser (Code System)",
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
  "description" : "Zuweiser der AKTIN Notfalldokumentation. In FHIR werden nur KVNPIK und KVNDAK verwendet. Die übrigen Codes gelten nur noch in der CDA-Transitionsversion und sind in FHIR durch SNOMED-CT-Codes ersetzt.",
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
    "description" : "A code that indicates the status of the concept. Values found in this version of the code system are: active, deprecated",
    "type" : "code"
  },
  {
    "code" : "effectiveDate",
    "uri" : "http://hl7.org/fhir/concept-properties#effectiveDate",
    "description" : "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'",
    "type" : "dateTime"
  }],
  "concept" : [{
    "code" : "KVNPIK",
    "display" : "KV-Notfallpraxis am Krankenhaus",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "KVNDAK",
    "display" : "KV-Notdienst außerhalb des Krankenhauses",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "VAP",
    "display" : "Vertragsarzt/Praxis",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-zuweiser).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "RD",
    "display" : "Rettungsdienst",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-zuweiser).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "NA",
    "display" : "Notarzt",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-zuweiser).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "KLINV",
    "display" : "Klinik/Verlegung",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-zuweiser).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  },
  {
    "code" : "NPHYS",
    "display" : "Zuweisung nicht durch Arzt",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-zuweiser).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2015-09-18"
    }]
  }]
}

```
