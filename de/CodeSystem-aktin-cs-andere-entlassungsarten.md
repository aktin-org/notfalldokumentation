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
  "description" : "Entlassungsarten (discharge disposition codes) der AKTIN Notfalldokumentation. In FHIR wird nur der Code 6 „Kein Arztkontakt“ verwendet. Die Codes 1 bis 5 gelten nur noch in der CDA-Transitionsversion und sind in FHIR durch SNOMED-CT-Codes ersetzt.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : false,
  "content" : "complete",
  "count" : 6,
  "property" : [{
    "code" : "status",
    "uri" : "http://hl7.org/fhir/concept-properties#status",
    "description" : "Status des Konzepts. Werte in dieser Version: active, deprecated",
    "type" : "code"
  }],
  "concept" : [{
    "code" : "6",
    "display" : "Kein Arztkontakt",
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    }]
  },
  {
    "code" : "1",
    "display" : "Tod",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    }]
  },
  {
    "code" : "2",
    "display" : "Entlassung gegen ärztlichen Rat",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    }]
  },
  {
    "code" : "3",
    "display" : "Behandlung durch Pat. abgebrochen",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    }]
  },
  {
    "code" : "4",
    "display" : "Entlassung nach Hause",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    }]
  },
  {
    "code" : "5",
    "display" : "Entlassung zu weiterbehandelnden Arzt",
    "definition" : "Nur noch in der CDA-Transitionsversion gültig. In FHIR durch einen SNOMED-CT-Code ersetzt (ConceptMap aktin-cm-cda-fhir-entlassung).",
    "property" : [{
      "code" : "status",
      "valueCode" : "deprecated"
    }]
  }]
}

```
