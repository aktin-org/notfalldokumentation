# aktin-sm-prae-bausteine - AKTIN Notfalldokumentation v2.0.0

## StructureMap: aktin-sm-prae-bausteine 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "aktin-sm-prae-bausteine",
  "url" : "http://aktin.org/fhir/StructureMap/aktin-sm-prae-bausteine",
  "version" : "2.0.0",
  "name" : "aktin-sm-prae-bausteine",
  "status" : "draft",
  "date" : "2026-12-16T17:46:36+00:00",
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
  "description" : "Bausteine: Gruppen, die mehrere Module der präklinischen Episodenzusammenfassung gemeinsam nutzen\r\nAufruf: aus den Modulen, die diese Datei mit imports einbinden. Die Datei hat keinen eigenen Einstieg.\r\nÜbernimmt ein Coding aus einer Antwort ohne den Anzeigenamen.\r\nDer Anzeigename einer Antwort stammt vom erfassenden System. Weicht er vom Anzeigenamen des Code Systems ab,\r\nwäre das Coding ungültig. Das Modul übernimmt deshalb System, Version und Code. Den Anzeigenamen der Antwort\r\nschreibt das aufrufende Modul in das Textelement daneben (CodeableConcept.text), wo es eines gibt.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "group" : [{
    "name" : "CodingOhneAnzeige",
    "typeMode" : "none",
    "input" : [{
      "name" : "quelle",
      "type" : "Coding",
      "mode" : "source"
    },
    {
      "name" : "ziel",
      "type" : "Coding",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "system",
      "source" : [{
        "context" : "quelle",
        "element" : "system",
        "variable" : "system"
      }],
      "target" : [{
        "context" : "ziel",
        "contextType" : "variable",
        "element" : "system",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "system"
        }]
      }]
    },
    {
      "name" : "version",
      "source" : [{
        "context" : "quelle",
        "element" : "version",
        "variable" : "version"
      }],
      "target" : [{
        "context" : "ziel",
        "contextType" : "variable",
        "element" : "version",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "version"
        }]
      }]
    },
    {
      "name" : "code",
      "source" : [{
        "context" : "quelle",
        "element" : "code",
        "variable" : "code"
      }],
      "target" : [{
        "context" : "ziel",
        "contextType" : "variable",
        "element" : "code",
        "transform" : "copy",
        "parameter" : [{
          "valueId" : "code"
        }]
      }]
    }]
  }]
}

```
