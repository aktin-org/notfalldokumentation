# ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-prae-verdachtsdiagnosen-schweregrad",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-verdachtsdiagnosen-schweregrad",
  "version" : "2.0.0",
  "name" : "AKTIN_CM_prae_verdachtsdiagnosen_schweregrad",
  "title" : "ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-23",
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
  "description" : "Ordnet die 44 Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), die eine Körperregion mit einem Schweregrad verbinden (2001 bis 2914), dem Schweregrad zu: „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity, „lebensbedrohlich oder tödlich“ dem Code 442452003 „Life threatening severity“, für den das Value Set keine Stufe hat. Die Region ordnet die ConceptMap aktin-cm-prae-verdachtsdiagnosen in Condition.code zu. Die übrigen Codes der Werteliste haben keinen Schweregrad und stehen nicht in dieser ConceptMap. Die Transformation wendet sie nur auf die Codes 2001 bis 2914 an.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved.",
  "sourceUri" : "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen",
  "targetUri" : "http://hl7.org/fhir/ValueSet/condition-severity",
  "group" : [{
    "source" : "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen",
    "target" : "http://snomed.info/sct",
    "element" : [{
      "code" : "2001",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „SHT“."
      }]
    },
    {
      "code" : "2002",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „SHT“."
      }]
    },
    {
      "code" : "2003",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „SHT“."
      }]
    },
    {
      "code" : "2004",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „SHT“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2101",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gesicht/Kopf/Hals“."
      }]
    },
    {
      "code" : "2102",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gesicht/Kopf/Hals“."
      }]
    },
    {
      "code" : "2103",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gesicht/Kopf/Hals“."
      }]
    },
    {
      "code" : "2104",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Gesicht/Kopf/Hals“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2201",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma HWS“."
      }]
    },
    {
      "code" : "2202",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma HWS“."
      }]
    },
    {
      "code" : "2203",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma HWS“."
      }]
    },
    {
      "code" : "2204",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma HWS“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2301",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Thorax“."
      }]
    },
    {
      "code" : "2302",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Thorax“."
      }]
    },
    {
      "code" : "2303",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Thorax“."
      }]
    },
    {
      "code" : "2304",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Thorax“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2401",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Abdomen“."
      }]
    },
    {
      "code" : "2402",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Abdomen“."
      }]
    },
    {
      "code" : "2403",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Abdomen“."
      }]
    },
    {
      "code" : "2404",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Abdomen“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2501",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma BWS/LWS“."
      }]
    },
    {
      "code" : "2502",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma BWS/LWS“."
      }]
    },
    {
      "code" : "2503",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma BWS/LWS“."
      }]
    },
    {
      "code" : "2504",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma BWS/LWS“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2601",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Becken“."
      }]
    },
    {
      "code" : "2602",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Becken“."
      }]
    },
    {
      "code" : "2603",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Becken“."
      }]
    },
    {
      "code" : "2604",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Becken“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2701",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma obere Extremität“."
      }]
    },
    {
      "code" : "2702",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma obere Extremität“."
      }]
    },
    {
      "code" : "2703",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma obere Extremität“."
      }]
    },
    {
      "code" : "2704",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma obere Extremität“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2801",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma untere Extremität“."
      }]
    },
    {
      "code" : "2802",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma untere Extremität“."
      }]
    },
    {
      "code" : "2803",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma untere Extremität“."
      }]
    },
    {
      "code" : "2804",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma untere Extremität“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2901",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Weichteile“."
      }]
    },
    {
      "code" : "2902",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Weichteile“."
      }]
    },
    {
      "code" : "2903",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Weichteile“."
      }]
    },
    {
      "code" : "2904",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Weichteile“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    },
    {
      "code" : "2911",
      "display" : "leicht",
      "target" : [{
        "code" : "255604002",
        "display" : "Mild",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gefäßverletzungen“."
      }]
    },
    {
      "code" : "2912",
      "display" : "mittel",
      "target" : [{
        "code" : "6736007",
        "display" : "Moderate severity",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gefäßverletzungen“."
      }]
    },
    {
      "code" : "2913",
      "display" : "schwer",
      "target" : [{
        "code" : "24484000",
        "display" : "Severe",
        "equivalence" : "equivalent",
        "comment" : "Region „Trauma Gefäßverletzungen“."
      }]
    },
    {
      "code" : "2914",
      "display" : "lebensbedrohlich oder tödlich",
      "target" : [{
        "code" : "442452003",
        "display" : "Life threatening severity",
        "equivalence" : "narrower",
        "comment" : "Region „Trauma Gefäßverletzungen“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
      }]
    }]
  }]
}

```
