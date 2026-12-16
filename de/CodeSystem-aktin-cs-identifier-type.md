# Identifier-Typen (AKTIN, Entwurf) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Identifier-Typen (AKTIN, Entwurf) (Code System) (Experimentell) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-identifier-type",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-identifier-type",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_identifier_type",
  "title" : "Identifier-Typen (AKTIN, Entwurf) (Code System)",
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
  "description" : "Identifier-Typen der AKTIN Notfalldokumentation, die nicht in v2-0203 oder identifier-type-de-basis enthalten sind",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "EPI",
    "display" : "Episodennummer",
    "definition" : "Kennzeichen einer Behandlungsepisode in der Notaufnahme (Datenelement 20093)"
  },
  {
    "code" : "EINSATZ",
    "display" : "Einsatznummer",
    "definition" : "Einsatznummer des Rettungsdienstes, unter der die Leitstelle oder der Rettungsdienst einen Einsatz führt (Notfalleinsatzprotokoll, Datenelement 5007)"
  },
  {
    "code" : "PROJEKT",
    "display" : "Projekt-ID",
    "definition" : "Kennung des Standorts, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel einer Rettungswache (Notfalleinsatzprotokoll, Datenelement 5004)"
  }]
}

```
