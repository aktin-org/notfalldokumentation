# Status einer Prozedur (Ja / Nein / Unbekannt) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Status einer Prozedur (Ja / Nein / Unbekannt) 

 **References** 

* [CT Abdomen durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-abdomen-durchgefuhrt.md)
* [CT- bzw. MR- bzw. DS-Angiographie (AKTIN)](StructureDefinition-aktin-pr-ct-bzw-mr-bzw-dsangiographie.md)
* [CT HWS durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-hws-durchgefuhrt.md)
* [CT Kopf durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.md)
* [CT Thorax durchgeführt (AKTIN)](StructureDefinition-aktin-pr-ct-thorax-durchgefuhrt.md)
* [Röntgen-Becken durchgeführt (AKTIN)](StructureDefinition-aktin-pr-rontgenbecken-durchgefuhrt.md)
* [Röntgen-Thorax durchgeführt (AKTIN)](StructureDefinition-aktin-pr-rontgenthorax-durchgefuhrt.md)
* [Röntgen-Wirbelsäule durchgeführt (AKTIN)](StructureDefinition-aktin-pr-rontgenwirbelsaule-durchgefuhrt.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prozedur-status",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prozedur-status",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prozedur_status",
  "title" : "Status einer Prozedur (Ja / Nein / Unbekannt)",
  "status" : "active",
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
  "description" : "Eingeschränkter Prozedurstatus für Datenelemente der Form „Wurde … durchgeführt?“: completed = ja, not-done = nein, unknown = unbekannt",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://hl7.org/fhir/event-status",
      "version" : "4.0.1",
      "concept" : [{
        "code" : "completed",
        "display" : "Completed"
      },
      {
        "code" : "not-done",
        "display" : "Not Done"
      },
      {
        "code" : "unknown",
        "display" : "Unknown"
      }]
    }]
  }
}

```
