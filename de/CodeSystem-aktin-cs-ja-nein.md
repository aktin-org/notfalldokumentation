# Ja / Nein (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Ja / Nein (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Ja / Nein](ValueSet-aktin-vs-ja-nein.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-ja-nein",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.10"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_ja_nein",
  "title" : "Ja / Nein (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ja / Nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NotarztNachgefordert, TNANachgefordert, KollapsBeobachtet, AnkunftVorRettungsdienst, PatPseudonym, GebDatGeschaetzt, BMIunter40, Dialysepflichtigkeit, Infektiositaet, SauerstoffsaettigungRaumluft1, HerzfrequenzRhythmisch1, VBeatmung, VBeatmungDetail, KatecholaminPflicht, KatecholaminTherapie, FortlaufendSedierung, VigilanzMinderung, InvasivBlutdruck, IndikationArztbegleitung, Heimbeatmung, Heimsauerstoff, SoSiTransport, SauerstoffsaettigungRaumluft2, HerzfrequenzRhythmisch2, UebergVerzoegert, AnmeldungPatient, SPORT, ReanimationFeedback, ReanimationTelefon.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "01",
    "display" : "Ja"
  },
  {
    "code" : "02",
    "display" : "Nein"
  }]
}

```
