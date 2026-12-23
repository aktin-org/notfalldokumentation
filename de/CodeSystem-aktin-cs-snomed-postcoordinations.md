# SNOMED-CT Postkoordinierte Terme (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: SNOMED-CT Postkoordinierte Terme (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Aufenthaltsorte](ValueSet-aktin-vs-aufenthaltsorte.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-snomed-postcoordinations",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2023-12-30T00:00:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-snomed-postcoordinations",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.99"
  }],
  "version" : "2.0.0",
  "name" : "Snomed_postcoordinations",
  "title" : "SNOMED-CT Postkoordinierte Terme (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-23T15:05:07+00:00",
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
  "description" : "Dieses Codessystem umfasst SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation.\n\n**Hintergrund**\n\nIn der Notfalldokumentation werden SNOMED-CT Postkoordinierte Terme verwendet, was an sich kein problem darstellt, wenn diese als \"String-Konstanten\" in Value Sets oder                     Terminologieassoziationen aufgefasst werden. Allerdings sind die meisten dieser Begriffe Kandidaten, um in SNOMED International als präkoordinierte aufgenommen zu werden. Um eine sofortige Nutzung von SNOMED-CT Postkoordinierten Terme zu gewährleisten und sie dennoch zu einem späteren Zeitpunkt nach der Einführung der präkoordinierten Termen übergangsmäßig zugleich zu verwenden                     und eine Eindeutige Zuordnung zu allen Zeiten zu erlauben, werden die meisten SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation hier mit einem \"Notfall\"-Code versehen.\n\nDie Ersatz-Terme sind zusammengesetzt aus \"SCT-POCC\" für SNOMED-CT Postkoordiniertes Konzept, einem Bindestrich und dem Fokuskonzept oder Differenzierungskonzept aus dem SNOMED-CT                     Ausdruck.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : false,
  "content" : "complete",
  "count" : 9,
  "property" : [{
    "code" : "status",
    "uri" : "http://hl7.org/fhir/concept-properties#status",
    "description" : "A code that indicates the status of the concept. Values found in this version of the code system are: draft",
    "type" : "code"
  },
  {
    "code" : "effectiveDate",
    "uri" : "http://hl7.org/fhir/concept-properties#effectiveDate",
    "description" : "The date at which the concept was status was last changed. This is calculated based on the highest of 'creation date', 'expiration date', and 'official release date'",
    "type" : "dateTime"
  }],
  "concept" : [{
    "code" : "SCTPOCC-44301001",
    "display" : "Verdacht auf Suizid",
    "definition" : "413350009:246090004=44301001,408729009=415684004 |Finding with explicit context|:|Associated finding|=|Suicide|,|Finding context|=|Suspected|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Suspected suicide"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-52684005",
    "display" : "Verdacht auf Gewaltverbrechen",
    "definition" : "413350009:246090004=52684005,408729009=415684004 |Finding with explicit context|:|Associated finding|=|Assault|,|Finding context|=|Suspected|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Suspected assault"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-49499008",
    "display" : "MTS-Indikatoren ROT",
    "definition" : "713011005:363702006=225334002,260870009=49499008 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Stat|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MTS Indicators RED"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-25876001",
    "display" : "MTS-Indikatoren ORANGE",
    "definition" : "713011005:363702006=225334002,260870009=25876001 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Emergency|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MTS Indicators ORANGE"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-103391001",
    "display" : "MTS-Indikatoren GELB",
    "definition" : "713011005:363702006=225334002,260870009=103391001 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Urgency|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MTS Indicators YELLOW"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-394848005",
    "display" : "MTS-Indikatoren GRÜN",
    "definition" : "713011005:363702006=225334002,260870009=394848005 |Assessment using Manchester Triage System|:|Has focus|=|Intervention regime|,|Priority|=|Normal priority|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MTS Indicators GREEN"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-1269489004",
    "display" : "MTS-Präsentationsdiagramm",
    "definition" : "713011005:116680003=1269489004 |Assessment using Manchester Triage System|:|Is a|=|Chief complaint|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "MTS Presentation diagramm"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-713012003",
    "display" : "ESI-Triagefaktoren",
    "definition" : "713012003:116680003=1269489004 |Assessment using Emergency Severity Index |:|Is a|=|Chief complaint|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "ESI Triage factors"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-12-30"
    }]
  },
  {
    "code" : "SCTPOCC-706643005",
    "display" : "Behandlungsplatz mit Monitoring",
    "definition" : "224886008:116682006=706643005 |Treatment room|:|Uses equipment|=|Patient monitoring system module|",
    "designation" : [{
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Treatment room with patient monitoring"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "draft"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2026-12-20"
    }]
  }]
}

```
