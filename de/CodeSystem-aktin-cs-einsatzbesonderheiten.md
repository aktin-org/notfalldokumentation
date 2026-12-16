# Einsatzbesonderheiten (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Einsatzbesonderheiten (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Einsatzbesonderheiten](ValueSet-aktin-vs-einsatzbesonderheiten.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-einsatzbesonderheiten",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-einsatzbesonderheiten",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.91"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_einsatzbesonderheiten",
  "title" : "Einsatzbesonderheiten (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Einsatzbesonderheiten“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Einsatzbesonderheiten.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 22,
  "concept" : [{
    "code" : "00",
    "display" : "keine"
  },
  {
    "code" : "01",
    "display" : "nächste geeignete Klink nicht aufnahmebereit"
  },
  {
    "code" : "02",
    "display" : "Pat. lehnt indizierte Maßnahmen ab"
  },
  {
    "code" : "03",
    "display" : "bewusster Therapieverzicht"
  },
  {
    "code" : "04",
    "display" : "indizierte Maßnahme aufgrund Kontraindikation nicht durchgeführt"
  },
  {
    "code" : "05",
    "display" : "Infektionstransport (mit Desinfektionsmaßnahmen)"
  },
  {
    "code" : "06",
    "display" : "aufwendiger Infektionstransport - über die reguläre Ausstattung hinausgehende Infektionsschutzmaßnahmen/- ausrüstung erforderlich"
  },
  {
    "code" : "07",
    "display" : "Schwerlasttransport"
  },
  {
    "code" : "08",
    "display" : "Zwangsunterbringung"
  },
  {
    "code" : "09",
    "display" : "aufwendige technische Rettung"
  },
  {
    "code" : "10",
    "display" : "Einsatz mit LNA/OrgL"
  },
  {
    "code" : "11",
    "display" : "mehrere Patienten"
  },
  {
    "code" : "12",
    "display" : "MANV"
  },
  {
    "code" : "13",
    "display" : "kein Notarzt in angemessener Zeit verfügbar"
  },
  {
    "code" : "14",
    "display" : "erschwerter Patientenzugang"
  },
  {
    "code" : "15",
    "display" : "verzögerte Patientenübergabe"
  },
  {
    "code" : "16",
    "display" : "Gewalt gegen Einsatzkräfte"
  },
  {
    "code" : "17",
    "display" : "Wahl der Zielklinik durch Dritte (z.B. HA, Klinikarzt,...)"
  },
  {
    "code" : "18",
    "display" : "Wahl der Zielklinik verursacht durch Patientenwunsch"
  },
  {
    "code" : "19",
    "display" : "Einsatzabbruch (dieses Einsatzes) wegen Folgeeinsatz"
  },
  {
    "code" : "20",
    "display" : "dieser Einsatz ist ein Folgeeinsatz"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
