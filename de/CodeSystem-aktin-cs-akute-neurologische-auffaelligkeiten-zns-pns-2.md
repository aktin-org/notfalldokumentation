# Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2) (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2) (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* [Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2)](ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2.md)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.86"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_akute_neurologische_auffaelligkeiten_zns_pns_2",
  "title" : "Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2) (Code System)",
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
  "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Akute neurologische Auffälligkeiten (ZNS, PNS)“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NeurologischeAuffaelligkeiten2.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 19,
  "concept" : [{
    "code" : "-1",
    "display" : "nicht untersucht"
  },
  {
    "code" : "00",
    "display" : "keine"
  },
  {
    "code" : "01",
    "display" : "Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F"
  },
  {
    "code" : "02",
    "display" : "Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A"
  },
  {
    "code" : "03",
    "display" : "Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung)"
  },
  {
    "code" : "04",
    "display" : "Sehstörung/Doppelbilder"
  },
  {
    "code" : "05",
    "display" : "Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S"
  },
  {
    "code" : "06",
    "display" : "Schluckstörung"
  },
  {
    "code" : "07",
    "display" : "Sensibilitätsstörung"
  },
  {
    "code" : "08",
    "display" : "Gangunsicherheit/Schwindel"
  },
  {
    "code" : "09",
    "display" : "Herdblick"
  },
  {
    "code" : "10",
    "display" : "Übelkeit/Erbrechen"
  },
  {
    "code" : "11",
    "display" : "Kopfschmerzen"
  },
  {
    "code" : "12",
    "display" : "Meningismus"
  },
  {
    "code" : "13",
    "display" : "Babinski Zeichen"
  },
  {
    "code" : "14",
    "display" : "Querschnittsymptomatik"
  },
  {
    "code" : "96",
    "display" : "gegenüber Erstbefund keine Änderungen"
  },
  {
    "code" : "98",
    "display" : "Sonstige"
  },
  {
    "code" : "99",
    "display" : "nicht beurteilbar"
  }]
}

```
