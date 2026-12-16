# Spezielle Maßnahmen (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Spezielle Maßnahmen (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Spezielle Maßnahmen](ValueSet-aktin-vs-spezielle-massnahmen.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-spezielle-massnahmen",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-spezielle-massnahmen",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.68"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_spezielle_massnahmen",
  "title" : "Spezielle Maßnahmen (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Spezielle Maßnahmen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SpezMassn.",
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
    "display" : "keine speziellen Maßnahmen durchgeführt"
  },
  {
    "code" : "01",
    "display" : "Kühlung lokal"
  },
  {
    "code" : "02",
    "display" : "Kühlung systemisch"
  },
  {
    "code" : "03",
    "display" : "Wärmemanagement"
  },
  {
    "code" : "04",
    "display" : "Entbindung"
  },
  {
    "code" : "05",
    "display" : "Neugeborenenversorgung"
  },
  {
    "code" : "06",
    "display" : "Krisenintervention"
  },
  {
    "code" : "07",
    "display" : "Kardioversion"
  },
  {
    "code" : "08",
    "display" : "Notfallnarkose"
  },
  {
    "code" : "09",
    "display" : "Tourniquet"
  },
  {
    "code" : "10",
    "display" : "Hämostyptica"
  },
  {
    "code" : "11",
    "display" : "Thoraxdrainage/Entlastungspunktion"
  },
  {
    "code" : "12",
    "display" : "Thorakotomie"
  },
  {
    "code" : "13",
    "display" : "REBOA (resuscitative endovascular balloon occlusion of the aorta)"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
