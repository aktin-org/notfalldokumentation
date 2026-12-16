# Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen? (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen? (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](ValueSet-aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.93"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_lag_eine_reanimationssituation_vor_wurde_von_der",
  "title" : "Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen? (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Reanimationssituation.",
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
    "code" : "00",
    "display" : "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)"
  },
  {
    "code" : "01",
    "display" : "Reanimation durchgeführt durch dokumentierendes Rettungsmittel"
  },
  {
    "code" : "02",
    "display" : "Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über fehlendes Therapieziel eingestellt"
  },
  {
    "code" : "03",
    "display" : "Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über mutmaßlichen Patientenwillen eingestellt"
  },
  {
    "code" : "04",
    "display" : "Reanimation durch Andere durchgeführt mit fortbestehendem ROSC bei eigenem Eintreffen"
  },
  {
    "code" : "05",
    "display" : "Reanimation nicht durchgeführt, weil sichere Todeszeichen"
  },
  {
    "code" : "06",
    "display" : "Reanimation nicht durchgeführt, aufgrund mutmaßlichen Patientenwillens (z.B. DNR-Order)"
  },
  {
    "code" : "07",
    "display" : "Reanimation nicht durchgeführt, weil aussichtslose Grunderkrankung bekannt"
  },
  {
    "code" : "08",
    "display" : "Reanimation nicht durchgeführt, wegen aussichtsloser sonstiger Faktoren (z.B. Zeit überschritten)"
  }]
}

```
