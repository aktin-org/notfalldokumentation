# Infusionen (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Infusionen (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Infusionen](ValueSet-aktin-vs-infusionen.md)
* [Medikamente und Infusionen (DIVI/MIND 7.1)](ValueSet-aktin-vs-prae-medikamente-infusionen.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-infusionen",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.84"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_infusionen",
  "title" : "Infusionen (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Infusionen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Infusionsgabe.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 21,
  "concept" : [{
    "code" : "3001iv",
    "display" : "Isotone Kochsalzlösung i.v."
  },
  {
    "code" : "3001io",
    "display" : "Isotone Kochsalzlösung i.o."
  },
  {
    "code" : "3001sc",
    "display" : "Isotone Kochsalzlösung s.c."
  },
  {
    "code" : "3002iv",
    "display" : "Vollelektrolytlösung i.v."
  },
  {
    "code" : "3002io",
    "display" : "Vollelektrolytlösung i.o."
  },
  {
    "code" : "3002sc",
    "display" : "Vollelektrolytlösung s.c."
  },
  {
    "code" : "3097xx",
    "display" : "vorbehandelt mit Kristalloid (sämtliche Applikationsformen)"
  },
  {
    "code" : "3098iv",
    "display" : "sonstiges Kristalloid i.v."
  },
  {
    "code" : "3098io",
    "display" : "sonstiges Kristalloid i.o."
  },
  {
    "code" : "3098sc",
    "display" : "sonstiges Kristalloid s.c."
  },
  {
    "code" : "3101iv",
    "display" : "HÄS i.v."
  },
  {
    "code" : "3101io",
    "display" : "HÄS i.o."
  },
  {
    "code" : "3102iv",
    "display" : "SVR/Hyperosmol. NaCl i.v."
  },
  {
    "code" : "3102io",
    "display" : "SVR/Hyperosmol. NaCl i.o."
  },
  {
    "code" : "3103iv",
    "display" : "Gelatine i.v."
  },
  {
    "code" : "3103io",
    "display" : "Gelatine i.o."
  },
  {
    "code" : "3197xx",
    "display" : "vorbehandelt mit Kolloid (sämtliche Applikationsformen)"
  },
  {
    "code" : "3198iv",
    "display" : "sonstige i.v."
  },
  {
    "code" : "3198io",
    "display" : "sonstige i.o."
  },
  {
    "code" : "3198sc",
    "display" : "sonstige s.c."
  },
  {
    "code" : "999999",
    "display" : "keine Infusion"
  }]
}

```
