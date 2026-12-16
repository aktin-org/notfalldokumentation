# Ärztliche Transportbegleitung (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Ärztliche Transportbegleitung (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Ärztliche Transportbegleitung](ValueSet-aktin-vs-aerztliche-transportbegleitung.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-aerztliche-transportbegleitung",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-aerztliche-transportbegleitung",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.9"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_aerztliche_transportbegleitung",
  "title" : "Ärztliche Transportbegleitung (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ärztliche Transportbegleitung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AerztlBegleit.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 7,
  "concept" : [{
    "code" : "00",
    "display" : "keine"
  },
  {
    "code" : "01",
    "display" : "Begleitung durch NA bodengebunden"
  },
  {
    "code" : "02",
    "display" : "Begleitung durch NA RTH"
  },
  {
    "code" : "03",
    "display" : "Begleitung durch Telenotarzt"
  },
  {
    "code" : "04",
    "display" : "Begleitung durch Krankenhaus-Arzt"
  },
  {
    "code" : "05",
    "display" : "Begleitung durch niedergelassenen Arzt"
  },
  {
    "code" : "98",
    "display" : "Begleitung durch sonstigen Arzt"
  }]
}

```
