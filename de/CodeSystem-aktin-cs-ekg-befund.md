# EKG-Befund (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: EKG-Befund (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [EKG-Befund](ValueSet-aktin-vs-ekg-befund.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-ekg-befund",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-ekg-befund",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.30"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_ekg_befund",
  "title" : "EKG-Befund (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „EKG-Befund“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EKGBefund1, EKGBefund2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 15,
  "concept" : [{
    "code" : "-1",
    "display" : "kein EKG durchgeführt"
  },
  {
    "code" : "01",
    "display" : "Sinusrhythmus"
  },
  {
    "code" : "02",
    "display" : "absolute Arrhythmie"
  },
  {
    "code" : "03",
    "display" : "AV-Block II"
  },
  {
    "code" : "04",
    "display" : "AV-Block III"
  },
  {
    "code" : "05",
    "display" : "schmale QRS-Tachykardie"
  },
  {
    "code" : "06",
    "display" : "breite QRS-Tachykardie"
  },
  {
    "code" : "07",
    "display" : "Kammerflimmern"
  },
  {
    "code" : "08",
    "display" : "pulslose elektrische Aktivität"
  },
  {
    "code" : "09",
    "display" : "Asystolie"
  },
  {
    "code" : "10",
    "display" : "Schrittmacherrhythmus"
  },
  {
    "code" : "11",
    "display" : "signifikante ST-Hebungen"
  },
  {
    "code" : "12",
    "display" : "Schenkelblock"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  },
  {
    "code" : "99",
    "display" : "nicht durchführbar/nicht beurteilbar"
  }]
}

```
