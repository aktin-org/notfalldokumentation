# EKG-Befund (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: EKG-Befund (SNOMED CT) 

 **References** 

* [EKG-Befund (Präklinik)](StructureDefinition-aktin-pr-prae-ekg-befund.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-ekg-befund-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-ekg-befund-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_ekg_befund_sct",
  "title" : "EKG-Befund (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für EKG-Befund in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-ekg-befund.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement.",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "64730000",
        "display" : "Normal sinus rhythm"
      },
      {
        "code" : "49436004",
        "display" : "Atrial fibrillation"
      },
      {
        "code" : "195042002",
        "display" : "Second degree atrioventricular block",
        "designation" : [{
          "language" : "de-DE",
          "value" : "AV-Block II"
        }]
      },
      {
        "code" : "27885002",
        "display" : "Complete atrioventricular block",
        "designation" : [{
          "language" : "de-DE",
          "value" : "AV-Block III"
        }]
      },
      {
        "code" : "6456007",
        "display" : "Supraventricular tachycardia"
      },
      {
        "code" : "1220643007",
        "display" : "Regular wide QRS complex tachycardia"
      },
      {
        "code" : "71908006",
        "display" : "Ventricular fibrillation",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Kammerflimmern"
        }]
      },
      {
        "code" : "234172002",
        "display" : "Pulseless electrical activity",
        "designation" : [{
          "language" : "de-DE",
          "value" : "pulslose elektrische Aktivität"
        }]
      },
      {
        "code" : "397829000",
        "display" : "Asystole",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Asystolie"
        }]
      },
      {
        "code" : "10370003",
        "display" : "Rhythm from artificial pacing",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schrittmacherrhythmus"
        }]
      },
      {
        "code" : "76388001",
        "display" : "ST segment elevation",
        "designation" : [{
          "language" : "de-DE",
          "value" : "signifikante ST-Hebungen"
        }]
      },
      {
        "code" : "6374002",
        "display" : "Bundle branch block",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Schenkelblock"
        }]
      },
      {
        "code" : "74964007",
        "display" : "Other",
        "designation" : [{
          "language" : "de-DE",
          "value" : "Sonstige"
        }]
      }]
    }]
  }
}

```
