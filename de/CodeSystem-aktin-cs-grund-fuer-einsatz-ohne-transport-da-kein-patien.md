# Grund für Einsatz ohne Transport, da kein Patientenkontakt (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Grund für Einsatz ohne Transport, da kein Patientenkontakt (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Grund für Einsatz ohne Transport, da kein Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.12"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_grund_fuer_einsatz_ohne_transport_da_kein_patien",
  "title" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Grund für Einsatz ohne Transport, da kein Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KeinTranspOhnePat.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 9,
  "concept" : [{
    "code" : "01",
    "display" : "Von Leitstelle abbestellt / Abbruch vor Erreichen des Notfallorts"
  },
  {
    "code" : "02",
    "display" : "Kein Patient vorgefunden oder Patient bereits abtransportiert"
  },
  {
    "code" : "03",
    "display" : "(Vorsorgliche) Bereitstellung"
  },
  {
    "code" : "04",
    "display" : "Gebietsabdeckung"
  },
  {
    "code" : "05",
    "display" : "Personaltransport (Notarztzubringer/LNA, OrgL,…)"
  },
  {
    "code" : "06",
    "display" : "Materialtransport (Blut, spez. Devices,…)"
  },
  {
    "code" : "07",
    "display" : "Einsatzabbruch aus Wettergründen"
  },
  {
    "code" : "08",
    "display" : "Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt)"
  },
  {
    "code" : "98",
    "display" : "sonstige"
  }]
}

```
