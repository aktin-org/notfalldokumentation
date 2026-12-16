# Zugang Ort (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Zugang Ort (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Zugang Ort](ValueSet-aktin-vs-zugang-ort.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-zugang-ort",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-zugang-ort",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.76"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_zugang_ort",
  "title" : "Zugang Ort (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Ort“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangOrt.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 20,
  "concept" : [{
    "code" : "01",
    "display" : "Handrücken"
  },
  {
    "code" : "02",
    "display" : "Unterarm"
  },
  {
    "code" : "03",
    "display" : "Ellenbeuge"
  },
  {
    "code" : "04",
    "display" : "Oberarm"
  },
  {
    "code" : "05",
    "display" : "Hals"
  },
  {
    "code" : "06",
    "display" : "Kopf"
  },
  {
    "code" : "07",
    "display" : "Bein"
  },
  {
    "code" : "08",
    "display" : "Fuss"
  },
  {
    "code" : "09",
    "display" : "V. basilica/cephalica"
  },
  {
    "code" : "10",
    "display" : "V. subclavia"
  },
  {
    "code" : "11",
    "display" : "V. jugularis int."
  },
  {
    "code" : "12",
    "display" : "V. jugularis ext."
  },
  {
    "code" : "13",
    "display" : "V. femoralis"
  },
  {
    "code" : "14",
    "display" : "Tibia proximal"
  },
  {
    "code" : "15",
    "display" : "Tibia distal"
  },
  {
    "code" : "16",
    "display" : "Humerus proximal"
  },
  {
    "code" : "17",
    "display" : "Sternum"
  },
  {
    "code" : "18",
    "display" : "A. radialis"
  },
  {
    "code" : "19",
    "display" : "A. femoralis"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  }]
}

```
