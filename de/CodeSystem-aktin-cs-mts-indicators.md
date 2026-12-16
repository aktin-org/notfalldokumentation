# MTS-Indikatoren (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: MTS-Indikatoren (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [MTS-Indikatoren GRÜN](ValueSet-aktin-vs-mts-indicators-green.md)
* [MTS-Indikatoren ORANGE](ValueSet-aktin-vs-mts-indicators-orange.md)
* [MTS-Indikatoren ROT](ValueSet-aktin-vs-mts-indicators-red.md)
* [MTS-Indikatoren GELB](ValueSet-aktin-vs-mts-indicators-yellow.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-mts-indicators",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/resource-effectivePeriod",
    "valuePeriod" : {
      "start" : "2023-11-20T00:00:00+02:00"
    }
  }],
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-mts-indicators",
  "identifier" : [{
    "use" : "official",
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:1.2.276.0.76.3.1.195.5.102"
  }],
  "version" : "2.0.0",
  "name" : "Mts_indicators",
  "title" : "MTS-Indikatoren (Code System)",
  "status" : "draft",
  "experimental" : false,
  "date" : "2024-07-22T16:52:09+02:00",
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
  "description" : "MTS-Indikatoren",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "content" : "complete",
  "count" : 194,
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
  },
  {
    "code" : "parent",
    "uri" : "http://hl7.org/fhir/concept-properties#parent",
    "description" : "The concept identified in this property is a parent of the concept on which it is a property. The property type will be 'code'. The meaning of 'parent' is defined by the hierarchyMeaning attribute",
    "type" : "code"
  },
  {
    "code" : "child",
    "uri" : "http://hl7.org/fhir/concept-properties#child",
    "description" : "The concept identified in this property is a child of the concept on which it is a property. The property type will be 'code'. The meaning of 'child' is defined by the hierarchyMeaning attribute",
    "type" : "code"
  }],
  "concept" : [{
    "code" : "red",
    "display" : "rote Indikatoren",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "rote Indikatoren"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "red indicators"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "child",
      "valueCode" : "A"
    },
    {
      "code" : "child",
      "valueCode" : "B"
    },
    {
      "code" : "child",
      "valueCode" : "C"
    },
    {
      "code" : "child",
      "valueCode" : "5"
    },
    {
      "code" : "child",
      "valueCode" : "11"
    },
    {
      "code" : "child",
      "valueCode" : "17"
    },
    {
      "code" : "child",
      "valueCode" : "75"
    },
    {
      "code" : "child",
      "valueCode" : "113"
    },
    {
      "code" : "child",
      "valueCode" : "117"
    },
    {
      "code" : "child",
      "valueCode" : "118"
    },
    {
      "code" : "child",
      "valueCode" : "130"
    },
    {
      "code" : "child",
      "valueCode" : "136"
    },
    {
      "code" : "child",
      "valueCode" : "153"
    },
    {
      "code" : "child",
      "valueCode" : "157"
    },
    {
      "code" : "child",
      "valueCode" : "162"
    },
    {
      "code" : "child",
      "valueCode" : "172"
    }]
  },
  {
    "code" : "A",
    "display" : "A-Problem (Atemwege)",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "A-Problem (Atemwege)"
    },
    {
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gefährdeter Atemweg"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "A-problem (Airway)"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Airway compromise"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "B",
    "display" : "B-Problem (Atmung)",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "B-Problem (Atmung)"
    },
    {
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unzureichende Atmung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "B-problem (Breathing)"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inadequate breathing"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "C",
    "display" : "C-Problem (Zirkulation)",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "C-Problem (Zirkulation)"
    },
    {
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schock"
    },
    {
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Lebensbedrohliche Blutung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "C-problem (Circulation)"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Shock"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Exsanguinating heamorrhage"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "5",
    "display" : "Akute Augenverletzung mit Chemikalien",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akute Augenverletzung mit Chemikalien"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Acute chemical eye injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "11",
    "display" : "Anhaltender Krampfanfall",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anhaltender Krampfanfall"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Currently fitting"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "17",
    "display" : "Atmet nach Freimachen der Atemwege",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Atmet nach Freimachen der Atemwege"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Breathing after airway opened"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "75",
    "display" : "Hypoglykämie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hypoglykämie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hypoglycaemia"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "113",
    "display" : "Nabelschnurvorfall",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Nabelschnurvorfall"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Prolapsed umbilical cord"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "117",
    "display" : "Nicht ansprechbar",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Nicht ansprechbar"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unresponsive"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "118",
    "display" : "Nicht ansprechbares Kind",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Nicht ansprechbares Kind"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unresponsive child"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "130",
    "display" : "Puls unnormal",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Puls unnormal"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Pulse abnormal"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "136",
    "display" : "Rekapillarisierungszeit unnormal",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Rekapillarisierungszeit unnormal"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Capillary refill time abnormal"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "153",
    "display" : "Sichtbare Körperteile des Fötus",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sichtbare Körperteile des Fötus"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Presenting foetal parts"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "157",
    "display" : "Speichelfluss",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Speichelfluss"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Drooling"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "162",
    "display" : "Stridor",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Stridor"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Stridor"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "172",
    "display" : "Unnormale Atemfrequenz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unnormale Atemfrequenz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Respiratory rate"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "red"
    }]
  },
  {
    "code" : "orange",
    "display" : "orange Indikatoren",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "orange Indikatoren"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "orange indicators"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "child",
      "valueCode" : "1"
    },
    {
      "code" : "child",
      "valueCode" : "2"
    },
    {
      "code" : "child",
      "valueCode" : "3"
    },
    {
      "code" : "child",
      "valueCode" : "4"
    },
    {
      "code" : "child",
      "valueCode" : "6"
    },
    {
      "code" : "child",
      "valueCode" : "8"
    },
    {
      "code" : "child",
      "valueCode" : "9"
    },
    {
      "code" : "child",
      "valueCode" : "10"
    },
    {
      "code" : "child",
      "valueCode" : "16"
    },
    {
      "code" : "child",
      "valueCode" : "18"
    },
    {
      "code" : "child",
      "valueCode" : "19"
    },
    {
      "code" : "child",
      "valueCode" : "24"
    },
    {
      "code" : "child",
      "valueCode" : "26"
    },
    {
      "code" : "child",
      "valueCode" : "28"
    },
    {
      "code" : "child",
      "valueCode" : "33"
    },
    {
      "code" : "child",
      "valueCode" : "34"
    },
    {
      "code" : "child",
      "valueCode" : "36"
    },
    {
      "code" : "child",
      "valueCode" : "44"
    },
    {
      "code" : "child",
      "valueCode" : "45"
    },
    {
      "code" : "child",
      "valueCode" : "46"
    },
    {
      "code" : "child",
      "valueCode" : "49"
    },
    {
      "code" : "child",
      "valueCode" : "52"
    },
    {
      "code" : "child",
      "valueCode" : "53"
    },
    {
      "code" : "child",
      "valueCode" : "57"
    },
    {
      "code" : "child",
      "valueCode" : "64"
    },
    {
      "code" : "child",
      "valueCode" : "65"
    },
    {
      "code" : "child",
      "valueCode" : "66"
    },
    {
      "code" : "child",
      "valueCode" : "67"
    },
    {
      "code" : "child",
      "valueCode" : "69"
    },
    {
      "code" : "child",
      "valueCode" : "71"
    },
    {
      "code" : "child",
      "valueCode" : "72"
    },
    {
      "code" : "child",
      "valueCode" : "74"
    },
    {
      "code" : "child",
      "valueCode" : "77"
    },
    {
      "code" : "child",
      "valueCode" : "85"
    },
    {
      "code" : "child",
      "valueCode" : "87"
    },
    {
      "code" : "child",
      "valueCode" : "91"
    },
    {
      "code" : "child",
      "valueCode" : "98"
    },
    {
      "code" : "child",
      "valueCode" : "112"
    },
    {
      "code" : "child",
      "valueCode" : "114"
    },
    {
      "code" : "child",
      "valueCode" : "119"
    },
    {
      "code" : "child",
      "valueCode" : "125"
    },
    {
      "code" : "child",
      "valueCode" : "127"
    },
    {
      "code" : "child",
      "valueCode" : "128"
    },
    {
      "code" : "child",
      "valueCode" : "131"
    },
    {
      "code" : "child",
      "valueCode" : "135"
    },
    {
      "code" : "child",
      "valueCode" : "137"
    },
    {
      "code" : "child",
      "valueCode" : "140"
    },
    {
      "code" : "child",
      "valueCode" : "141"
    },
    {
      "code" : "child",
      "valueCode" : "148"
    },
    {
      "code" : "child",
      "valueCode" : "149"
    },
    {
      "code" : "child",
      "valueCode" : "150"
    },
    {
      "code" : "child",
      "valueCode" : "151"
    },
    {
      "code" : "child",
      "valueCode" : "152"
    },
    {
      "code" : "child",
      "valueCode" : "154"
    },
    {
      "code" : "child",
      "valueCode" : "158"
    },
    {
      "code" : "child",
      "valueCode" : "160"
    },
    {
      "code" : "child",
      "valueCode" : "159"
    },
    {
      "code" : "child",
      "valueCode" : "164"
    },
    {
      "code" : "child",
      "valueCode" : "174"
    },
    {
      "code" : "child",
      "valueCode" : "177"
    },
    {
      "code" : "child",
      "valueCode" : "181"
    },
    {
      "code" : "child",
      "valueCode" : "183"
    },
    {
      "code" : "child",
      "valueCode" : "186"
    },
    {
      "code" : "child",
      "valueCode" : "187"
    },
    {
      "code" : "child",
      "valueCode" : "190"
    },
    {
      "code" : "child",
      "valueCode" : "191"
    }]
  },
  {
    "code" : "1",
    "display" : "Abdominalschmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Abdominalschmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Abdominal pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "2",
    "display" : "Abruptes Einsetzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Abruptes Einsetzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Abrupt onset"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "3",
    "display" : "Aktive Wehentätigkeit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Aktive Wehentätigkeit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "In active labour"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "4",
    "display" : "Akute Atemnot",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akute Atemnot"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Acutely short of breath"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "6",
    "display" : "Akuter vollständiger Visusverlust",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akuter vollständiger Visusverlust"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Acute complete loss of vision"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "8",
    "display" : "Akutes Einsetzen nach einer Verletzung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akutes Einsetzen nach einer Verletzung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Acute onset after injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "9",
    "display" : "Akutes neurologisches Defizit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akutes neurologisches Defizit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "New neurological deficit less than 24 hours old"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "10",
    "display" : "Alter unter 25 Jahren",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Alter unter 25 Jahren"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Age less than 25 years"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "16",
    "display" : "Anzeichen für stärkste Schmerzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anzeichen für stärkste Schmerzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Signs of severe pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "18",
    "display" : "Auffällige Allergieanamnese",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige Allergieanamnese"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant history of allergy"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "19",
    "display" : "Auffällige Anamnese mit GI-Blutungen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige Anamnese mit GI-Blutungen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant history of GI bleed"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "24",
    "display" : "Auffällige respiratorische Anamnese",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige respiratorische Anamnese"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant respiratory history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "26",
    "display" : "Auffälliger Verletzungsmechanismus",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffälliger Verletzungsmechanismus"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant mechanism of injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "28",
    "display" : "Bekannte oder vermutete Immunsuppression",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bekannte oder vermutete Immunsuppression"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Known or likely inmmunosuppression"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "33",
    "display" : "Bericht über Krampfanfall",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über Krampfanfall"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of fitting"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "34",
    "display" : "Bericht über Überdosierung oder Vergiftung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über Überdosierung oder Vergiftung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of overdose or poisoning"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "36",
    "display" : "Besonderes Infektionsrisiko",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Besonderes Infektionsrisiko"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Special risk of infection"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "44",
    "display" : "Erbrechen von Blut",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Erbrechen von Blut"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vomiting blood"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "45",
    "display" : "Erhöhte Atemarbeit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Erhöhte Atemarbeit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Increased work of breathing"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "46",
    "display" : "Erschöpfungszustand",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Erschöpfungszustand"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Exhaustion"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "49",
    "display" : "Frisch- oder altblutiger Stuhlgang",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Frisch- oder altblutiger Stuhlgang"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Passing fresh or altered blood PR"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "52",
    "display" : "Gefährdete (distale) Durchblutung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gefährdete (distale) Durchblutung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vascular compromise"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "53",
    "display" : "Gefährdete distale Durchblutung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gefährdete distale Durchblutung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Distal vascular compromise"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "57",
    "display" : "Gesichtsödem",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gesichtsödem"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Facial oedema"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "64",
    "display" : "Heißer Säugling",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Heißer Säugling"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hot baby"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "65",
    "display" : "Hervortreten von Organen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hervortreten von Organen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Externalisation of organs"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "66",
    "display" : "Hoch letale Chemikalie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hoch letale Chemikalie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High lethality chemical"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "67",
    "display" : "Hoch letaler Tierbiss",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hoch letaler Tierbiss"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High lethality envenomation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "69",
    "display" : "Hohe Letalität",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hohe Letalität"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High lethality"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "71",
    "display" : "Hohes Risiko (künftiger) Eigengefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hohes Risiko (künftiger) Eigengefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High risk of (further) self-harm"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "72",
    "display" : "Hohes Risiko (künftiger) Fremdgefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hohes Risiko (künftiger) Fremdgefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High risk of (further) harm to others"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "74",
    "display" : "Hyperglykämie mit Ketose",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hyperglykämie mit Ketose"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hyperglycaemia with ketosis"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "77",
    "display" : "Inhalationstrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inhalationstrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inhalational injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "85",
    "display" : "Kann nicht in ganzen Sätzen sprechen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kann nicht in ganzen Sätzen sprechen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unable to talk in sentences"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "87",
    "display" : "Kardialer Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kardialer Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Cardiac pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "91",
    "display" : "Keine Reaktion auf die Eltern",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Keine Reaktion auf die Eltern"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Fails to react to parents"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "98",
    "display" : "Kritischer Hautzustand",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kritischer Hautzustand"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Critical skin"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "112",
    "display" : "Meningismuszeichen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Meningismuszeichen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Signs of meningism"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "114",
    "display" : "Neuer unnormaler Puls",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Neuer unnormaler Puls"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "New abnormal pulse"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "119",
    "display" : "Nicht verblassender Ausschlag",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Nicht verblassender Ausschlag"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Non-blanching rash"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "125",
    "display" : "Penetrationstrauma des Auges",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Penetrationstrauma des Auges"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Penetrating eye injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "127",
    "display" : "Potentiell gefährlicher Fremdkörper",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Potentiell gefährlicher Fremdkörper"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Ingestation of dangerous object"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "128",
    "display" : "Priapismus",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Priapismus"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Priapism"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "131",
    "display" : "Purpura",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Purpura"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Purpura"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "135",
    "display" : "Reagiert nur auf Ansprache oder Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Reagiert nur auf Ansprache oder Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Responds to pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "137",
    "display" : "Risiko anhaltender Kontamination",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risiko anhaltender Kontamination"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risk of continued contamination"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "140",
    "display" : "Schlaffes Kind",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schlaffes Kind"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Floppy"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "141",
    "display" : "Schmerzausstrahlung in den Rücken",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schmerzausstrahlung in den Rücken"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Pain radiating on the back"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "148",
    "display" : "Sehr heiß",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sehr heiß"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Very hot"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "149",
    "display" : "Sehr niedrige O2-Sättigung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sehr niedrige O2-Sättigung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Very low Sp02"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "150",
    "display" : "Sehr niedriger Peakflow",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sehr niedriger Peakflow"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Very low PEFR"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "151",
    "display" : "Sepsisverdacht",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sepsisverdacht"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Possible sepsis"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "152",
    "display" : "Sichtbare abdominelle Massierung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Sichtbare abdominelle Massierung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Visible abdominal mass"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "154",
    "display" : "Skrotalgangrän",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Skrotalgangrän"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Scrotal gangrene"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "158",
    "display" : "Starker vaginaler Blutverlust",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Starker vaginaler Blutverlust"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Heavy PV blood loss"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "160",
    "display" : "Stärkster Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Stärkster Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "severe pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "159",
    "display" : "Stärkster Schmerz oder Juckreiz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Stärkster Schmerz oder Juckreiz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Severe itch"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "164",
    "display" : "Subkutane Gasansammlung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Subkutane Gasansammlung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Subcutaneous gas"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "174",
    "display" : "Unstillbare große Blutung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unstillbare große Blutung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Uncontrollable major heamorrhage"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "177",
    "display" : "Unterkühlt",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unterkühlt"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Cold"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "181",
    "display" : "Unzureichende Vorgeschichte (des Alkoholkonsums)",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unzureichende Vorgeschichte (des Alkoholkonsums)"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inadequate history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "183",
    "display" : "Vaginaler Blutverlust zweite Schwangerschaftshälfte",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vaginaler Blutverlust zweite Schwangerschaftshälfte"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "PV blood loss and 20 weeks pregnant or more"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "186",
    "display" : "Veränderter Bewusstseinszustand",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Veränderter Bewusstseinszustand"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Altered conscious level"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "187",
    "display" : "Veränderter Bewusstseinszustand nicht vollständig durch Alkoholgenuss erklärbar",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Veränderter Bewusstseinszustand nicht vollständig durch Alkoholgenuss erklärbar"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Altered conscious level not wholly attributable to alcohol"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "190",
    "display" : "Verringerte Kindsbewegungen 2. SSH",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Verringerte Kindsbewegungen 2. SSH"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Reduced foetal movements >20 weeks"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "191",
    "display" : "Zungenödem",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Zungenödem"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Oedema of the tongue"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "orange"
    }]
  },
  {
    "code" : "yellow",
    "display" : "gelbe Indikatoren",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "gelbe Indikatoren"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "yellow indicators"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "child",
      "valueCode" : "7"
    },
    {
      "code" : "child",
      "valueCode" : "12"
    },
    {
      "code" : "child",
      "valueCode" : "13"
    },
    {
      "code" : "child",
      "valueCode" : "14"
    },
    {
      "code" : "child",
      "valueCode" : "15"
    },
    {
      "code" : "child",
      "valueCode" : "20"
    },
    {
      "code" : "child",
      "valueCode" : "21"
    },
    {
      "code" : "child",
      "valueCode" : "22"
    },
    {
      "code" : "child",
      "valueCode" : "23"
    },
    {
      "code" : "child",
      "valueCode" : "25"
    },
    {
      "code" : "child",
      "valueCode" : "29"
    },
    {
      "code" : "child",
      "valueCode" : "30"
    },
    {
      "code" : "child",
      "valueCode" : "31"
    },
    {
      "code" : "child",
      "valueCode" : "32"
    },
    {
      "code" : "child",
      "valueCode" : "35"
    },
    {
      "code" : "child",
      "valueCode" : "37"
    },
    {
      "code" : "child",
      "valueCode" : "38"
    },
    {
      "code" : "child",
      "valueCode" : "39"
    },
    {
      "code" : "child",
      "valueCode" : "42"
    },
    {
      "code" : "child",
      "valueCode" : "51"
    },
    {
      "code" : "child",
      "valueCode" : "55"
    },
    {
      "code" : "child",
      "valueCode" : "59"
    },
    {
      "code" : "child",
      "valueCode" : "60"
    },
    {
      "code" : "child",
      "valueCode" : "62"
    },
    {
      "code" : "child",
      "valueCode" : "63"
    },
    {
      "code" : "child",
      "valueCode" : "68"
    },
    {
      "code" : "child",
      "valueCode" : "70"
    },
    {
      "code" : "child",
      "valueCode" : "73"
    },
    {
      "code" : "child",
      "valueCode" : "78"
    },
    {
      "code" : "child",
      "valueCode" : "88"
    },
    {
      "code" : "child",
      "valueCode" : "89"
    },
    {
      "code" : "child",
      "valueCode" : "90"
    },
    {
      "code" : "child",
      "valueCode" : "92"
    },
    {
      "code" : "child",
      "valueCode" : "94"
    },
    {
      "code" : "child",
      "valueCode" : "99"
    },
    {
      "code" : "child",
      "valueCode" : "104"
    },
    {
      "code" : "child",
      "valueCode" : "105"
    },
    {
      "code" : "child",
      "valueCode" : "106"
    },
    {
      "code" : "child",
      "valueCode" : "107"
    },
    {
      "code" : "child",
      "valueCode" : "109"
    },
    {
      "code" : "child",
      "valueCode" : "108"
    },
    {
      "code" : "child",
      "valueCode" : "110"
    },
    {
      "code" : "child",
      "valueCode" : "111"
    },
    {
      "code" : "child",
      "valueCode" : "115"
    },
    {
      "code" : "child",
      "valueCode" : "116"
    },
    {
      "code" : "child",
      "valueCode" : "120"
    },
    {
      "code" : "child",
      "valueCode" : "121"
    },
    {
      "code" : "child",
      "valueCode" : "122"
    },
    {
      "code" : "child",
      "valueCode" : "126"
    },
    {
      "code" : "child",
      "valueCode" : "132"
    },
    {
      "code" : "child",
      "valueCode" : "133"
    },
    {
      "code" : "child",
      "valueCode" : "142"
    },
    {
      "code" : "child",
      "valueCode" : "143"
    },
    {
      "code" : "child",
      "valueCode" : "145"
    },
    {
      "code" : "child",
      "valueCode" : "156"
    },
    {
      "code" : "child",
      "valueCode" : "161"
    },
    {
      "code" : "child",
      "valueCode" : "163"
    },
    {
      "code" : "child",
      "valueCode" : "165"
    },
    {
      "code" : "child",
      "valueCode" : "169"
    },
    {
      "code" : "child",
      "valueCode" : "170"
    },
    {
      "code" : "child",
      "valueCode" : "171"
    },
    {
      "code" : "child",
      "valueCode" : "173"
    },
    {
      "code" : "child",
      "valueCode" : "175"
    },
    {
      "code" : "child",
      "valueCode" : "176"
    },
    {
      "code" : "child",
      "valueCode" : "178"
    },
    {
      "code" : "child",
      "valueCode" : "182"
    },
    {
      "code" : "child",
      "valueCode" : "184"
    },
    {
      "code" : "child",
      "valueCode" : "188"
    }]
  },
  {
    "code" : "7",
    "display" : "Akuter Zahnverlust",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Akuter Zahnverlust"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Acutely avulsed tooth"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "12",
    "display" : "Anhaltendes Erbrechen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anhaltendes Erbrechen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Presistent vomiting"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "13",
    "display" : "Anhaltendes Herzklopfen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anhaltendes Herzklopfen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Current palpitation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "14",
    "display" : "Anzeichen für Dehydration",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anzeichen für Dehydration"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Signs of dehydration"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "15",
    "display" : "Anzeichen für mäßige Schmerzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Anzeichen für mäßige Schmerzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Signs of moderate pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "20",
    "display" : "Auffällige hämatologische oder metabolische Anamnese",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige hämatologische oder metabolische Anamnese"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant heamatological history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "21",
    "display" : "Auffällige kardiale Anamnese",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige kardiale Anamnese"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant cardiac history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "22",
    "display" : "Auffällige medizinische Vorgeschichte",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige medizinische Vorgeschichte"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant medical history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "23",
    "display" : "Auffällige psychiatrische Anamnese",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige psychiatrische Anamnese"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Significant psychiatric history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "25",
    "display" : "Auffällige Unruhe",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auffällige Unruhe"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Marked distress"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "29",
    "display" : "Bericht über akutes Erbrechen von Blut",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über akutes Erbrechen von Blut"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of acutely vomiting blood"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "30",
    "display" : "Bericht über Bewusstlosigkeit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über Bewusstlosigkeit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of unconsciousness"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "31",
    "display" : "Bericht über jüngeren Auslandsaufenthalt",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über jüngeren Auslandsaufenthalt"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of recent foreign travel"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "32",
    "display" : "Bericht über Kopfverletzung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über Kopfverletzung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of head injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "35",
    "display" : "Bericht über Unfall",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bericht über Unfall"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "History of trauma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "37",
    "display" : "Blutungsneigung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Blutungsneigung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Bleeding disorder"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "38",
    "display" : "Direktes Nackentrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Direktes Nackentrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Direct trauma to the neck"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "39",
    "display" : "Direktes Rückentrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Direktes Rückentrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Direct trauma to the back"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "42",
    "display" : "Empfindliche Kopfhaut",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Empfindliche Kopfhaut"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Temporal scalp tenderness"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "51",
    "display" : "Frisches neurologisches Defizit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Frisches neurologisches Defizit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "New neurological deficit more than 24 hours old"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "55",
    "display" : "Gehfähig",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gehfähig"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Walking"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "59",
    "display" : "Grobe Fehlstellung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Grobe Fehlstellung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gross deformity"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "60",
    "display" : "Großflächige Absonderungen oder Bläschenbildungen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Großflächige Absonderungen oder Bläschenbildungen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Widespread discharge or blistering"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "62",
    "display" : "Harnverhalt",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Harnverhalt"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Retention of urine"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "63",
    "display" : "Heiß",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Heiß"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hot"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "68",
    "display" : "Hodenschmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hodenschmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Testicular pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "70",
    "display" : "Hoher Blutdruck",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hoher Blutdruck"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "High blood pressure"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "73",
    "display" : "Hyperglykämie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hyperglykämie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hyperglycaemia"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "78",
    "display" : "Jünger reduzierte Sehschärfe",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jünger reduzierte Sehschärfe"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent reduced visual acuity"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "88",
    "display" : "Kein Ansprechen auf eigene Asthmamedikation",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kein Ansprechen auf eigene Asthmamedikation"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "No improvement with own asthma medications"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "89",
    "display" : "Keine Nahrungsaufnahme",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Keine Nahrungsaufnahme"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Not feeding"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "90",
    "display" : "Keine Nahrungsaufnahme möglich",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Keine Nahrungsaufnahme möglich"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unable to feed"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "92",
    "display" : "Keine Urinausscheidung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Keine Urinausscheidung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Not passing urine"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "94",
    "display" : "Kolikartige Schmerzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kolikartige Schmerzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Colicky pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "99",
    "display" : "Langanhaltendes oder ununterbrochenes Schreien",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Langanhaltendes oder ununterbrochenes Schreien"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Prolonged or uninterrupted crying"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "104",
    "display" : "Makrohämaturie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Makrohämaturie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Frank heamaturia"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "105",
    "display" : "Mäßig letale Chemikalie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßig letale Chemikalie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate lethality chemical"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "106",
    "display" : "Mäßig letaler Tierbiss",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßig letaler Tierbiss"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate lethality envenomation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "107",
    "display" : "Mäßige Letalität",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßige Letalität"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate lethality"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "109",
    "display" : "Mäßiger Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßiger Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "108",
    "display" : "Mäßiger Schmerz oder Juckreiz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßiger Schmerz oder Juckreiz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate itch"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "110",
    "display" : "Mäßiges Risiko (künftiger) Eigengefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßiges Risiko (künftiger) Eigengefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate risk of (further) harm to others"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "111",
    "display" : "Mäßiges Risiko (künftiger) Fremdgefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Mäßiges Risiko (künftiger) Fremdgefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Moderate risk of (further) self-harm"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "115",
    "display" : "Neuer Verwirrtheitszustand",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Neuer Verwirrtheitszustand"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "New confusion"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "116",
    "display" : "Nicht ablenkbar",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Nicht ablenkbar"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Not distractible"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "120",
    "display" : "Niedrige O2-Sättigung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Niedrige O2-Sättigung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Low SpO2"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "121",
    "display" : "Niedriger Peakflow",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Niedriger Peakflow"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Low PEFR"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "122",
    "display" : "Offene Fraktur",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Offene Fraktur"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Open fracture"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "126",
    "display" : "Pleuraschmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Pleuraschmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Pleuritic pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "132",
    "display" : "Rasches Einsetzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Rasches Einsetzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Rapid onset"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "133",
    "display" : "Rauchexposition",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Rauchexposition"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Smoke exposure"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "142",
    "display" : "Schmerzausstrahlung in die Schulter",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schmerzausstrahlung in die Schulter"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Shoulder tip pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "143",
    "display" : "Schmerzen bei Bewegung im Gelenk",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schmerzen bei Bewegung im Gelenk"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Pain on joint movement"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "145",
    "display" : "Schwangerschaft möglich",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schwangerschaft möglich"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Possibly pregnant"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "156",
    "display" : "Skrotumschwellung/-rötung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Skrotumschwellung/-rötung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Scrotal cellulitis"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "161",
    "display" : "Störend",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Störend"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Disruptive"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "163",
    "display" : "Stromunfall",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Stromunfall"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Electrical injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "165",
    "display" : "Teerstuhl oder frische Blutauflagerung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Teerstuhl oder frische Blutauflagerung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Black or redcurrant stool"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "169",
    "display" : "Überwärmtes Gelenk",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Überwärmtes Gelenk"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Hot joint"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "170",
    "display" : "Überwärmtes Neugeborenes",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Überwärmtes Neugeborenes"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Warm newborn"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "171",
    "display" : "Unfähig zu Gehen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unfähig zu Gehen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unable to walk"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "173",
    "display" : "Unpassende Vorgeschichte",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unpassende Vorgeschichte"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inappropriate history"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "175",
    "display" : "Unstillbare kleine Blutung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unstillbare kleine Blutung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Uncontrollable minor heamorrhage"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "176",
    "display" : "Unterbauchschmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Unterbauchschmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Lower abdominal pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "178",
    "display" : "Untröstbar durch die Eltern",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Untröstbar durch die Eltern"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Inconsolable by parents"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "182",
    "display" : "Vaginaler Blutverlust",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vaginaler Blutverlust"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "PV blood loss"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "184",
    "display" : "Vaginaltrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vaginaltrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vaginal trauma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "188",
    "display" : "Veränderter Bewusstseinszustand vollständig durch Alkoholgenuss erklärbar",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Veränderter Bewusstseinszustand vollständig durch Alkoholgenuss erklärbar"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Altered conscious level  wholly attributable to alcohol"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "yellow"
    }]
  },
  {
    "code" : "green",
    "display" : "grüne Indikatoren",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "grüne Indikatoren"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "green indicators"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "child",
      "valueCode" : "27"
    },
    {
      "code" : "child",
      "valueCode" : "40"
    },
    {
      "code" : "child",
      "valueCode" : "41"
    },
    {
      "code" : "child",
      "valueCode" : "43"
    },
    {
      "code" : "child",
      "valueCode" : "47"
    },
    {
      "code" : "child",
      "valueCode" : "48"
    },
    {
      "code" : "child",
      "valueCode" : "56"
    },
    {
      "code" : "child",
      "valueCode" : "58"
    },
    {
      "code" : "child",
      "valueCode" : "76"
    },
    {
      "code" : "child",
      "valueCode" : "80"
    },
    {
      "code" : "child",
      "valueCode" : "81"
    },
    {
      "code" : "child",
      "valueCode" : "83"
    },
    {
      "code" : "child",
      "valueCode" : "82"
    },
    {
      "code" : "child",
      "valueCode" : "84"
    },
    {
      "code" : "child",
      "valueCode" : "93"
    },
    {
      "code" : "child",
      "valueCode" : "95"
    },
    {
      "code" : "child",
      "valueCode" : "96"
    },
    {
      "code" : "child",
      "valueCode" : "102"
    },
    {
      "code" : "child",
      "valueCode" : "103"
    },
    {
      "code" : "child",
      "valueCode" : "123"
    },
    {
      "code" : "child",
      "valueCode" : "129"
    },
    {
      "code" : "child",
      "valueCode" : "146"
    },
    {
      "code" : "child",
      "valueCode" : "147"
    },
    {
      "code" : "child",
      "valueCode" : "155"
    },
    {
      "code" : "child",
      "valueCode" : "166"
    },
    {
      "code" : "child",
      "valueCode" : "168"
    },
    {
      "code" : "child",
      "valueCode" : "179"
    },
    {
      "code" : "child",
      "valueCode" : "185"
    }]
  },
  {
    "code" : "27",
    "display" : "Ausfluss",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Ausfluss"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Discharge"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "40",
    "display" : "Doppelbilder",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Doppelbilder"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Diplopia"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "41",
    "display" : "Dysurie",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Dysurie"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Dysuria"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "43",
    "display" : "Erbrechen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Erbrechen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vomiting"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "47",
    "display" : "Fehlstellung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Fehlstellung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Deformity"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "48",
    "display" : "Fremdkörpergefühl",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Fremdkörpergefühl"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Foreign body sensation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "56",
    "display" : "Gerötetes Auge",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gerötetes Auge"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Red eye"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "58",
    "display" : "Gesichtsschwellung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Gesichtsschwellung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Facial swelling"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "76",
    "display" : "Ikterus",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Ikterus"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jaundice"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "80",
    "display" : "Jüngere Verletzung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngere Verletzung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "81",
    "display" : "Jüngerer Hörverlust",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngerer Hörverlust"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent hearing loss"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "83",
    "display" : "Jüngerer leichter Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngerer leichter Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent mild pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "82",
    "display" : "Jüngerer leichter Schmerz oder Juckreiz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngerer leichter Schmerz oder Juckreiz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent mild itch"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "84",
    "display" : "Jüngeres Problem",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngeres Problem"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent problem"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "93",
    "display" : "Keuchen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Keuchen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Wheeze"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "95",
    "display" : "Kopfhauthämatom",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kopfhauthämatom"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Scalp heamatoma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "96",
    "display" : "Kopfschmerzen",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kopfschmerzen"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Headache"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "102",
    "display" : "Lokale Infektion",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Lokale Infektion"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Local infection"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "103",
    "display" : "Lokale Inflammation",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Lokale Inflammation"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Local inflammation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "123",
    "display" : "Ohrmuschelhämatom",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Ohrmuschelhämatom"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Auricular heamatoma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "129",
    "display" : "Produktiver Husten",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Produktiver Husten"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Productive cough"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "146",
    "display" : "Schwellung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schwellung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Swelling"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "147",
    "display" : "Schwindel",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Schwindel"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Vertigo"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "155",
    "display" : "Skrotaltrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Skrotaltrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Scrotal trauma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "166",
    "display" : "Thoraxverletzung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Thoraxverletzung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Chest injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "168",
    "display" : "Überwärmt",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Überwärmt"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Warm"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "179",
    "display" : "Untypisches Verhalten",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Untypisches Verhalten"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Atypical behaviour"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "185",
    "display" : "Veränderte Sensibilität im Gesicht",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Veränderte Sensibilität im Gesicht"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Altered facial sensation"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "green"
    }]
  },
  {
    "code" : "unclassified",
    "display" : "unklassifiziert",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "unklassifiziert"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "unclassified"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "child",
      "valueCode" : "50"
    },
    {
      "code" : "child",
      "valueCode" : "61"
    },
    {
      "code" : "child",
      "valueCode" : "79"
    },
    {
      "code" : "child",
      "valueCode" : "86"
    },
    {
      "code" : "child",
      "valueCode" : "97"
    },
    {
      "code" : "child",
      "valueCode" : "101"
    },
    {
      "code" : "child",
      "valueCode" : "124"
    },
    {
      "code" : "child",
      "valueCode" : "134"
    },
    {
      "code" : "child",
      "valueCode" : "138"
    },
    {
      "code" : "child",
      "valueCode" : "139"
    },
    {
      "code" : "child",
      "valueCode" : "189"
    }]
  },
  {
    "code" : "50",
    "display" : "Frisches Blut",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Frisches Blut"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Fresh blood"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "61",
    "display" : "Großflächiger Hautausschlag",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Großflächiger Hautausschlag"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Widespread rash or blistering"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "79",
    "display" : "Jüngere Anzeichen für leichten Schmerz",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Jüngere Anzeichen für leichten Schmerz"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Recent signs of mild pain"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "86",
    "display" : "Kapillarfüllzeit",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kapillarfüllzeit"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Capillary refill time"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "97",
    "display" : "Kopfverletzung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Kopfverletzung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Head injury"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "101",
    "display" : "Letalität",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Letalität"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Lethality"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "124",
    "display" : "Penetrationstrauma",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Penetrationstrauma"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Penetrating trauma"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "134",
    "display" : "Reagiert auf Ansprache",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Reagiert auf Ansprache"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Responds to voice"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "138",
    "display" : "Risiko der Fremdgefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risiko der Fremdgefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risk of harm to others"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "139",
    "display" : "Risiko der Selbstgefährdung",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risiko der Selbstgefährdung"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Risk of self-harm"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  },
  {
    "code" : "189",
    "display" : "Verändertes Blut",
    "designation" : [{
      "language" : "de-DE",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Verändertes Blut"
    },
    {
      "language" : "en-US",
      "use" : {
        "system" : "http://snomed.info/sct",
        "code" : "900000000000013009",
        "display" : "Synonym"
      },
      "value" : "Altered blood"
    }],
    "property" : [{
      "code" : "status",
      "valueCode" : "active"
    },
    {
      "code" : "effectiveDate",
      "valueDateTime" : "2023-11-20"
    },
    {
      "code" : "parent",
      "valueCode" : "unclassified"
    }]
  }]
}

```
