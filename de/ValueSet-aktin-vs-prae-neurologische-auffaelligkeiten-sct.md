# Akute neurologische Auffälligkeiten (SNOMED CT) - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Akute neurologische Auffälligkeiten (SNOMED CT) 

 **References** 

* [Neurologische Auffälligkeit (Präklinik)](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-prae-neurologische-auffaelligkeiten-sct",
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-prae-neurologische-auffaelligkeiten-sct",
  "version" : "2.0.0",
  "name" : "AKTIN_VS_prae_neurologische_auffaelligkeiten_sct",
  "title" : "Akute neurologische Auffälligkeiten (SNOMED CT)",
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
  "description" : "SNOMED-CT-Codes für Akute neurologische Auffälligkeiten in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-neurologische-auffaelligkeiten.",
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
        "code" : "281900007",
        "display" : "No abnormality detected"
      },
      {
        "code" : "280816001",
        "display" : "Facial palsy"
      },
      {
        "code" : "713512009",
        "display" : "Muscle weakness of upper limb"
      },
      {
        "code" : "1137412000",
        "display" : "Weakness of muscle of lower limb"
      },
      {
        "code" : "63102001",
        "display" : "Visual disturbance"
      },
      {
        "code" : "29164008",
        "display" : "Disturbance in speech"
      },
      {
        "code" : "40739000",
        "display" : "Dysphagia"
      },
      {
        "code" : "85972008",
        "display" : "Sensory disorder"
      },
      {
        "code" : "404640003",
        "display" : "Dizziness"
      },
      {
        "code" : "1231632004",
        "display" : "Sustained horizontal conjugate gaze deviation"
      },
      {
        "code" : "16932000",
        "display" : "Nausea and vomiting"
      },
      {
        "code" : "25064002",
        "display" : "Headache"
      },
      {
        "code" : "437986008",
        "display" : "Meningism"
      },
      {
        "code" : "246586009",
        "display" : "Extensor plantar response"
      },
      {
        "code" : "60389000",
        "display" : "Paraplegia"
      },
      {
        "code" : "74964007",
        "display" : "Other"
      }]
    }]
  }
}

```
