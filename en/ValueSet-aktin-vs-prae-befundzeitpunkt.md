# Befundzeitpunkt Präklinik - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Befundzeitpunkt Präklinik 

 **References** 

* [Atmung (klinisch) (Präklinik)](StructureDefinition-aktin-pr-prae-atmung.md)
* [Bewusstseinslage (Präklinik)](StructureDefinition-aktin-pr-prae-bewusstseinslage.md)
* [Blutzucker (Präklinik)](StructureDefinition-aktin-pr-prae-blutzucker.md)
* [EKG-Befund (Präklinik)](StructureDefinition-aktin-pr-prae-ekg-befund.md)
* [etCO₂ unter Beatmung (Präklinik)](StructureDefinition-aktin-pr-prae-etco2.md)
* [Kraft der Extremität (Präklinik)](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.md)
* [Hautbefund (Präklinik)](StructureDefinition-aktin-pr-prae-hautbefund.md)
* [Herzaktion rhythmisch (Präklinik)](StructureDefinition-aktin-pr-prae-herzrhythmus.md)
* [Neurologische Auffälligkeit (Präklinik)](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.md)
* [NEWS2-Score (Präklinik)](StructureDefinition-aktin-pr-prae-news2.md)
* [Psychischer Zustand (Präklinik)](StructureDefinition-aktin-pr-prae-psychischer-zustand.md)
* [qSOFA-Score (Präklinik)](StructureDefinition-aktin-pr-prae-qsofa.md)
* [Rekapillarisierungszeit (Präklinik)](StructureDefinition-aktin-pr-prae-rekapillarisierungszeit.md)
* [Schmerz tolerabel (Präklinik)](StructureDefinition-aktin-pr-prae-schmerz-tolerabel.md)
* [SpO₂ bei Raumluft gemessen (Präklinik)](StructureDefinition-aktin-pr-prae-spo2-raumluft.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-befundzeitpunkt",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-befundzeitpunkt",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_befundzeitpunkt",
  "title" : "Befundzeitpunkt Präklinik",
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
  "description" : "Erstbefund oder Abschlussbefund bei Übergabe",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
    }]
  }
}

```
