# Vermutete Ursache des Kreislaufstillstandes (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Vermutete Ursache des Kreislaufstillstandes (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Vermutete Ursache des Kreislaufstillstandes](ValueSet-aktin-vs-vermutete-ursache-des-kreislaufstillstandes.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-vermutete-ursache-des-kreislaufstillstandes",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-vermutete-ursache-des-kreislaufstillstandes",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.95"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_vermutete_ursache_des_kreislaufstillstandes",
  "title" : "Vermutete Ursache des Kreislaufstillstandes (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Vermutete Ursache des Kreislaufstillstandes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: URKRSTST.",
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
    "display" : "kardial"
  },
  {
    "code" : "02",
    "display" : "Trauma"
  },
  {
    "code" : "03",
    "display" : "Ertrinken"
  },
  {
    "code" : "04",
    "display" : "Hypoxie"
  },
  {
    "code" : "05",
    "display" : "Intoxikation"
  },
  {
    "code" : "06",
    "display" : "ICB/SAB"
  },
  {
    "code" : "07",
    "display" : "SIDS"
  },
  {
    "code" : "08",
    "display" : "Verbluten"
  },
  {
    "code" : "09",
    "display" : "Stroke"
  },
  {
    "code" : "10",
    "display" : "metabolisch"
  },
  {
    "code" : "11",
    "display" : "Sepsis"
  },
  {
    "code" : "12",
    "display" : "Anaphylaxie"
  },
  {
    "code" : "13",
    "display" : "Stromschlag"
  },
  {
    "code" : "97",
    "display" : "sonstiges nicht medizinisch"
  },
  {
    "code" : "98",
    "display" : "sonstiges medizinisch"
  },
  {
    "code" : "99",
    "display" : "nicht bekannt"
  }]
}

```
