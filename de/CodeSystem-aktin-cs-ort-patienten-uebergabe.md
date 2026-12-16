# Ort Patienten-Übergabe (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Ort Patienten-Übergabe (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Ort Patienten-Übergabe](ValueSet-aktin-vs-ort-patienten-uebergabe.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-ort-patienten-uebergabe",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ort-patienten-uebergabe",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.87"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_ort_patienten_uebergabe",
  "title" : "Ort Patienten-Übergabe (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ort Patienten-Übergabe“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: OrtPatUeberg.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 16,
  "concept" : [{
    "code" : "01",
    "display" : "ZNA/INA/PINA"
  },
  {
    "code" : "02",
    "display" : "INZ/KINZ"
  },
  {
    "code" : "03",
    "display" : "Schockraum"
  },
  {
    "code" : "04",
    "display" : "Intensivstation"
  },
  {
    "code" : "05",
    "display" : "Allgemeinstation"
  },
  {
    "code" : "06",
    "display" : "Herzkatheterlabor (HKL)"
  },
  {
    "code" : "07",
    "display" : "Stroke Unit"
  },
  {
    "code" : "08",
    "display" : "CT"
  },
  {
    "code" : "09",
    "display" : "OP direkt"
  },
  {
    "code" : "10",
    "display" : "Fachambulanz"
  },
  {
    "code" : "11",
    "display" : "Chest Pain Unit (CPU)"
  },
  {
    "code" : "12",
    "display" : "Kreisssaal"
  },
  {
    "code" : "13",
    "display" : "Arztpraxis"
  },
  {
    "code" : "14",
    "display" : "Notfall-/Bereitschaftspraxis"
  },
  {
    "code" : "15",
    "display" : "Einsatzstelle"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
