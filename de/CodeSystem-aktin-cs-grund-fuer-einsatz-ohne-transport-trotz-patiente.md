# Grund für Einsatz ohne Transport trotz Patientenkontakt (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Grund für Einsatz ohne Transport trotz Patientenkontakt (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Grund für Einsatz ohne Transport trotz Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.11"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_grund_fuer_einsatz_ohne_transport_trotz_patiente",
  "title" : "Grund für Einsatz ohne Transport trotz Patientenkontakt (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Grund für Einsatz ohne Transport trotz Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KeinTranspMitPat.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 14,
  "concept" : [{
    "code" : "01",
    "display" : "ambulante Versorgung, keine Klinikbehandlung notwendig"
  },
  {
    "code" : "02",
    "display" : "primäre Todesfeststellung (ohne CPR durch das dokumentierende RM)"
  },
  {
    "code" : "03",
    "display" : "Patient im Einsatzverlauf verstorben"
  },
  {
    "code" : "04",
    "display" : "Patient lehnt Transport ab"
  },
  {
    "code" : "05",
    "display" : "Hilfeleistung"
  },
  {
    "code" : "06",
    "display" : "an ambulanten Sektor verwiesen (ÄBD, Hausarzt etc.)"
  },
  {
    "code" : "07",
    "display" : "Patientenübergabe an Polizei"
  },
  {
    "code" : "08",
    "display" : "Unterstützung eines anderen Rettungsmittels"
  },
  {
    "code" : "09",
    "display" : "First Responder"
  },
  {
    "code" : "10",
    "display" : "Einsatzabbruch aus Wettergründen"
  },
  {
    "code" : "11",
    "display" : "Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt)"
  },
  {
    "code" : "12",
    "display" : "Rettungsmittel für Transport nicht geeignet"
  },
  {
    "code" : "13",
    "display" : "Transport durch Dritte (z.B. Angehörige, Taxi)"
  },
  {
    "code" : "98",
    "display" : "sonstige"
  }]
}

```
