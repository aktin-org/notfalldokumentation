# Beobachtungen Präklinik ohne Standardcode - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Beobachtungen Präklinik ohne Standardcode 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-prae-beobachtung",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-beobachtung",
  "version" : "2.0.0",
  "name" : "AKTIN_CS_prae_beobachtung",
  "title" : "Beobachtungen Präklinik ohne Standardcode",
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
  "description" : "Vorläufige Codes für Beobachtungen der Präklinik, für die noch kein geprüfter SNOMED-CT- oder LOINC-Code festgelegt ist. Die Codes werden ersetzt, sobald ein Standardcode bestimmt ist.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 3,
  "concept" : [{
    "code" : "schmerz-tolerabel",
    "display" : "Schmerz tolerabel",
    "definition" : "Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel"
  },
  {
    "code" : "qsofa",
    "display" : "qSOFA-Score",
    "definition" : "quick Sequential Organ Failure Assessment, Wertebereich 0 bis 3"
  },
  {
    "code" : "news2",
    "display" : "NEWS2-Score",
    "definition" : "National Early Warning Score 2, Wertebereich 0 bis 20"
  }]
}

```
