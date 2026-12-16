# Patientenzustand bei Krankenhausaufnahme (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Patientenzustand bei Krankenhausaufnahme (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Patientenzustand bei Krankenhausaufnahme](ValueSet-aktin-vs-patientenzustand-bei-krankenhausaufnahme.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-patientenzustand-bei-krankenhausaufnahme",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-patientenzustand-bei-krankenhausaufnahme",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.100"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_patientenzustand_bei_krankenhausaufnahme",
  "title" : "Patientenzustand bei Krankenhausaufnahme (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Patientenzustand bei Krankenhausaufnahme“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KHAUF.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "01",
    "display" : "keine Krankenhausaufnahme, Tod an der Einsatzstelle"
  },
  {
    "code" : "02",
    "display" : "Krankenhausaufnahme mit ROSC"
  },
  {
    "code" : "03",
    "display" : "Krankenhausaufnahme unter laufender Reanimation"
  }]
}

```
