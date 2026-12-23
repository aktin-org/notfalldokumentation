# Resource AKTIN Notfalldokumentation



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "org.aktin.notfalldokumentation",
  "language" : "de",
  "url" : "http://aktin.org/fhir/ImplementationGuide/org.aktin.notfalldokumentation",
  "version" : "2.0.0",
  "name" : "AKTIN_Notfalldokumentation",
  "title" : "AKTIN Notfalldokumentation",
  "status" : "draft",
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
  "description" : "FHIR-Artefakte für die AKTIN Notfalldokumentation und einem kommenden FHIR Implementation Guide",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "packageId" : "org.aktin.notfalldokumentation",
  "license" : "CC0-1.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  },
  {
    "id" : "hl7_fhir_uv_xver_r5_r4",
    "uri" : "http://hl7.org/fhir/uv/xver/ImplementationGuide/hl7.fhir.uv.xver-r5.r4",
    "packageId" : "hl7.fhir.uv.xver-r5.r4",
    "version" : "0.1.0"
  },
  {
    "id" : "ihedterminology",
    "uri" : "http://fhir.de/packages/de.ihe-d.terminology/ImplementationGuide/de.ihe-d.terminology",
    "packageId" : "de.ihe-d.terminology",
    "version" : "3.0.1"
  },
  {
    "id" : "dvmd_kdl_r4",
    "uri" : "http://fhir.org/packages/dvmd.kdl.r4/ImplementationGuide/dvmd.kdl.r4",
    "packageId" : "dvmd.kdl.r4",
    "version" : "2025.0.1"
  },
  {
    "id" : "de_gematik_terminology",
    "uri" : "https://gematik.de/fhir/terminology/ImplementationGuide/de.gematik.terminology",
    "packageId" : "de.gematik.terminology",
    "version" : "1.0.6"
  },
  {
    "id" : "de_gematik_ti",
    "uri" : "https://gematik.de/fhir/ti/ImplementationGuide/de.gematik.ti",
    "packageId" : "de.gematik.ti",
    "version" : "1.3.1"
  },
  {
    "id" : "de_fhir_medication",
    "uri" : "http://ig.fhir.de/igs/medication/ImplementationGuide/de.fhir.medication",
    "packageId" : "de.fhir.medication",
    "version" : "1.0.7"
  },
  {
    "id" : "de_medizininformatikinitiative_kerndatensatz_base",
    "uri" : "https://www.medizininformatik-initiative.de/fhir/modul-base/ImplementationGuide/mii-ig-base",
    "packageId" : "de.medizininformatikinitiative.kerndatensatz.base",
    "version" : "2026.0.0"
  },
  {
    "id" : "de_medizininformatikinitiative_kerndatensatz_meta",
    "uri" : "https://www.medizininformatik-initiative.de/fhir/modul-meta/ImplementationGuide/mii-ig-meta",
    "packageId" : "de.medizininformatikinitiative.kerndatensatz.meta",
    "version" : "2026.0.0"
  },
  {
    "id" : "hl7_fhir_uv_sdc",
    "uri" : "http://hl7.org/fhir/uv/sdc/ImplementationGuide/hl7.fhir.uv.sdc",
    "packageId" : "hl7.fhir.uv.sdc",
    "version" : "4.0.0"
  },
  {
    "id" : "de_gematik_isik",
    "uri" : "http://fhir.org/packages/de.gematik.isik/ImplementationGuide/de.gematik.isik",
    "packageId" : "de.gematik.isik",
    "version" : "6.0.0"
  },
  {
    "id" : "de_basisprofil_r4",
    "uri" : "http://fhir.org/packages/de.basisprofil.r4/ImplementationGuide/de.basisprofil.r4",
    "packageId" : "de.basisprofil.r4",
    "version" : "1.6.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.1"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2024+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-default-lang"
      },
      {
        "url" : "value",
        "valueString" : "de"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludettl"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "display-warnings"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "validation"
      },
      {
        "url" : "value",
        "valueString" : "check-must-support"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "input/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "template/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "http://aktin.org/fhir/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "wantGen-ttl"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "wantGen-ttl-html"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-12-kanal-ekg.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-12-kanal-ekg"
      },
      "name" : "12-Kanal-EKG",
      "description" : "Value Set für die Werteliste „12-Kanal-EKG“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-12-kanal-ekg.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-12-kanal-ekg"
      },
      "name" : "12-Kanal-EKG (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „12-Kanal-EKG“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EKG12Kanal.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-abschlussdiagnose.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-abschlussdiagnose"
      },
      "name" : "Abschlussdiagnose (AKTIN)",
      "description" : "Abschlussdiagnose der Notaufnahme auf Basis von ISiKDiagnose (ISiK 6.0.0)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-airway-massnahmen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-airway-massnahmen"
      },
      "name" : "Airway Maßnahmen",
      "description" : "Value Set für die Werteliste „Airway Maßnahmen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-airway-massnahmen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-airway-massnahmen"
      },
      "name" : "Airway Maßnahmen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Airway Maßnahmen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Airway.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-airway-massnahmen2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-airway-massnahmen2"
      },
      "name" : "Airway Maßnahmen2",
      "description" : "Value Set für die Werteliste „Airway Maßnahmen2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-airway-massnahmen2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-airway-massnahmen2"
      },
      "name" : "Airway Maßnahmen2 (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Airway Maßnahmen2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Airway2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-notaufnahmeregister-transitionsversion"
      },
      "name" : "AKTIN Mapping Notaufnahmeregister Transitionsversion",
      "description" : "Mapping der Elemente des logischen Modells Notaufnahmeregister Transitionsversion (ART-DECOR-Transaktion 2.16.840.1.113883.2.6.60.3.4.60) auf die Profile und Elemente der Episodenzusammenfassung Notaufnahmeregister.\n\nAlle Elemente der Transaktion haben ein Zielprofil.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-aktin-qq-ersteinschatzung.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/aktin-qq-ersteinschatzung"
      },
      "name" : "AKTIN Registermeldung als Questionnaire: Ersteinschätzung",
      "description" : "AKTIN Registermeldung als Questionnaire: Ersteinschätzung, Beispiel nicht zur Implementierung.\n\nSzenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) als kleine Beispiel-Registermeldung.\n\nEntwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung\nfür Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und\nKommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg\nund dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-aktin-qq-nokeda.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/aktin-qq-nokeda"
      },
      "name" : "AKTIN Registermeldung als Questionnaire: NoKeda",
      "description" : "AKTIN Registermeldung als Questionnaire: NoKeda.\n\nSzenario mit Datenelementen\naus dem Datensatz Notfalldokumentation (2025) zur Übermittlung der Daten für NoKeda.\n\n\nEntwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären\nVereinigung\nfür Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für\nInformations- und\nKommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN),\ndie Universität Magdeburg\nund dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beobachtungen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beobachtungen"
      },
      "name" : "AKTIN-Codes für Beobachtungen ohne Standardcode (Code System)",
      "description" : "AKTIN-Codes für Beobachtungen, für die es keinen passenden Code in LOINC oder SNOMED CT gibt.\n\n**Regel**\n\nStandardcodes haben Vorrang. Ein Code steht nur in diesem Code System, solange für die Beobachtung kein Standardcode bestimmt ist. Wird später ein Standardcode bestimmt, tritt er im Profil als weiteres Coding neben den AKTIN-Code. Der AKTIN-Code bleibt für eine Übergangszeit gültig, damit die Zuordnung jederzeit eindeutig ist.\n\n**Herkunft**\n\nDas Code System hieß bis zur Version 1.0.0 des Leitfadens „Zukünftige LOINC Terme“ (aktin-cs-future-loincs) und in ART-DECOR zuletzt „Kandidaten LOINC Terme“ (aktin-cs-candidate-loincs). Die OID und alle bisherigen Codes sind unverändert. Anträge bei LOINC sind bisher nicht gestellt. Das Präfix FLN der älteren Codes stammt aus dieser Zeit und hat keine eigene Bedeutung mehr. Das Code System gilt für die Szenarien Notaufnahme und Präklinische Notfalldokumentation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-neurologische-auffaelligkeiten-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-neurologische-auffaelligkeiten-sct"
      },
      "name" : "Akute neurologische Auffälligkeiten (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Akute neurologische Auffälligkeiten in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-neurologische-auffaelligkeiten.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns"
      },
      "name" : "Akute neurologische Auffälligkeiten (ZNS, PNS)",
      "description" : "Value Set für die Werteliste „Akute neurologische Auffälligkeiten (ZNS, PNS)“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns"
      },
      "name" : "Akute neurologische Auffälligkeiten (ZNS, PNS) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Akute neurologische Auffälligkeiten (ZNS, PNS)“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NeurologischeAuffaelligkeiten1.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2"
      },
      "name" : "Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2)",
      "description" : "Value Set für die Werteliste „Akute neurologische Auffälligkeiten (ZNS, PNS)“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2"
      },
      "name" : "Akute neurologische Auffälligkeiten (ZNS, PNS) (Variante 2) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Akute neurologische Auffälligkeiten (ZNS, PNS)“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NeurologischeAuffaelligkeiten2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-allergie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-allergie"
      },
      "name" : "Allergie (AKTIN)",
      "description" : "Allergie oder Unverträglichkeit des Patienten als Freitext mit optional codiertem Agens",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-alter.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-alter"
      },
      "name" : "Alter (Präklinik)",
      "description" : "Alter der Patientin oder des Patienten zum Zeitpunkt des Einsatzes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-xt-prae-alter-sicherheit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-xt-prae-alter-sicherheit"
      },
      "name" : "Alter gesichert oder geschätzt",
      "description" : "Gibt an, ob das Alter der Patientin oder des Patienten gesichert oder geschätzt ist (ValiditaetAlter, 5053).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-age-in-categories.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-age-in-categories"
      },
      "name" : "Alter in Kategorien",
      "description" : "Alter in Kategorien",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-alter-in-kategorien.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-alter-in-kategorien"
      },
      "name" : "Alter in Kategorien (Code System)",
      "description" : "Alter in Kategorien",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-amputation.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-amputation"
      },
      "name" : "Amputation",
      "description" : "Value Set für die Werteliste „Amputation“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-amputation.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-amputation"
      },
      "name" : "Amputation (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Amputation“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Amputation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-andere-entlassungsarten.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-andere-entlassungsarten"
      },
      "name" : "Andere Entlassungsarten (Code System)",
      "description" : "Entlassungsarten (discharge disposition codes) der AKTIN Notfalldokumentation. In FHIR wird nur der Code 6 „Kein Arztkontakt“ verwendet. Die Codes 1 bis 5 gelten nur noch in der CDA-Transitionsversion und sind in FHIR durch SNOMED-CT-Codes ersetzt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-other-triage-systems.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-other-triage-systems"
      },
      "name" : "Andere Triagesysteme (Code System)",
      "description" : "Liste und Codes nicht internationaler Triagesysteme",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-anmeldung-wo.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-anmeldung-wo"
      },
      "name" : "Anmeldung wo",
      "description" : "Value Set für die Werteliste „Anmeldung wo“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-anmeldung-wo.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-anmeldung-wo"
      },
      "name" : "Anmeldung wo (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Anmeldung wo“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AnmeldungWo.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-antibiotikaallergie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-antibiotikaallergie"
      },
      "name" : "Antibiotikaallergie (AKTIN)",
      "description" : "Abgeleitete Angabe, ob eine Allergie gegen Antibiotika besteht (Datenelement 21598)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-antikoagulanzien-vor-dem-notfallereignis.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-antikoagulanzien-vor-dem-notfallereignis"
      },
      "name" : "Antikoagulanzien vor dem Notfallereignis",
      "description" : "Value Set für die Werteliste „Antikoagulanzien vor dem Notfallereignis“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-antikoagulanzien-vor-dem-notfallereignis"
      },
      "name" : "Antikoagulanzien vor dem Notfallereignis (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Antikoagulanzien vor dem Notfallereignis“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AntikoagulanzienVorEreignis.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"
      },
      "name" : "Atemfrequenz",
      "description" : "Atemzüge des Patienten pro Minute",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-atemunterstuetzung-beatmung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-atemunterstuetzung-beatmung"
      },
      "name" : "Atemunterstützung - Beatmung",
      "description" : "Value Set für die Werteliste „Atemunterstützung - Beatmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-atemunterstuetzung-beatmung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-atemunterstuetzung-beatmung"
      },
      "name" : "Atemunterstützung - Beatmung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Atemunterstützung - Beatmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atemunterst.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-atmung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-atmung"
      },
      "name" : "Atmung (klinisch) (Präklinik)",
      "description" : "Klinischer Befund der Atmung im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-aufenthalt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-aufenthalt"
      },
      "name" : "Aufenthalt (AKTIN)",
      "description" : "Aufenthalt in der Notaufnahme.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-aufenthaltsorte.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-aufenthaltsorte"
      },
      "name" : "Aufenthaltsorte",
      "description" : "Aufenthaltsorte",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-augen-oeffnen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-augen-oeffnen"
      },
      "name" : "Augen öffnen",
      "description" : "Value Set für die Werteliste „Augen öffnen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-augen-oeffnen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-augen-oeffnen"
      },
      "name" : "Augen öffnen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Augen öffnen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: GCSAugenOeffnen1.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-beatmung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-beatmung"
      },
      "name" : "Beatmung",
      "description" : "Value Set für die Werteliste „Beatmung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beatmung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beatmung"
      },
      "name" : "Beatmung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beatmung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Beatmung.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-befundzeitpunkt.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-befundzeitpunkt"
      },
      "name" : "Befundzeitpunkt Präklinik",
      "description" : "Erstbefund oder Abschlussbefund bei Übergabe",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-prae-befundzeitpunkt.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-prae-befundzeitpunkt"
      },
      "name" : "Befundzeitpunkt Präklinik (Code System)",
      "description" : "Kennzeichnet, ob ein Befund des Notfalleinsatzes zum Erstbefund oder zum Abschlussbefund bei Übergabe gehört. Die Kennzeichnung steht als zusätzliche Kategorie in Observation.category.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-beginn-der-herzdruckmassage-durch.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-beginn-der-herzdruckmassage-durch"
      },
      "name" : "Beginn der Herzdruckmassage durch",
      "description" : "Value Set für die Werteliste „Beginn der Herzdruckmassage durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beginn-der-herzdruckmassage-durch"
      },
      "name" : "Beginn der Herzdruckmassage durch (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beginn der Herzdruckmassage durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZCHDM.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/aktin-beispiel-prae-trauma-qr"
      },
      "name" : "Beispiel Präklinik Trauma: QuestionnaireResponse (Auszug, Entwurf ohne klinische Prüfung)",
      "description" : "Auszug einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll für einen Fahrradsturz mit Verdacht auf eine Fraktur des Unterarms. Die Antwort enthält nicht alle Pflichtfelder und trägt deshalb den Status in-progress. Der Verlauf ist für den Leitfaden entworfen und klinisch nicht geprüft.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/aktin-beispiel-prae-storyboard2-qr"
      },
      "name" : "Beispiel Präklinik zum Storyboard 2: QuestionnaireResponse (Auszug)",
      "description" : "Auszug einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll mit den Angaben, aus denen die präklinische Episodenzusammenfassung aktin-beispiel-prae-storyboard2 entsteht. Der Auszug enthält nicht alle Pflichtfelder des Questionnaire und trägt deshalb den Status in-progress.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-aktin-beispiel-prae-storyboard2.html"
      }],
      "reference" : {
        "reference" : "Bundle/aktin-beispiel-prae-storyboard2"
      },
      "name" : "Beispiel Präklinik zum Storyboard 2: Urosepsis (Präklinische Episodenzusammenfassung)",
      "description" : "Dokument-Bundle des Rettungsdienstes zum Storyboard 2 mit angenommenen Werten: Einsatz mit Einsatznummer, Notfallepisode, Erstbefund und Abschlussbefund mit Vitalwerten, Bewusstseinslage, GCS, Blutzucker und qSOFA, Verdachtsdiagnose Sepsis, Vollelektrolytlösung 500 ml. Erwartetes Ergebnis der Transformation der QuestionnaireResponse aktin-beispiel-prae-storyboard2-qr.",
      "exampleCanonical" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-prae-bundle-episodenzusammenfassung"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-aktin-beispiel-transitionsversion-storyboard1.html"
      }],
      "reference" : {
        "reference" : "Bundle/aktin-beispiel-transitionsversion-storyboard1"
      },
      "name" : "Beispiel Storyboard 1: Distorsion Sprunggelenk (Transitionsversion)",
      "description" : "Dokument-Bundle zu Storyboard 1: Selbstvorstellung nach Distorsionstrauma, Ersteinschätzung nach MTS (grün), CEDIS 557, Vitalparameter, CT Sprunggelenk, Orthese, Diclofenac und Ibuprofen, Entlassung in die hausärztliche Versorgung, Abschlussdiagnose S93.48",
      "exampleCanonical" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-aktin-beispiel-transitionsversion-storyboard2.html"
      }],
      "reference" : {
        "reference" : "Bundle/aktin-beispiel-transitionsversion-storyboard2"
      },
      "name" : "Beispiel Storyboard 2: Urosepsis (Transitionsversion)",
      "description" : "Dokument-Bundle zu Storyboard 2: Einweisung durch den KV-Notdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (orange), CEDIS 007, Vitalparameter mit GCS und Pupillenbefunden, BGA, EKG und Mikrobiologie angefordert, Isolation nicht durchgeführt, Imipenem und Vollelektrolytlösung, Verlegung auf die Intensivstation, Abschlussdiagnosen A41.58 und R57.2",
      "exampleCanonical" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-aktin-beispiel-transitionsversion-storyboard3.html"
      }],
      "reference" : {
        "reference" : "Bundle/aktin-beispiel-transitionsversion-storyboard3"
      },
      "name" : "Beispiel Storyboard 3: Fahrradsturz (Transitionsversion, Entwurf ohne klinische Prüfung)",
      "description" : "Dokument-Bundle zu Storyboard 3, Fortsetzung des präklinischen Beispiels: Zuweisung durch den Rettungsdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (gelb), CEDIS 556, Unfallursache, Unfallkinetik, Fahrzeug des Verunfallten (Fahrrad) und daraus abgeleitete Unfallart Traumaregister (V19), Vitalparameter mit Schmerz, zwei Röntgenuntersuchungen, Reposition und Gipsschiene, Metamizol, Abschlussdiagnose S52.51 mit Seitenlokalisation rechts, Entlassung mit Wiedervorstellung. Entwurf ohne klinische Prüfung.",
      "exampleCanonical" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Procedure"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Procedure-BeispielCTKopfNichtDurchgefuehrt.html"
      }],
      "reference" : {
        "reference" : "Procedure/BeispielCTKopfNichtDurchgefuehrt"
      },
      "name" : "Beispiel: Kopf-CT nicht durchgeführt",
      "description" : "Antwort „Nein“ auf „Wurde ein selektives Kopf-CT durchgeführt?“",
      "exampleCanonical" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-beschreibung-des-einsatzortes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-beschreibung-des-einsatzortes"
      },
      "name" : "Beschreibung des Einsatzortes",
      "description" : "Value Set für die Werteliste „Beschreibung des Einsatzortes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beschreibung-des-einsatzortes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beschreibung-des-einsatzortes"
      },
      "name" : "Beschreibung des Einsatzortes (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beschreibung des Einsatzortes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EinsatzortTyp.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-complaint-dynamics.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-complaint-dynamics"
      },
      "name" : "Beschwerdedynamik",
      "description" : "Beschwerdedynamik",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"
      },
      "name" : "Beschwerden bei Vorstellung CEDIS (AKTIN)",
      "description" : "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-beste-motorische-reaktion.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-beste-motorische-reaktion"
      },
      "name" : "Beste motorische Reaktion",
      "description" : "Value Set für die Werteliste „Beste motorische Reaktion“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beste-motorische-reaktion.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beste-motorische-reaktion"
      },
      "name" : "Beste motorische Reaktion (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beste motorische Reaktion“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: GCSMotorischArmRechts1, GCSMotorischArmLinks1, GCSMotorischBeinRechts1, GCSMotorischBeinLinks1.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-beste-verbale-reaktion.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-beste-verbale-reaktion"
      },
      "name" : "Beste verbale Reaktion",
      "description" : "Value Set für die Werteliste „Beste verbale Reaktion“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-beste-verbale-reaktion.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-beste-verbale-reaktion"
      },
      "name" : "Beste verbale Reaktion (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Beste verbale Reaktion“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: GCSVerbaleReaktion1.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-bewusstseinslage.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-bewusstseinslage"
      },
      "name" : "Bewusstseinslage",
      "description" : "Value Set für die Werteliste „Bewusstseinslage“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-bewusstseinslage.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-bewusstseinslage"
      },
      "name" : "Bewusstseinslage (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Bewusstseinslage“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Bewusstsein1, Bewusstsein2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-bewusstseinslage.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-bewusstseinslage"
      },
      "name" : "Bewusstseinslage (Präklinik)",
      "description" : "Bewusstseinslage im Erstbefund oder Abschlussbefund des Notfalleinsatzes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-bewusstseinslage-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-bewusstseinslage-sct"
      },
      "name" : "Bewusstseinslage (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Bewusstseinslage in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-bewusstseinslage.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-bga-angefordert.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-bga-angefordert"
      },
      "name" : "BGA angefordert (AKTIN)",
      "description" : "Wurde eine BGA angefordert?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-blutdruck.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-blutdruck"
      },
      "name" : "Blutdruck",
      "description" : "Datenelemente des Blutdrucks",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-blutzucker.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-blutzucker"
      },
      "name" : "Blutzucker",
      "description" : "Value Set für die Werteliste „Blutzucker“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-blutzucker.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-blutzucker"
      },
      "name" : "Blutzucker (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Blutzucker“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Blutzuckerwert1, Blutzuckerwert2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-blutzucker.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-blutzucker"
      },
      "name" : "Blutzucker (Präklinik)",
      "description" : "Blutzuckermessung im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister"
      },
      "name" : "Bundle (Episodenzusammenfassung Notaufnahmeregister)",
      "description" : "Bundle für Informationen zu einer Behandlungsepisode in der Notaufnahme.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-bundle-episodenzusammenfassung"
      },
      "name" : "Bundle (Präklinische Episodenzusammenfassung)",
      "description" : "Dokument-Bundle der präklinischen Episodenzusammenfassung. Erste Ressource ist die Composition.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-cedis30.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-cedis30"
      },
      "name" : "CEDIS Presenting Complaint List 3.0",
      "description" : "CEDIS Presenting Complaint List 3.0",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-cedis30.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-cedis30"
      },
      "name" : "CEDIS Presenting Complaint List 3.0 (Code System)",
      "description" : "CEDIS Presenting Complaint List 3.0 (URI 1.2.276.0.76.11.61--20160221000000)\nLegenda\n* CEDIS = Canadian Emergency Department Information System;\n* ICD-10 = International Classification of Diseases and Related Health Problems, 10th revision;\n* ENT = ear, nose and throat;\n* URTI = upper respiratory tract infection;\n* NOS = not otherwise specified;\n* UTI = urinary tract infection;\n* CVA = congenital ventricular aneurysm.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-circulation-zugang2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-circulation-zugang2"
      },
      "name" : "Circulation Zugang2",
      "description" : "Value Set für die Werteliste „Circulation Zugang2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-circulation-zugang2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-circulation-zugang2"
      },
      "name" : "Circulation Zugang2 (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Circulation Zugang2“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: CirculationZugang2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"
      },
      "name" : "Composition (Episodenzusammenfassung Notaufnahmeregister)",
      "description" : "Informationen zu einer Behandlungsepisode in der Notaufnahme. Zusammenfassung im Rahmen des Notaufnahmeregisters von AKTIN als FHIR Dokument.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-episodenzusammenfassung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-episodenzusammenfassung"
      },
      "name" : "Composition (Präklinische Episodenzusammenfassung)",
      "description" : "Klinisch relevante Angaben aus einem Notfalleinsatz des Rettungsdienstes als FHIR-Dokument. Die präklinische Episodenzusammenfassung ist das Ergebnis der Transformation einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll. Sie umfasst vorerst die Elemente der Priorität 1.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-cedis.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-cedis"
      },
      "name" : "ConceptMap Notaufnahme: Beschwerden nach CEDIS, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Ausnahmewerte der Werteliste „CEDIS Presenting Complaint List 3.0“ (1.2.276.0.76.11.61) in der Version vom 2016-02-21, an die das CDA-Template der Transitionsversion bindet, der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. „Sonstiges“ wird zu SNOMED CT 74964007. „Unbekannt“ ist in diesem Leitfaden kein Code, sondern eine fehlende Angabe mit der Erweiterung data-absent-reason. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-entlassung.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-entlassung"
      },
      "name" : "ConceptMap Notaufnahme: Entlassung, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Discharge Disposition Codes“ (1.2.276.0.76.11.56) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion (encompassingEncounter) bindet, den Codes der Werteliste „Typ Entlassung“ (1.2.276.0.76.3.1.195.11.7) zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Werteliste. Der Code 6 „kein Arztkontakt“ ist in beiden gleich.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-pupillenreaktion.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-pupillenreaktion"
      },
      "name" : "ConceptMap Notaufnahme: Pupillenreaktion, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet den Ausnahmewert der Werteliste „Pupillenreaktion“ (1.2.276.0.76.11.50) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes prompt, träge und keine gelten in FHIR unverändert, die Werteliste führt zusätzlich die LOINC-Antwortcodes der MII. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-pupillenweite"
      },
      "name" : "ConceptMap Notaufnahme: Pupillenweite, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet den Ausnahmewert der Werteliste „Pupillenweite (quantitativ)“ (1.2.276.0.76.11.49) in der Version vom 2015-11-17, an die das CDA-Template der Transitionsversion bindet, der Abbildung in diesem Leitfaden zu. Die Codes eng, mittel und weit gelten in FHIR unverändert, die Werteliste führt zusätzlich SNOMED CT. „Unbekannt“ ist hier kein Code, sondern eine fehlende Angabe mit dataAbsentReason.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-transportmittel.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-transportmittel"
      },
      "name" : "ConceptMap Notaufnahme: Transportmittel, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Transportmethode“ (1.2.276.0.76.11.41) in der Version vom 2015-11-17 den SNOMED-CT-Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Versionen zu (NOTD-59, NOTD-62). Die Unterscheidung der Fahrzeugtypen geht bei der Zuordnung verloren. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-verlegung.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-verlegung"
      },
      "name" : "ConceptMap Notaufnahme: Typ Verlegung, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Referral actions“ (1.2.276.0.76.11.53) in der Version vom 2015-11-17 den Codes der Werteliste „Typ Verlegung“ (1.2.276.0.76.3.1.195.11.26) zu, die dieser Leitfaden verwendet. Das CDA-Template der Transitionsversion lässt beide Wertelisten zu (NOTD-58, NOTD-63). Die internen Verlegungen 1, 3 und 5 sind in beiden gleich und stehen nicht in der ConceptMap.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-unfallart-traumaregister.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-unfallart-traumaregister"
      },
      "name" : "ConceptMap Notaufnahme: Unfallart Traumaregister, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Unfallart Traumaregister“ (1.2.276.0.76.3.1.195.11.18) in der Version vom 2024-08-08, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die bisherigen Codes V29.91 und V29.99 stammen aus der US-Fassung ICD-10-CM und sind in der ICD-10 der WHO nicht enthalten. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-unfallursache.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-unfallursache"
      },
      "name" : "ConceptMap Notaufnahme: Unfallursache, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Unfallursache“ (1.2.276.0.76.3.1.195.11.6) in der Version vom 2024-02-14, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2026-12-16 zu, die dieser Leitfaden verwendet. Die neue Version nutzt die Antwortcodes von LOINC 11375-3 „Injury intent“. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-cda-fhir-zuweiser.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-cda-fhir-zuweiser"
      },
      "name" : "ConceptMap Notaufnahme: Zuweiser, CDA-Transitionsversion nach FHIR",
      "description" : "Ordnet die Codes der Werteliste „Zuweiser“ (1.2.276.0.76.11.42) in der Version vom 2015-09-18, an die das CDA-Template der Transitionsversion bindet, den Codes der Version vom 2024-02-14 zu, die dieser Leitfaden verwendet. Die Zuordnung folgt den deutschen Bezeichnungen der neuen Version. Codes, die in beiden Versionen gleich sind, enthält die ConceptMap nicht. Sie gelten unverändert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-neurologische-auffaelligkeiten.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-neurologische-auffaelligkeiten"
      },
      "name" : "ConceptMap Präklinik: Akute neurologische Auffälligkeiten (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Akute neurologische Auffälligkeiten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-bewusstseinslage.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-bewusstseinslage"
      },
      "name" : "ConceptMap Präklinik: Bewusstseinslage (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Bewusstseinslage“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-ekg-befund.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-ekg-befund"
      },
      "name" : "ConceptMap Präklinik: EKG-Befund (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „EKG-Befund“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-extremitaetenbewegung.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-extremitaetenbewegung"
      },
      "name" : "ConceptMap Präklinik: Extremitätenbewegung (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Extremitätenbewegung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-gcs-augen.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-gcs-augen"
      },
      "name" : "ConceptMap Präklinik: GCS Augenöffnen (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
      "description" : "Ordnet die Codes der Werteliste „GCS Augenöffnen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-gcs-motorik.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-gcs-motorik"
      },
      "name" : "ConceptMap Präklinik: GCS beste motorische Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
      "description" : "Ordnet die Codes der Werteliste „GCS beste motorische Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-gcs-verbal.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-gcs-verbal"
      },
      "name" : "ConceptMap Präklinik: GCS beste verbale Reaktion (DIVI/MIND 7.1) nach LOINC-Antwortcodes",
      "description" : "Ordnet die Codes der Werteliste „GCS beste verbale Reaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-geschlecht.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-geschlecht"
      },
      "name" : "ConceptMap Präklinik: Geschlecht des Patienten (DIVI/MIND 7.1) nach administrativem Geschlecht",
      "description" : "Ordnet die Codes der Werteliste „Geschlecht des Patienten“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes für Patient.gender zu. Der Sonderwert „nicht dokumentiert“ wird auf unknown abgebildet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-hautbefund.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-hautbefund"
      },
      "name" : "ConceptMap Präklinik: Hautbefunde (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Hautbefunde“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-herzrhythmus.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-herzrhythmus"
      },
      "name" : "ConceptMap Präklinik: Herzaktion rhythmisch (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Herzaktion rhythmisch“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-atmung.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-atmung"
      },
      "name" : "ConceptMap Präklinik: Klinische Befunde Atmung (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Klinische Befunde Atmung“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-lichtreaktion-seite.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-lichtreaktion-seite"
      },
      "name" : "ConceptMap Präklinik: Lichtreaktion je Seite (DIVI/MIND 7.1) nach LOINC",
      "description" : "Ordnet die Codes der Werteliste „Lichtreaktion je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-lichtreaktion.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-lichtreaktion"
      },
      "name" : "ConceptMap Präklinik: Lichtreaktion ohne Seitenangabe (DIVI/MIND 7.1) nach LOINC",
      "description" : "Ordnet die Codes der Werteliste „Lichtreaktion“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-psychischer-zustand.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-psychischer-zustand"
      },
      "name" : "ConceptMap Präklinik: Psychischer Zustand (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Psychischer Zustand“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-pupillenweite-seite.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-pupillenweite-seite"
      },
      "name" : "ConceptMap Präklinik: Pupillenweite je Seite (DIVI/MIND 7.1) nach SNOMED CT und LOINC",
      "description" : "Ordnet die Codes der Werteliste „Pupillenweite je Seite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet. Die Zuordnungen sind fachlich vorgeprüft und stehen im Kommentierungsverfahren zum Peer-Review.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-pupillenweite"
      },
      "name" : "ConceptMap Präklinik: Pupillenweite ohne Seitenangabe (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Pupillenweite“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), den Codes der Zielprofile zu. Die Werteliste beschreibt beide Augen in einer Angabe. Das Zielprofil führt je Auge eine Observation, das Modul legt deshalb aus einer Angabe zwei Observations mit demselben Wert an. Angaben, die einen Unterschied zwischen den Augen ausdrücken, haben kein Ziel. Sonderwerte wie „nicht untersucht“ und „nicht beurteilbar“ werden auf data-absent-reason abgebildet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-verdachtsdiagnosen-schweregrad.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-verdachtsdiagnosen-schweregrad"
      },
      "name" : "ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity",
      "description" : "Ordnet die 44 Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), die eine Körperregion mit einem Schweregrad verbinden (2001 bis 2914), dem Schweregrad zu: „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity, „lebensbedrohlich oder tödlich“ dem Code 442452003 „Life threatening severity“, für den das Value Set keine Stufe hat. Die Region ordnet die ConceptMap aktin-cm-prae-verdachtsdiagnosen in Condition.code zu. Die übrigen Codes der Werteliste haben keinen Schweregrad und stehen nicht in dieser ConceptMap. Die Transformation wendet sie nur auf die Codes 2001 bis 2914 an.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-prae-verdachtsdiagnosen.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-prae-verdachtsdiagnosen"
      },
      "name" : "ConceptMap Präklinik: Verdachtsdiagnosen (DIVI/MIND 7.1) nach SNOMED CT",
      "description" : "Ordnet die Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), Konzepten aus SNOMED CT zu. Die Zuordnung ist unter fachlichem Review. Die Transformation wendet sie noch nicht an. Von 146 Codes haben 142 mindestens ein Ziel. Sammelcodes sind dem nächsten Oberbegriff zugeordnet (wider). Codes, die mehrere Diagnosen zusammenfassen, tragen je Teil ein Ziel (narrower). Die 44 Codes für die Schwere einer Verletzung je Körperregion sind der Region zugeordnet (wider). Die Region steht in der Beschreibung des Konzepts im ART-DECOR-Datensatz. Den Schweregrad dieser Codes ordnet die eigene ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad dem Element Condition.severity zu.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ct-abdomen-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ct-abdomen-durchgefuhrt"
      },
      "name" : "CT Abdomen durchgeführt (AKTIN)",
      "description" : "Wurde ein selektives CT des Abdomens durchgführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ct-hws-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ct-hws-durchgefuhrt"
      },
      "name" : "CT HWS durchgeführt (AKTIN)",
      "description" : "Wurde ein selektives CT der Halswirbelsäule durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"
      },
      "name" : "CT Kopf durchgeführt (AKTIN)",
      "description" : "Wurde ein selektives Kopf-CT durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ct-thorax-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ct-thorax-durchgefuhrt"
      },
      "name" : "CT Thorax durchgeführt (AKTIN)",
      "description" : "Wurde ein CT des Thorax durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ct-bzw-mr-bzw-dsangiographie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie"
      },
      "name" : "CT- bzw. MR- bzw. DS-Angiographie (AKTIN)",
      "description" : "Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-defi-geraeteart.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-defi-geraeteart"
      },
      "name" : "Defi Geräteart",
      "description" : "Value Set für die Werteliste „Defi Geräteart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-defi-geraeteart.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-defi-geraeteart"
      },
      "name" : "Defi Geräteart (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Defi Geräteart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: DefiArtGeraet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-direkter-arztkontakt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-direkter-arztkontakt"
      },
      "name" : "Direkter Arztkontakt (AKTIN)",
      "description" : "Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-edis.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-edis"
      },
      "name" : "EDIS (AKTIN)",
      "description" : "Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system) sowie Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS; wenn keine ED-Spezialanwendung verwendet wird: KIS.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-blutzucker-einheit.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-blutzucker-einheit"
      },
      "name" : "Einheit Blutzucker (UCUM)",
      "description" : "UCUM-Einheiten für den Blutzuckerwert: mg/dL und mmol/L",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-einsatzart.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-einsatzart"
      },
      "name" : "Einsatzart",
      "description" : "Value Set für die Werteliste „Einsatzart“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-einsatzart.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-einsatzart"
      },
      "name" : "Einsatzart (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Einsatzart“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EinsatzArt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-einsatzbesonderheiten.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-einsatzbesonderheiten"
      },
      "name" : "Einsatzbesonderheiten",
      "description" : "Value Set für die Werteliste „Einsatzbesonderheiten“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-einsatzbesonderheiten.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-einsatzbesonderheiten"
      },
      "name" : "Einsatzbesonderheiten (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Einsatzbesonderheiten“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Einsatzbesonderheiten.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ekg-angefordert.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ekg-angefordert"
      },
      "name" : "EKG angefordert (AKTIN)",
      "description" : "Wurde ein 12-Kanal-EKG angefordert?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ekg-befund.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ekg-befund"
      },
      "name" : "EKG-Befund",
      "description" : "Value Set für die Werteliste „EKG-Befund“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ekg-befund.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ekg-befund"
      },
      "name" : "EKG-Befund (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „EKG-Befund“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: EKGBefund1, EKGBefund2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-ekg-befund.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-ekg-befund"
      },
      "name" : "EKG-Befund (Präklinik)",
      "description" : "EKG-Befund im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-ekg-befund-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-ekg-befund-sct"
      },
      "name" : "EKG-Befund (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für EKG-Befund in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-ekg-befund.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-emergencyseverityindex.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-emergencyseverityindex"
      },
      "name" : "Emergency Severity Index",
      "description" : "Emergency Severity Index",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-emergencyseverityindex.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-emergencyseverityindex"
      },
      "name" : "Emergency Severity Index (Code System)",
      "description" : "Emergency Severity Index",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.html"
      }],
      "reference" : {
        "reference" : "Questionnaire/aktin-qq-erfassung-notfalleinsatzprotokoll"
      },
      "name" : "Erfassung Notfalleinsatzprotokoll 7.1",
      "description" : "Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll"
      },
      "name" : "Erfassung Notfalleinsatzprotokoll 7.1 (Logisches Modell)",
      "description" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) und allen 262 Datenelementen in 18 Gruppen und 3 Untergruppen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Felder mit Sonderwerten im Wertebereich behalten den Datentyp des Messwerts. Die Untergruppen Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang sind eine Ergänzung der Modellierung: Sie halten zusammengehörige Angaben zusammen, die in der Spezifikation getrennte Mehrfachfelder sind.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"
      },
      "name" : "Ergebnis der Ersteinschätzung (AKTIN)",
      "description" : "Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-erste-defibrillation-durch.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-erste-defibrillation-durch"
      },
      "name" : "Erste Defibrillation durch",
      "description" : "Value Set für die Werteliste „Erste Defibrillation durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-erste-defibrillation-durch.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-erste-defibrillation-durch"
      },
      "name" : "Erste Defibrillation durch (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Erste Defibrillation durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZCDEFI.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ersthelfermassnahmen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ersthelfermassnahmen"
      },
      "name" : "Ersthelfermaßnahmen",
      "description" : "Value Set für die Werteliste „Ersthelfermaßnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ersthelfermassnahmen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ersthelfermassnahmen"
      },
      "name" : "Ersthelfermaßnahmen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ersthelfermaßnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Ersthelfermassnahmen.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ersthelfermassnahmen-2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ersthelfermassnahmen-2"
      },
      "name" : "Ersthelfermaßnahmen (Variante 2)",
      "description" : "Value Set für die Werteliste „Ersthelfermaßnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ersthelfermassnahmen-2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ersthelfermassnahmen-2"
      },
      "name" : "Ersthelfermaßnahmen (Variante 2) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ersthelfermaßnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Lysetherapie.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-erythrozytenkonzentrat.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-erythrozytenkonzentrat"
      },
      "name" : "Erythrozyten-Konzentrat (AKTIN)",
      "description" : "Profile for documenting a medication administration: Erythrozyten-Konzentrat",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-esi-triagefactors.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-esi-triagefactors"
      },
      "name" : "ESI Triage-Faktoren",
      "description" : "ESI Triage-Faktoren",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-esitriage.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-esitriage"
      },
      "name" : "ESI-Triage (AKTIN)",
      "description" : "Triage nach Emergency severity index [ESI]",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-esi-triage-factors.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-esi-triage-factors"
      },
      "name" : "ESI-Triagefaktoren (Code System)",
      "description" : "ESI-Triage",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-etco2.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-etco2"
      },
      "name" : "etCO₂ unter Beatmung (Präklinik)",
      "description" : "Endtidaler CO₂-Partialdruck unter Beatmung im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-extremitaet.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-extremitaet"
      },
      "name" : "Extremität mit Seitenangabe",
      "description" : "Die vier Extremitäten mit Seitenangabe für die Kraft der Extremitätenbewegung",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-extremitaetenbewegung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-extremitaetenbewegung"
      },
      "name" : "Extremitätenbewegung",
      "description" : "Value Set für die Werteliste „Extremitätenbewegung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-extremitaetenbewegung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-extremitaetenbewegung"
      },
      "name" : "Extremitätenbewegung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Extremitätenbewegung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ExtremitaetenbewegungArmRechts1, ExtremitaetenbewegungArmLinks1, ExtremitaetenbewegungBeinRechts1, ExtremitaetenbewegungBeinLinks1, ExtremitaetenbewegungArmRechts2, ExtremitaetenbewegungArmLinks2, ExtremitaetenbewegungBeinRechts2, ExtremitaetenbewegungBeinLinks2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-extremitaetenbewegung-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-extremitaetenbewegung-sct"
      },
      "name" : "Extremitätenbewegung (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Extremitätenbewegung in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-extremitaetenbewegung.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-fahrzeug-des-verunfallten.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-fahrzeug-des-verunfallten"
      },
      "name" : "Fahrzeug des Verunfallten",
      "description" : "Fahrzeug des Verunfallten",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-fahrzeug-des-verunfallten.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-fahrzeug-des-verunfallten"
      },
      "name" : "Fahrzeug des Verunfallten (AKTIN)",
      "description" : "Welches Fahrzeug hat die verunfallte Person gefahren",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-faktor-xiii.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-faktor-xiii"
      },
      "name" : "Faktor XIII (AKTIN)",
      "description" : "Profile for documenting a medication administration: Faktor XIII",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-fehleinsatz.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-fehleinsatz"
      },
      "name" : "Fehleinsatz",
      "description" : "Value Set für die Werteliste „Fehleinsatz“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-fehleinsatz.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-fehleinsatz"
      },
      "name" : "Fehleinsatz (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Fehleinsatz“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: FehleinsatzGrund.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-feldnamen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-feldnamen"
      },
      "name" : "Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (Code System)",
      "description" : "Kodesystem mit den Kapitel- und Feldnamen (Spalte „Kapitel-/Feldname“) des Datensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 als Kodes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-generic-5level-triage-system.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-generic-5level-triage-system"
      },
      "name" : "Generic five level triage system",
      "description" : "Generic five level triage system",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-geschlecht-des-patienten.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-geschlecht-des-patienten"
      },
      "name" : "Geschlecht des Patienten",
      "description" : "Value Set für die Werteliste „Geschlecht des Patienten“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-geschlecht-des-patienten.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-geschlecht-des-patienten"
      },
      "name" : "Geschlecht des Patienten (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Geschlecht des Patienten“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Geschlecht.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-gesichert-geschaetzt.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-gesichert-geschaetzt"
      },
      "name" : "gesichert / geschätzt",
      "description" : "Value Set für die Werteliste „gesichert / geschätzt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-gesichert-geschaetzt.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-gesichert-geschaetzt"
      },
      "name" : "gesichert / geschätzt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „gesichert / geschätzt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ValiditaetAlter.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"
      },
      "name" : "Glasgow Coma Scale (GCS)",
      "description" : "Glasgow Coma Scale (GCS) mit Summe und Einzelwerten, für Notaufnahme und Präklinik",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente"
      },
      "name" : "Grund für Einsatz ohne Transport trotz Patientenkontakt",
      "description" : "Value Set für die Werteliste „Grund für Einsatz ohne Transport trotz Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente"
      },
      "name" : "Grund für Einsatz ohne Transport trotz Patientenkontakt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Grund für Einsatz ohne Transport trotz Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KeinTranspMitPat.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien"
      },
      "name" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt",
      "description" : "Value Set für die Werteliste „Grund für Einsatz ohne Transport, da kein Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien"
      },
      "name" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Grund für Einsatz ohne Transport, da kein Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KeinTranspOhnePat.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-hautbefund.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-hautbefund"
      },
      "name" : "Hautbefund (Präklinik)",
      "description" : "Hautbefund im Erstbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-hautbefunde.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-hautbefunde"
      },
      "name" : "Hautbefunde",
      "description" : "Value Set für die Werteliste „Hautbefunde“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-hautbefunde.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-hautbefunde"
      },
      "name" : "Hautbefunde (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Hautbefunde“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Hautbefunde.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-hautbefund-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-hautbefund-sct"
      },
      "name" : "Hautbefunde (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Hautbefunde in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-hautbefund.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-herkunft-praeklinik.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-herkunft-praeklinik"
      },
      "name" : "Herkunft aus der Präklinik (AKTIN)",
      "description" : "Herkunftsangabe für Ressourcen der Notaufnahme, die aus der präklinischen Dokumentation übernommen wurden. Übernimmt die Notaufnahme eine präklinische Angabe in ihre eigene Dokumentation, zum Beispiel eine Vormedikation, dann entsteht eine eigene Ressource. Die Provenance nennt deren Quelle.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-herzrhythmus.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-herzrhythmus"
      },
      "name" : "Herzaktion rhythmisch (Präklinik)",
      "description" : "Regelmäßigkeit der Herzaktion im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"
      },
      "name" : "Herzfrequenz",
      "description" : "Herzfrequenz des Patienten [Schläge/min] per EKG abgeleitet",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-identifier-type.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-identifier-type"
      },
      "name" : "Identifier-Typen (AKTIN, Entwurf) (Code System)",
      "description" : "Identifier-Typen der AKTIN Notfalldokumentation, die nicht in v2-0203 oder identifier-type-de-basis enthalten sind",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-indikation-intensivtransport.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-indikation-intensivtransport"
      },
      "name" : "Indikation Intensivtransport",
      "description" : "Value Set für die Werteliste „Indikation Intensivtransport“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-indikation-intensivtransport.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-indikation-intensivtransport"
      },
      "name" : "Indikation Intensivtransport (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Indikation Intensivtransport“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: IndikationIT.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-infusionen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-infusionen"
      },
      "name" : "Infusionen",
      "description" : "Value Set für die Werteliste „Infusionen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-infusionen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-infusionen"
      },
      "name" : "Infusionen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Infusionen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Infusionsgabe.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-instabile-verletzung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-instabile-verletzung"
      },
      "name" : "Instabile Verletzung",
      "description" : "Value Set für die Werteliste „Instabile Verletzung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-instabile-verletzung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-instabile-verletzung"
      },
      "name" : "Instabile Verletzung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Instabile Verletzung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Instabil.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-isolation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-isolation"
      },
      "name" : "Isolation (AKTIN)",
      "description" : "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-isolation-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-isolation-reason"
      },
      "name" : "Isolationsgrund",
      "description" : "Isolationsgrund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-isolation-procedure-types.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-isolation-procedure-types"
      },
      "name" : "Isolationstypen",
      "description" : "Isolationstypen",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ja-nein.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ja-nein"
      },
      "name" : "Ja / Nein",
      "description" : "Value Set für die Werteliste „Ja / Nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ja-nein.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ja-nein"
      },
      "name" : "Ja / Nein (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ja / Nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NotarztNachgefordert, TNANachgefordert, KollapsBeobachtet, AnkunftVorRettungsdienst, PatPseudonym, GebDatGeschaetzt, BMIunter40, Dialysepflichtigkeit, Infektiositaet, SauerstoffsaettigungRaumluft1, HerzfrequenzRhythmisch1, VBeatmung, VBeatmungDetail, KatecholaminPflicht, KatecholaminTherapie, FortlaufendSedierung, VigilanzMinderung, InvasivBlutdruck, IndikationArztbegleitung, Heimbeatmung, Heimsauerstoff, SoSiTransport, SauerstoffsaettigungRaumluft2, HerzfrequenzRhythmisch2, UebergVerzoegert, AnmeldungPatient, SPORT, ReanimationFeedback, ReanimationTelefon.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu"
      },
      "name" : "ja, Medikamentengabe / ja, Maßnahmen / nein",
      "description" : "Value Set für die Werteliste „ja, Medikamentengabe / ja, Maßnahmen / nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu"
      },
      "name" : "ja, Medikamentengabe / ja, Maßnahmen / nein (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „ja, Medikamentengabe / ja, Maßnahmen / nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: DurchfHeilkundlMassn.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-katecholamine.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-katecholamine"
      },
      "name" : "Katecholamine (AKTIN)",
      "description" : "Profile for documenting a medication administration: Katecholamine",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-kennung-der-zielklinik.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-kennung-der-zielklinik"
      },
      "name" : "Kennung der Zielklinik",
      "description" : "Value Set für die Werteliste „Kennung der Zielklinik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-kennung-der-zielklinik.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-kennung-der-zielklinik"
      },
      "name" : "Kennung der Zielklinik (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Kennung der Zielklinik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NummerZK.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-klinische-befunde-atmung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-klinische-befunde-atmung"
      },
      "name" : "Klinische Befunde Atmung",
      "description" : "Value Set für die Werteliste „Klinische Befunde Atmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-klinische-befunde-atmung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-klinische-befunde-atmung"
      },
      "name" : "Klinische Befunde Atmung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Klinische Befunde Atmung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atmung1, Atmung2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-atmung-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-atmung-sct"
      },
      "name" : "Klinische Befunde Atmung (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Klinische Befunde Atmung in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-atmung.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-kollaps-beobachtet-durch.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-kollaps-beobachtet-durch"
      },
      "name" : "Kollaps beobachtet durch",
      "description" : "Value Set für die Werteliste „Kollaps beobachtet durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-kollaps-beobachtet-durch.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-kollaps-beobachtet-durch"
      },
      "name" : "Kollaps beobachtet durch (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Kollaps beobachtet durch“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZCKB.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-kolloidale-infusionslosungen.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-kolloidale-infusionslosungen"
      },
      "name" : "Kolloidale Infusionslösungen (AKTIN)",
      "description" : "Profile for documenting a medication administration: Kolloidale Infusionslösungen",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-kontrastmittelallergie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-kontrastmittelallergie"
      },
      "name" : "Kontrastmittelallergie (AKTIN)",
      "description" : "Abgeleitete Angabe, ob eine Allergie gegen Kontrastmittel besteht (Datenelement 21599)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-kostentrager.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-kostentrager"
      },
      "name" : "Kostenträger (AKTIN)",
      "description" : "Hauptkostenträger des Falles bei gesetzlicher Krankenversicherung, auf Basis von ISiKVersicherungsverhaeltnisGesetzlich",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-extremitaetenbewegung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-extremitaetenbewegung"
      },
      "name" : "Kraft der Extremität (Präklinik)",
      "description" : "Kraft der Extremitätenbewegung je Extremität im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-kristalloide-infusionslosungen.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-kristalloide-infusionslosungen"
      },
      "name" : "Kristalloide Infusionslösungen (AKTIN)",
      "description" : "Profile for documenting a medication administration: Kristalloide Infusionslösungen",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-korperkerntemperatur.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"
      },
      "name" : "Körperkerntemperatur",
      "description" : "Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-injury-body-regions.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-injury-body-regions"
      },
      "name" : "Körperregionen der Verletzung",
      "description" : "Körperregionen der Verletzung",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der"
      },
      "name" : "Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?",
      "description" : "Value Set für die Werteliste „Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der"
      },
      "name" : "Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen? (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Reanimationssituation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-lagerungs-und-rettungstechnik.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-lagerungs-und-rettungstechnik"
      },
      "name" : "Lagerungs- und Rettungstechnik",
      "description" : "Value Set für die Werteliste „Lagerungs- und Rettungstechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-lagerungs-und-rettungstechnik"
      },
      "name" : "Lagerungs- und Rettungstechnik (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lagerungs- und Rettungstechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: LagTrans.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-lichtreaktion.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-lichtreaktion"
      },
      "name" : "Lichtreaktion",
      "description" : "Value Set für die Werteliste „Lichtreaktion“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-lichtreaktion.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-lichtreaktion"
      },
      "name" : "Lichtreaktion (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lichtreaktion“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Lichtreaktion1, Lichtreaktion2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-lichtreaktion-rechts.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-lichtreaktion-rechts"
      },
      "name" : "Lichtreaktion rechts",
      "description" : "Value Set für die Werteliste „Lichtreaktion rechts“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-lichtreaktion-rechts.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-lichtreaktion-rechts"
      },
      "name" : "Lichtreaktion rechts (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Lichtreaktion rechts“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: LichtreaktionRechts1, LichtreaktionLinks1, LichtreaktionRechts2, LichtreaktionLinks2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-m-naca-score.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-m-naca-score"
      },
      "name" : "M-NACA Score",
      "description" : "Value Set für die Werteliste „M-NACA Score“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-m-naca-score.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-m-naca-score"
      },
      "name" : "M-NACA Score (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „M-NACA Score“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: MNACAScore.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-mrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-mrt"
      },
      "name" : "Magnetresonanztomographie (AKTIN)",
      "description" : "Durchgeführte Magnetresonanztomographie mit Untersuchungsregion (Datenelemente 20727 und 20726)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-manchester-triage-system.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-manchester-triage-system"
      },
      "name" : "Manchester Triage System (AKTIN)",
      "description" : "Triage nach Manchester Triage System",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-manchestertriagesystem.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-manchestertriagesystem"
      },
      "name" : "Manchester-Triage-System (Code System)",
      "description" : "Manchester-Triage-System",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-manchestertriagesystem.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-manchestertriagesystem"
      },
      "name" : "Manchestertriagesystem",
      "description" : "manchestertriagesystem",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-medikamente.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-medikamente"
      },
      "name" : "Medikamente",
      "description" : "Value Set für die Werteliste „Medikamente“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-medikamente.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-medikamente"
      },
      "name" : "Medikamente (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Medikamente“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Medikamentengabe.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-medikamente-infusionen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-medikamente-infusionen"
      },
      "name" : "Medikamente und Infusionen (DIVI/MIND 7.1)",
      "description" : "Alle Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation 7.1.2 (7.1 R2). Die Codes verbinden Wirkstoff und Applikationsweg.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-medikamente-applikationsweg.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-medikamente-applikationsweg"
      },
      "name" : "Medikamente und Infusionen (DIVI/MIND 7.1) nach Applikationsweg (SNOMED CT)",
      "description" : "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Applikationsweg in SNOMED CT zu, zum Beispiel 1001iv nach 47625008 Intravenous route. Ziel ist dosage.route. Der Wirkstoff steht in der ConceptMap aktin-cm-medikamente-wirkstoff. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-medikamente-atc.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-medikamente-atc"
      },
      "name" : "Medikamente und Infusionen (DIVI/MIND 7.1) nach ATC",
      "description" : "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Wirkstoff oder der Stoffklasse in der ATC-Klassifikation zu. Ziel ist Medication.code beziehungsweise medicationCodeableConcept. Die Codes der Spezifikation verbinden Wirkstoff und Applikationsweg, der Applikationsweg steht in der ConceptMap aktin-cm-medikamente-applikationsweg. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-aktin-cm-medikamente-wirkstoff.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/aktin-cm-medikamente-wirkstoff"
      },
      "name" : "Medikamente und Infusionen (DIVI/MIND 7.1) nach Wirkstoff (SNOMED CT)",
      "description" : "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Wirkstoff oder der Stoffklasse in SNOMED CT zu. Ziel ist Medication.code beziehungsweise medicationCodeableConcept. Die Codes der Spezifikation verbinden Wirkstoff und Applikationsweg, der Applikationsweg steht in der ConceptMap aktin-cm-medikamente-applikationsweg. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-medikationsgabe.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-medikationsgabe"
      },
      "name" : "Medikamenten- und Infusionsgabe (Präklinik)",
      "description" : "Im Notfalleinsatz verabreichtes Medikament oder verabreichte Infusion nach dem Vorbild von ISiKMedikationsVerabreichung (ISiK 6.0.0)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-medikamentenzugang.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-medikamentenzugang"
      },
      "name" : "Medikamentenzugang",
      "description" : "Value Set für die Werteliste „Medikamentenzugang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-medikamentenzugang.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-medikamentenzugang"
      },
      "name" : "Medikamentenzugang (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Medikamentenzugang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: CirculationZugang.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-medizinische-begleitung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-medizinische-begleitung"
      },
      "name" : "Medizinische Begleitung (AKTIN)",
      "description" : "Mit welcher medizinischen Begleitung war das Transportmittel des Gesundheitswesen besetzt",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-medizintechnik.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-medizintechnik"
      },
      "name" : "Medizintechnik",
      "description" : "Value Set für die Werteliste „Medizintechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-medizintechnik.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-medizintechnik"
      },
      "name" : "Medizintechnik (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Medizintechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Medizintechnik.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mg-dl-mmol-l.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mg-dl-mmol-l"
      },
      "name" : "mg/dl / mmol/l",
      "description" : "Value Set für die Werteliste „mg/dl / mmol/l“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-mg-dl-mmol-l.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-mg-dl-mmol-l"
      },
      "name" : "mg/dl / mmol/l (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „mg/dl / mmol/l“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: BlutzuckerEinheit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-mikrobiologie-angefordert.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-mikrobiologie-angefordert"
      },
      "name" : "Mikrobiologie angefordert (AKTIN)",
      "description" : "Wurde ein Mikrobiologische Untersuchung angefordert?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-lm-mind-export.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-lm-mind-export"
      },
      "name" : "MIND-Export 7.1 (Logisches Modell)",
      "description" : "Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) und den 123 Datenelementen der MIND-Sicht aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Im Export ist jedes Feld befüllt, deshalb haben alle Elemente die Mindestkardinalität 1. Medikamente und Infusionen stehen in den Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-modified-rankin-scale.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-modified-rankin-scale"
      },
      "name" : "Modified Rankin Scale (AKTIN, Entwurf) (Code System)",
      "description" : "Vorläufige Codes für die Stufen 0 bis 6 der modifizierten Rankin-Skala. Die Konzeptliste des Datenelements 114 hat in ART-DECOR noch keine Codes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-modified-rankin-scale.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-modified-rankin-scale"
      },
      "name" : "Modified Rankin Scale (Entwurf)",
      "description" : "Stufen der modifizierten Rankin-Skala nach der Konzeptliste des Datenelements 114",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-modified-rankin-scale.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-modified-rankin-scale"
      },
      "name" : "Modified Rankin Skala (AKTIN)",
      "description" : "Score der modifizierten Rankin-Skala (Datenelement 114)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-mts-indicators.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-mts-indicators"
      },
      "name" : "MTS-Indikatoren (Code System)",
      "description" : "MTS-Indikatoren",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mts-indicators-yellow.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mts-indicators-yellow"
      },
      "name" : "MTS-Indikatoren GELB",
      "description" : "MTS-Indikatoren GELB",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mts-indicators-green.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mts-indicators-green"
      },
      "name" : "MTS-Indikatoren GRÜN",
      "description" : "MTS-Indikatoren GRÜN",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mts-indicators-orange.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mts-indicators-orange"
      },
      "name" : "MTS-Indikatoren ORANGE",
      "description" : "MTS-Indikatoren ORANGE",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mts-indicators-red.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mts-indicators-red"
      },
      "name" : "MTS-Indikatoren ROT",
      "description" : "MTS-Indikatoren ROT",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-mts-presenting-diagram.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-mts-presenting-diagram"
      },
      "name" : "MTS-Präsentationsdiagramm",
      "description" : "MTS-Präsentationsdiagramm",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-mts-presentationdiagram.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-mts-presentationdiagram"
      },
      "name" : "MTS-Präsentationsdiagramm (Code System)",
      "description" : "MTS-Präsentationsdiagramm",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-naca-score.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-naca-score"
      },
      "name" : "NACA-Score",
      "description" : "Value Set für die Werteliste „NACA-Score“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-naca-score.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-naca-score"
      },
      "name" : "NACA-Score (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „NACA-Score“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NACAScore.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-natuerlich-unklar-nicht-natuerlich.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-natuerlich-unklar-nicht-natuerlich"
      },
      "name" : "natürlich / unklar / nicht natürlich",
      "description" : "Value Set für die Werteliste „natürlich / unklar / nicht natürlich“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-natuerlich-unklar-nicht-natuerlich.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-natuerlich-unklar-nicht-natuerlich"
      },
      "name" : "natürlich / unklar / nicht natürlich (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „natürlich / unklar / nicht natürlich“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: TodArt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-neurologische-auffaelligkeit"
      },
      "name" : "Neurologische Auffälligkeit (Präklinik)",
      "description" : "Akute neurologische Auffälligkeit (sNIHSS-EMS, BEFAST) im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-news2.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-news2"
      },
      "name" : "NEWS2-Score (Präklinik)",
      "description" : "NEWS2-Score zu Beginn des Einsatzes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-amtlicher-gemeindeschluessel-des-einsatzortes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-amtlicher-gemeindeschluessel-des-einsatzortes"
      },
      "name" : "nicht dokumentiert / Einsatzort im Ausland / nicht bekannt",
      "description" : "Value Set für die Werteliste „nicht dokumentiert / Einsatzort im Ausland / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes"
      },
      "name" : "nicht dokumentiert / Einsatzort im Ausland / nicht bekannt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht dokumentiert / Einsatzort im Ausland / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Gemeindeschluessel.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-dokumentiert-nicht-bekannt"
      },
      "name" : "nicht dokumentiert / nicht bekannt",
      "description" : "Value Set für die Werteliste „nicht dokumentiert / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-dokumentiert-nicht-bekannt"
      },
      "name" : "nicht dokumentiert / nicht bekannt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht dokumentiert / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Standortkennung.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt-2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-dokumentiert-nicht-bekannt-2"
      },
      "name" : "nicht dokumentiert / nicht bekannt (Variante 2)",
      "description" : "Value Set für die Werteliste „nicht dokumentiert / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt-2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-dokumentiert-nicht-bekannt-2"
      },
      "name" : "nicht dokumentiert / nicht bekannt (Variante 2) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht dokumentiert / nicht bekannt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Postleitzahl.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-errechenbar.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-errechenbar"
      },
      "name" : "nicht errechenbar",
      "description" : "Value Set für die Werteliste „nicht errechenbar“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-errechenbar.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-errechenbar"
      },
      "name" : "nicht errechenbar (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht errechenbar“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: qSOFA, NEWS2Score.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-gemessen-groesser-10-sekunden.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-gemessen-groesser-10-sekunden"
      },
      "name" : "nicht gemessen / größer 10 Sekunden",
      "description" : "Value Set für die Werteliste „nicht gemessen / größer 10 Sekunden“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-gemessen-groesser-10-sekunden.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-gemessen-groesser-10-sekunden"
      },
      "name" : "nicht gemessen / größer 10 Sekunden (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / größer 10 Sekunden“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Rekapillarisierungszeit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar"
      },
      "name" : "nicht gemessen / nicht beurteilbar",
      "description" : "Value Set für die Werteliste „nicht gemessen / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-gemessen-nicht-beurteilbar"
      },
      "name" : "nicht gemessen / nicht beurteilbar (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Herzfrequenz1, Herzfrequenz2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-gemessen-nicht-beurteilbar-2"
      },
      "name" : "nicht gemessen / nicht beurteilbar (Variante 2)",
      "description" : "Value Set für die Werteliste „nicht gemessen / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-gemessen-nicht-beurteilbar-2"
      },
      "name" : "nicht gemessen / nicht beurteilbar (Variante 2) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Atemfrequenz1, Schmerzempfinden1, Atemfrequenz2, Schmerzempfinden2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-gemessen-nicht-messbar"
      },
      "name" : "nicht gemessen / nicht messbar",
      "description" : "Value Set für die Werteliste „nicht gemessen / nicht messbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-gemessen-nicht-messbar"
      },
      "name" : "nicht gemessen / nicht messbar (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / nicht messbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SystolischerBlutdruck1, Sauerstoffsaettigung1, EtCO2Wert1, DiastolischerBlutdruck1, SystolischerBlutdruck2, Sauerstoffsaettigung2, DiastolischerBlutdruck2, EtCO2Wert2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-gemessen-nicht-messbar-2.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-gemessen-nicht-messbar-2"
      },
      "name" : "nicht gemessen / nicht messbar (Variante 2)",
      "description" : "Value Set für die Werteliste „nicht gemessen / nicht messbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar-2.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-gemessen-nicht-messbar-2"
      },
      "name" : "nicht gemessen / nicht messbar (Variante 2) (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht gemessen / nicht messbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Temperatur.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-nicht-untersucht-nicht-beurteilbar.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-nicht-untersucht-nicht-beurteilbar"
      },
      "name" : "nicht untersucht / nicht beurteilbar",
      "description" : "Value Set für die Werteliste „nicht untersucht / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-nicht-untersucht-nicht-beurteilbar"
      },
      "name" : "nicht untersucht / nicht beurteilbar (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht untersucht / nicht beurteilbar“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: GlasgowComaScale1, GlasgowComaScale2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-neurologie-verlauf.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-neurologie-verlauf"
      },
      "name" : "nicht untersucht / unverändert / neu erhoben",
      "description" : "Value Set für die Werteliste „nicht untersucht / unverändert / neu erhoben“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-neurologie-verlauf.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-neurologie-verlauf"
      },
      "name" : "nicht untersucht / unverändert / neu erhoben (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „nicht untersucht / unverändert / neu erhoben“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: NeurologieVerlauf.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-niemals-rosc-jemals-rosc.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-niemals-rosc-jemals-rosc"
      },
      "name" : "niemals ROSC / jemals ROSC",
      "description" : "Value Set für die Werteliste „niemals ROSC / jemals ROSC“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-niemals-rosc-jemals-rosc.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-niemals-rosc-jemals-rosc"
      },
      "name" : "niemals ROSC / jemals ROSC (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „niemals ROSC / jemals ROSC“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ROSC.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-protokolltyp.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-protokolltyp"
      },
      "name" : "Notarztprotokoll / Rettungsdienstprotokoll",
      "description" : "Value Set für die Werteliste „Notarztprotokoll / Rettungsdienstprotokoll“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-protokolltyp.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-protokolltyp"
      },
      "name" : "Notarztprotokoll / Rettungsdienstprotokoll (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Notarztprotokoll / Rettungsdienstprotokoll“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Protokolltyp.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
      },
      "name" : "Notaufnahmeregister Transitionsversion 2026 (Logisches Modell)",
      "description" : "Szenario Registermeldung Transitionsversion (Transaktionsgruppe 2.16.840.1.113883.2.6.60.3.4.61) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60) und Datenelementen aus dem Datensatz **Notfalldokumentation**. Die Meldung an das Notaufnahmeregister entsteht zunächst als Dokument (CDA-Template 1.2.276.0.76.3.1.195.10.93, als FHIR-Dokument die Episodenzusammenfassung Notaufnahmeregister).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-einsatz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-einsatz"
      },
      "name" : "Notfalleinsatz (Präklinik)",
      "description" : "Notfalleinsatz des Rettungsdienstes als Bezugspunkt der präklinischen Befunde, Diagnosen und Medikationsgaben",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-notfallepisode.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-notfallepisode"
      },
      "name" : "Notfallepisode (AKTIN)",
      "description" : "Notfallepisode von der präklinischen Versorgung bis zur Notaufnahme. Der Einsatz des Rettungsdienstes und der Aufenthalt in der Notaufnahme verweisen auf dieselbe Episode. Gemeinsamer Schlüssel ist die Einsatznummer.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati"
      },
      "name" : "Notärztl./Transportärztl.Fachgebiet/Qualifikation",
      "description" : "Value Set für die Werteliste „Notärztl./Transportärztl.Fachgebiet/Qualifikation“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati"
      },
      "name" : "Notärztl./Transportärztl.Fachgebiet/Qualifikation (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Notärztl./Transportärztl.Fachgebiet/Qualifikation“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AerztlQualifikation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ort-patienten-uebergabe.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ort-patienten-uebergabe"
      },
      "name" : "Ort Patienten-Übergabe",
      "description" : "Value Set für die Werteliste „Ort Patienten-Übergabe“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ort-patienten-uebergabe.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ort-patienten-uebergabe"
      },
      "name" : "Ort Patienten-Übergabe (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ort Patienten-Übergabe“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: OrtPatUeberg.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-patient"
      },
      "name" : "Patient (AKTIN)",
      "description" : "Demografische Informationen zum Patienten in der Notaufnahme sowie im Notarzt- und Rettungsdiensteinsatz",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-patient-escort.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-patient-escort"
      },
      "name" : "Patientenbegleitung",
      "description" : "Patientenbegleitung",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-patientenzustand-bei-krankenhausaufnahme.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-patientenzustand-bei-krankenhausaufnahme"
      },
      "name" : "Patientenzustand bei Krankenhausaufnahme",
      "description" : "Value Set für die Werteliste „Patientenzustand bei Krankenhausaufnahme“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-patientenzustand-bei-krankenhausaufnahme"
      },
      "name" : "Patientenzustand bei Krankenhausaufnahme (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Patientenzustand bei Krankenhausaufnahme“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: KHAUF.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-penetrierende-verletzung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-penetrierende-verletzung"
      },
      "name" : "Penetrierende Verletzung",
      "description" : "Value Set für die Werteliste „Penetrierende Verletzung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-penetrierende-verletzung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-penetrierende-verletzung"
      },
      "name" : "Penetrierende Verletzung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Penetrierende Verletzung“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Penetrierend.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-problems-snomed.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-problems-snomed"
      },
      "name" : "Problems (SNOMED)",
      "description" : "Liste der entsprechenden Zweige in SNOMED-CT zur Angabe von Gesundheitsproblemen (Conditions). Diese Zusammenstellung ist identisch mit dem Value Set *IPS Problems* (2.16.840.1.113883.11.22.73) der International Patient Summary (IPS)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-psychischer-zustand.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-psychischer-zustand"
      },
      "name" : "Psychischer Zustand",
      "description" : "Value Set für die Werteliste „Psychischer Zustand“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-psychischer-zustand.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-psychischer-zustand"
      },
      "name" : "Psychischer Zustand (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Psychischer Zustand“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Psyche1, Psyche2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-psychischer-zustand.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-psychischer-zustand"
      },
      "name" : "Psychischer Zustand (Präklinik)",
      "description" : "Psychischer Zustand im Erstbefund oder Abschlussbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-psychischer-zustand-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-psychischer-zustand-sct"
      },
      "name" : "Psychischer Zustand (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Psychischer Zustand in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-psychischer-zustand.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-pulsfrequenz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-pulsfrequenz"
      },
      "name" : "Pulsfrequenz",
      "description" : "Pulsfrequenz des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"
      },
      "name" : "Pulsoximetrische Sauerstoffsättigung",
      "description" : "Pulsoximetrisch bestimmte periphere Sauerstoffsättigung des Patienten in Prozent [%]",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-pupillenform.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-pupillenform"
      },
      "name" : "Pupillenform (Präklinik)",
      "description" : "Form der Pupille rechts oder links im Erstbefund des Notfalleinsatzes: entrundet",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-pupillenreaktion.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-pupillenreaktion"
      },
      "name" : "Pupillenreaktion",
      "description" : "Direkte Lichtreaktion der Pupille nach der Konzeptliste der Datenelemente 19 und 20019, mit den LOINC-Antwortcodes der MII",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-pupillenreaktion.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-pupillenreaktion"
      },
      "name" : "Pupillenreaktion (AKTIN)",
      "description" : "Direkte Lichtreaktion der Pupille rechts oder links (Datenelemente 19 und 20019)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-pupillenreaktion.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-pupillenreaktion"
      },
      "name" : "Pupillenreaktion (AKTIN) (Code System)",
      "description" : "Lokale Codes für die Pupillenreaktion im Datensatz Notfalldokumentation",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-pupillensymmetrie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-pupillensymmetrie"
      },
      "name" : "Pupillensymmetrie (Präklinik)",
      "description" : "Seitenvergleich der Pupillen im Erstbefund des Notfalleinsatzes: Anisokorie",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-pupillenweite"
      },
      "name" : "Pupillenweite",
      "description" : "Pupillenweite nach der Konzeptliste der Datenelemente 18 und 20018",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-pupillenweite"
      },
      "name" : "Pupillenweite (AKTIN)",
      "description" : "Pupillenweite rechts oder links (Datenelemente 18 und 20018)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-pupillenweite"
      },
      "name" : "Pupillenweite (AKTIN) (Code System)",
      "description" : "Lokale Codes für die Pupillenweite im Datensatz Notfalldokumentation",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-pupillenweite"
      },
      "name" : "Pupillenweite ohne Seitenangabe",
      "description" : "Value Set für die Werteliste „Pupillenweite“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-prae-pupillenweite.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-prae-pupillenweite"
      },
      "name" : "Pupillenweite ohne Seitenangabe (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Pupillenweite“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Pupillenweite1, Pupillenweite2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-pupillenweite-rechts.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-pupillenweite-rechts"
      },
      "name" : "Pupillenweite rechts",
      "description" : "Value Set für die Werteliste „Pupillenweite rechts“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-pupillenweite-rechts.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-pupillenweite-rechts"
      },
      "name" : "Pupillenweite rechts (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Pupillenweite rechts“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: PupillenweiteRechts1, PupillenweiteLinks1, PupillenweiteRechts2, PupillenweiteLinks2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-qsofa.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-qsofa"
      },
      "name" : "qSOFA-Score (Präklinik)",
      "description" : "qSOFA-Score zu Beginn des Einsatzes",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-reanimation-ja.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-reanimation-ja"
      },
      "name" : "Reanimation Ja",
      "description" : "Value Set für die Werteliste „Reanimation Ja“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-reanimation-ja.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-reanimation-ja"
      },
      "name" : "Reanimation Ja (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Reanimation Ja“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ReanimationJa.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-reanimation-nein.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-reanimation-nein"
      },
      "name" : "Reanimation Nein",
      "description" : "Value Set für die Werteliste „Reanimation Nein“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-reanimation-nein.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-reanimation-nein"
      },
      "name" : "Reanimation Nein (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Reanimation Nein“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ReanimationNein.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-reanimationstechnik.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-reanimationstechnik"
      },
      "name" : "Reanimationstechnik",
      "description" : "Value Set für die Werteliste „Reanimationstechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-reanimationstechnik.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-reanimationstechnik"
      },
      "name" : "Reanimationstechnik (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Reanimationstechnik“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Reanimationstechnik.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-referral-actions.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-referral-actions"
      },
      "name" : "Referral actions (Code System)",
      "description" : "Referral actions",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prae-herzrhythmus-sct.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prae-herzrhythmus-sct"
      },
      "name" : "Regelmäßigkeit des Herzrhythmus (SNOMED CT)",
      "description" : "SNOMED-CT-Codes für Regelmäßigkeit des Herzrhythmus in den Zielprofilen der Präklinik. Zielcodes der ConceptMap aktin-cm-prae-herzrhythmus.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-rekapillarisierungszeit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-rekapillarisierungszeit"
      },
      "name" : "Rekapillarisierungszeit (Präklinik)",
      "description" : "Rekapillarisierungszeit in Sekunden im Erstbefund",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-rettungsdienstlicher-transport.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-rettungsdienstlicher-transport"
      },
      "name" : "Rettungsdienstlicher Transport",
      "description" : "Value Set für die Werteliste „Rettungsdienstlicher Transport“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-rettungsdienstlicher-transport.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-rettungsdienstlicher-transport"
      },
      "name" : "Rettungsdienstlicher Transport (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Rettungsdienstlicher Transport“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: RDTransport.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-practitioner-role-physician.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-practitioner-role-physician"
      },
      "name" : "Rolle (nur Arzt)",
      "description" : "Rolle des Gesundheitsdienstleistenden in der Notaufnahme, hier: nur vom Typ Arzt",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-roentgen.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-roentgen"
      },
      "name" : "Röntgen (AKTIN)",
      "description" : "Durchgeführte Röntgenuntersuchung mit Untersuchungsregion (Datenelemente 20728 und 20729)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-rontgenbecken-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-rontgenbecken-durchgefuhrt"
      },
      "name" : "Röntgen-Becken durchgeführt (AKTIN)",
      "description" : "Wurde ein Röntgen-Becken durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-rontgenthorax-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-rontgenthorax-durchgefuhrt"
      },
      "name" : "Röntgen-Thorax durchgeführt (AKTIN)",
      "description" : "Wurde ein Röntgen-Thorax durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-rontgenwirbelsaule-durchgefuhrt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt"
      },
      "name" : "Röntgen-Wirbelsäule durchgeführt (AKTIN)",
      "description" : "Wurde ein Röntgen der Wirbelsäule durchgeführt?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-rontgenthorax-angefordert.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-rontgenthorax-angefordert"
      },
      "name" : "Röntgenthorax angefordert (AKTIN)",
      "description" : "Wurde ein Röntgenthorax angefordert?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-schmerz-tolerabel.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-schmerz-tolerabel"
      },
      "name" : "Schmerz tolerabel (Präklinik)",
      "description" : "Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitalsigns-schmerz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitalsigns-schmerz"
      },
      "name" : "Schmerzmessung",
      "description" : "Schmerzmessung mit der Numerischen Rating-Skala (Datenelemente 20815 und 21)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-schwangerschaft.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-schwangerschaft"
      },
      "name" : "Schwangerschaft (AKTIN) (Code System)",
      "description" : "Lokale Codes für den Schwangerschaftsstatus im Datensatz Notfalldokumentation",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-schwangerschaftsstatus.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-schwangerschaftsstatus"
      },
      "name" : "Schwangerschaftsstatus",
      "description" : "Schwangerschaftsstatus nach der Konzeptliste des Datenelements 5. Ergänzende Codings zum Value Set SchwangerschaftsstatusVS von ISiK.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-schwangerschaftsstatus.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-schwangerschaftsstatus"
      },
      "name" : "Schwangerschaftsstatus (AKTIN)",
      "description" : "Schwangerschaft der Patientin (Datenelement 5)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-sensomotorisches-defizit.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-sensomotorisches-defizit"
      },
      "name" : "Sensomotorisches Defizit",
      "description" : "Value Set für die Werteliste „Sensomotorisches Defizit“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-sensomotorisches-defizit.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-sensomotorisches-defizit"
      },
      "name" : "Sensomotorisches Defizit (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Sensomotorisches Defizit“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SensomotorDefizit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-smallvolume-gabe.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-smallvolume-gabe"
      },
      "name" : "Small-volume Gabe (AKTIN)",
      "description" : "Profile for documenting a medication administration: Small-volume Gabe",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-snomed-postcoordinations.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-snomed-postcoordinations"
      },
      "name" : "SNOMED-CT Postkoordinierte Terme (Code System)",
      "description" : "Dieses Codessystem umfasst SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation.\n\n**Hintergrund**\n\nIn der Notfalldokumentation werden SNOMED-CT Postkoordinierte Terme verwendet, was an sich kein problem darstellt, wenn diese als \"String-Konstanten\" in Value Sets oder                     Terminologieassoziationen aufgefasst werden. Allerdings sind die meisten dieser Begriffe Kandidaten, um in SNOMED International als präkoordinierte aufgenommen zu werden. Um eine sofortige Nutzung von SNOMED-CT Postkoordinierten Terme zu gewährleisten und sie dennoch zu einem späteren Zeitpunkt nach der Einführung der präkoordinierten Termen übergangsmäßig zugleich zu verwenden                     und eine Eindeutige Zuordnung zu allen Zeiten zu erlauben, werden die meisten SNOMED-CT Postkoordinierte Terme zur Nutzung in der Notfalldokumentation hier mit einem \"Notfall\"-Code versehen.\n\nDie Ersatz-Terme sind zusammengesetzt aus \"SCT-POCC\" für SNOMED-CT Postkoordiniertes Konzept, einem Bindestrich und dem Fokuskonzept oder Differenzierungskonzept aus dem SNOMED-CT                     Ausdruck.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-sonographie-angefordert.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-sonographie-angefordert"
      },
      "name" : "Sonographie angefordert (AKTIN)",
      "description" : "Wurde eine Sonographie angefordert?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-spezielle-devices.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-spezielle-devices"
      },
      "name" : "Spezielle Devices",
      "description" : "Value Set für die Werteliste „Spezielle Devices“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-spezielle-devices.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-spezielle-devices"
      },
      "name" : "Spezielle Devices (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Spezielle Devices“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SpezDevices.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-spezielle-massnahmen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-spezielle-massnahmen"
      },
      "name" : "Spezielle Maßnahmen",
      "description" : "Value Set für die Werteliste „Spezielle Maßnahmen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-spezielle-massnahmen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-spezielle-massnahmen"
      },
      "name" : "Spezielle Maßnahmen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Spezielle Maßnahmen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SpezMassn.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-spo2-raumluft.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-spo2-raumluft"
      },
      "name" : "SpO₂ bei Raumluft gemessen (Präklinik)",
      "description" : "Angabe, ob die Sauerstoffsättigung bei Raumluft oder unter Sauerstoffgabe gemessen wurde",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-standort.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-standort"
      },
      "name" : "Standort des Rettungsmittels (Präklinik)",
      "description" : "Standort, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel eine Rettungswache oder ein Notarztstandort. Der Standort ist Autor der präklinischen Episodenzusammenfassung, wenn keine dokumentierende Person genannt ist.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-status-des-personals.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-status-des-personals"
      },
      "name" : "Status des Personals",
      "description" : "Value Set für die Werteliste „Status des Personals“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-status-des-personals.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-status-des-personals"
      },
      "name" : "Status des Personals (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Status des Personals“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: StatusPersonal.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-prozedur-status.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-prozedur-status"
      },
      "name" : "Status einer Prozedur (Ja / Nein / Unbekannt)",
      "description" : "Eingeschränkter Prozedurstatus für Datenelemente der Form „Wurde … durchgeführt?“: completed = ja, not-done = nein, unknown = unbekannt",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-substances-used.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-substances-used"
      },
      "name" : "Substanz-Einfluss",
      "description" : "Patient unter Substanz-Einfluss?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
      },
      "name" : "Symptombeginn gesichert / Symptombeginn geschätzt",
      "description" : "Value Set für die Werteliste „Symptombeginn gesichert / Symptombeginn geschätzt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt"
      },
      "name" : "Symptombeginn gesichert / Symptombeginn geschätzt (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Symptombeginn gesichert / Symptombeginn geschätzt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SymptombeginnGesichert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-xt-prae-symptombeginn-sicherheit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-xt-prae-symptombeginn-sicherheit"
      },
      "name" : "Symptombeginn gesichert oder geschätzt",
      "description" : "Gibt an, ob der Zeitpunkt des Symptombeginns gesichert oder geschätzt ist (SymptombeginnGesichert, 5041).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-xt-prae-symptombeginn-vor-24h.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-xt-prae-symptombeginn-vor-24h"
      },
      "name" : "Symptombeginn länger als 24 Stunden",
      "description" : "Gibt an, ob die Symptome länger als 24 Stunden bestehen: ja, nein oder unbekannt (SymptombeginnVor24h, 5039).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-tetanusschutz.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-tetanusschutz"
      },
      "name" : "Tetanusschutz (AKTIN)",
      "description" : "Besteht ein Tetanusschutz? (Datenelement 6)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-tetanusschutz.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-tetanusschutz"
      },
      "name" : "Tetanusschutz (AKTIN, Entwurf) (Code System)",
      "description" : "Vorläufige Codes für den Tetanusschutz. Die Konzeptliste des Datenelements 6 hat in ART-DECOR noch keine Codes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-tetanusschutz.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-tetanusschutz"
      },
      "name" : "Tetanusschutz (Entwurf)",
      "description" : "Tetanusschutz nach der Konzeptliste des Datenelements 6",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-tod-info.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-tod-info"
      },
      "name" : "Tod Info",
      "description" : "Value Set für die Werteliste „Tod Info“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-tod-info.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-tod-info"
      },
      "name" : "Tod Info (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Tod Info“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: TodInfo.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-tolerabel-nicht-tolerabel.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-tolerabel-nicht-tolerabel"
      },
      "name" : "tolerabel / nicht tolerabel",
      "description" : "Value Set für die Werteliste „tolerabel / nicht tolerabel“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-tolerabel-nicht-tolerabel.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-tolerabel-nicht-tolerabel"
      },
      "name" : "tolerabel / nicht tolerabel (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „tolerabel / nicht tolerabel“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Schmerzerleben.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-tranexamsaure.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-tranexamsaure"
      },
      "name" : "Tranexamsäure (AKTIN)",
      "description" : "Profile for documenting a medication administration: Tranexamsäure",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-transportmethod.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-transportmethod"
      },
      "name" : "Transportmethode",
      "description" : "Transportmethode",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-transportmittel.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-transportmittel"
      },
      "name" : "Transportmittel (AKTIN)",
      "description" : "Mit welchem Transportmittel des Gesundheitswesens wird der Patient in die Notaufnahme transportiert",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-typ-des-dokumentierenden-rettungsmittels.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-typ-des-dokumentierenden-rettungsmittels"
      },
      "name" : "Typ des dokumentierenden Rettungsmittels",
      "description" : "Value Set für die Werteliste „Typ des dokumentierenden Rettungsmittels“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-typ-des-dokumentierenden-rettungsmittels"
      },
      "name" : "Typ des dokumentierenden Rettungsmittels (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Typ des dokumentierenden Rettungsmittels“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: DokRM.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-discharge-disposition.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-discharge-disposition"
      },
      "name" : "Typ Entlassung",
      "description" : "Typ Entlassung",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-referral-actions.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-referral-actions"
      },
      "name" : "Typ Verlegung",
      "description" : "Typ Verlegung",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-referral-discharge.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-referral-discharge"
      },
      "name" : "Typ Verlegung Entlassung Kombi",
      "description" : "Typ Verlegung Entlassung Kombi aus den beiden Value Sets",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel"
      },
      "name" : "Typen der am Einsatz beteiligten Rettungsmittel",
      "description" : "Value Set für die Werteliste „Typen der am Einsatz beteiligten Rettungsmittel“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel"
      },
      "name" : "Typen der am Einsatz beteiligten Rettungsmittel (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Typen der am Einsatz beteiligten Rettungsmittel“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: BeteilRM.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unbekannt-ja-nein.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unbekannt-ja-nein"
      },
      "name" : "unbekannt / Ja / Nein",
      "description" : "Value Set für die Werteliste „unbekannt / Ja / Nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-unbekannt-ja-nein.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-unbekannt-ja-nein"
      },
      "name" : "unbekannt / Ja / Nein (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „unbekannt / Ja / Nein“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: SymptombeginnVor24h, HelmPat.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unfallart.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unfallart"
      },
      "name" : "Unfallart",
      "description" : "Value Set für die Werteliste „Unfallart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-unfallart.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-unfallart"
      },
      "name" : "Unfallart (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallart“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallhergang2.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unfallart-traumaregister.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unfallart-traumaregister"
      },
      "name" : "Unfallart Traumaregister",
      "description" : "Unfallart Traumaregister",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-unfallart-trauma-register.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-unfallart-trauma-register"
      },
      "name" : "Unfallart TraumaRegister (AKTIN)",
      "description" : "Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unfallhergang.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unfallhergang"
      },
      "name" : "Unfallhergang",
      "description" : "Value Set für die Werteliste „Unfallhergang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-unfallhergang.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-unfallhergang"
      },
      "name" : "Unfallhergang (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallhergang“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallhergang.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-accident-type.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-accident-type"
      },
      "name" : "Unfallkinetik",
      "description" : "Unfallkinetik",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-unfallkinetik.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-unfallkinetik"
      },
      "name" : "Unfallkinetik (AKTIN)",
      "description" : "Unfallkinetik",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unfallmechanismus.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unfallmechanismus"
      },
      "name" : "Unfallmechanismus",
      "description" : "Value Set für die Werteliste „Unfallmechanismus“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-unfallmechanismus.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-unfallmechanismus"
      },
      "name" : "Unfallmechanismus (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallmechanismus“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallmechanismus.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-accident-mechanism.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-accident-mechanism"
      },
      "name" : "Unfallmechanismus (SNOMED)",
      "description" : "Unfallmechanismus (SNOMED)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-unfallursache.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-unfallursache"
      },
      "name" : "Unfallursache (AKTIN)",
      "description" : "Ursache des Unfalles",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-unfallursache.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-unfallursache"
      },
      "name" : "Unfallursache (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Unfallursache“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Unfallursache.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-accident-reason-snomed.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-accident-reason-snomed"
      },
      "name" : "Unfallursache (Notaufnahme)",
      "description" : "Unfallursache als Absicht hinter der Verletzung. Seit der Version vom 16.12.2026 mit den Antwortcodes von LOINC 11375-3 „Injury intent“. Die Id enthält aus historischen Gründen „snomed“.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-unfallursache.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-unfallursache"
      },
      "name" : "Unfallursache (Präklinik)",
      "description" : "Value Set für die Werteliste „Unfallursache“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-untersuchungsregion.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-untersuchungsregion"
      },
      "name" : "Untersuchungsregion Bildgebung (AKTIN, Entwurf) (Code System)",
      "description" : "Vorläufige Codes für die Untersuchungsregion der bildgebenden Diagnostik (Datenelemente 20726 und 20729). Die Konzeptlisten haben in ART-DECOR noch keine Codes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-untersuchungsregion-mrt.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-untersuchungsregion-mrt"
      },
      "name" : "Untersuchungsregion MRT (Entwurf)",
      "description" : "Untersuchungsregion der Magnetresonanztomographie nach der Konzeptliste des Datenelements 20726",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-untersuchungsregion-roentgen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-untersuchungsregion-roentgen"
      },
      "name" : "Untersuchungsregion Röntgen (Entwurf)",
      "description" : "Untersuchungsregion des Röntgens nach der Konzeptliste des Datenelements 20729",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-used-triage-system.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-used-triage-system"
      },
      "name" : "Used Triage System",
      "description" : "Used Triage System",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss"
      },
      "name" : "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (AKTIN)",
      "description" : "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-verdachtsdiagnose"
      },
      "name" : "Verdachtsdiagnose (Präklinik)",
      "description" : "Einsatzrelevante Verdachtsdiagnose des Notfalleinsatzes auf Basis von ISiKDiagnose (ISiK 6.0.0)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-verdachtsdiagnosen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-verdachtsdiagnosen"
      },
      "name" : "Verdachtsdiagnosen",
      "description" : "Value Set für die Werteliste „Verdachtsdiagnosen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-verdachtsdiagnosen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-verdachtsdiagnosen"
      },
      "name" : "Verdachtsdiagnosen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Verdachtsdiagnosen“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Diagnose. Abweichend von der Spezifikation nennen die Anzeigenamen der Codes 2001 bis 2914 die Körperregion, unter der die Spezifikation sie aufführt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-verletzungsmuster.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-verletzungsmuster"
      },
      "name" : "Verletzungsmuster",
      "description" : "Value Set für die Werteliste „Verletzungsmuster“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-verletzungsmuster.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-verletzungsmuster"
      },
      "name" : "Verletzungsmuster (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Verletzungsmuster“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Verletzungsmuster.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-vermutete-ursache-des-kreislaufstillstandes.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-vermutete-ursache-des-kreislaufstillstandes"
      },
      "name" : "Vermutete Ursache des Kreislaufstillstandes",
      "description" : "Value Set für die Werteliste „Vermutete Ursache des Kreislaufstillstandes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-vermutete-ursache-des-kreislaufstillstandes"
      },
      "name" : "Vermutete Ursache des Kreislaufstillstandes (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Vermutete Ursache des Kreislaufstillstandes“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: URKRSTST.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-versorgungssituation.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-versorgungssituation"
      },
      "name" : "Versorgungssituation",
      "description" : "Value Set für die Werteliste „Versorgungssituation“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-versorgungssituation.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-versorgungssituation"
      },
      "name" : "Versorgungssituation (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Versorgungssituation“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: Versorgungssituation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-dokumentverweis-praeklinik.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-dokumentverweis-praeklinik"
      },
      "name" : "Verweis auf das Notfalleinsatzprotokoll (AKTIN)",
      "description" : "Verweis der Episodenzusammenfassung der Notaufnahme auf die präklinische Episodenzusammenfassung oder das Notfalleinsatzprotokoll des Rettungsdienstes. Die Notaufnahme wiederholt die präklinischen Angaben nicht, sie verweist auf das Dokument.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-vitale-probleme-nach-abcde.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-vitale-probleme-nach-abcde"
      },
      "name" : "Vitale Probleme nach ABCDE",
      "description" : "Value Set für die Werteliste „Vitale Probleme nach ABCDE“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-vitale-probleme-nach-abcde.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-vitale-probleme-nach-abcde"
      },
      "name" : "Vitale Probleme nach ABCDE (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Vitale Probleme nach ABCDE“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: VitalProblem.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource:abstract"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-vitamin-k-antagonists.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-vitamin-k-antagonists"
      },
      "name" : "Vitamin K Antagonisten (AKTIN)",
      "description" : "Profile for documenting a medication administration: Vitamin K Antagonisten",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-prae-vorbehandlung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-prae-vorbehandlung"
      },
      "name" : "Vorbehandlung mit Medikament oder Infusion (Präklinik)",
      "description" : "Medikament oder Infusion, mit dem die Patientin oder der Patient vor dem Einsatz behandelt wurde (Dauermedikation, Gabe durch Dritte), auf Basis von ISiKMedikationsInformation (ISiK 6.0.0)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-weitere-massnahmen.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-weitere-massnahmen"
      },
      "name" : "weitere Massnahmen",
      "description" : "Value Set für die Werteliste „weitere Massnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-weitere-massnahmen.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-weitere-massnahmen"
      },
      "name" : "weitere Massnahmen (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „weitere Massnahmen“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: MassnahmenWeitere.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-wildcard-diagnostik.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-wildcard-diagnostik"
      },
      "name" : "Wildcard: Diagnostik (AKTIN)",
      "description" : "Wildcard für diagnostische Befunde und Beobachtungen, für die es kein eigenes Profil gibt. Code, Wert und Definition folgen dem Verzeichnis der Wildcard-Diagnostik.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-wildcard-therapie.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-wildcard-therapie"
      },
      "name" : "Wildcard: Therapie (AKTIN)",
      "description" : "Wildcard für Therapien und Prozeduren, für die es kein eigenes Profil gibt. Code und Definition folgen dem Verzeichnis der Wildcard-Therapie im ART-DECOR-Datensatz „Wildcard Elemente“. Die Wildcard „Maßnahme / Prozedur (SNOMED)“ nimmt durchgeführte Maßnahmen und Prozeduren mit einem SNOMED-CT-Code auf, auch diagnostische wie ein CT.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-yes-no-other-unknown-notrecorded.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-yes-no-other-unknown-notrecorded"
      },
      "name" : "Yes No Other Unknown Not Recorded",
      "description" : "Yes | No | Other | Unknown | Not Recorded",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zeit-bis-zum-export.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zeit-bis-zum-export"
      },
      "name" : "Zeit bis zum Export (AKTIN)",
      "description" : "Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zeitliche-dringlichkeit.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zeitliche-dringlichkeit"
      },
      "name" : "Zeitliche Dringlichkeit",
      "description" : "Value Set für die Werteliste „Zeitliche Dringlichkeit“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zeitliche-dringlichkeit.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zeitliche-dringlichkeit"
      },
      "name" : "Zeitliche Dringlichkeit (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zeitliche Dringlichkeit“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZDringlichkeit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung"
      },
      "name" : "Zeitpunkt Entscheidung zur Verlegung / Entlassung (AKTIN)",
      "description" : "Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden. ",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zeitpunkt-erster-arztkontakt.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zeitpunkt-erster-arztkontakt"
      },
      "name" : "Zeitpunkt erster Arztkontakt (AKTIN)",
      "description" : "Zeitpunkt des ersten Arztkontaktes in der Notaufnahme",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach"
      },
      "name" : "Zeitpunkt Patient verlegt / entlassen nach (AKTIN)",
      "description" : "Wann wurde der Patient verlegt oder entlassen?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig"
      },
      "name" : "Zeitpunkt Patient verlegungs- / entlassungsfähig (AKTIN)",
      "description" : "Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei weiterer dokumentationswürdigem Monitoring und Therapie. ",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zugang-art.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zugang-art"
      },
      "name" : "Zugang Art",
      "description" : "Value Set für die Werteliste „Zugang Art“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zugang-art.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zugang-art"
      },
      "name" : "Zugang Art (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Art“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangArt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zugang-erschwert.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zugang-erschwert"
      },
      "name" : "Zugang erschwert",
      "description" : "Value Set für die Werteliste „Zugang erschwert“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zugang-erschwert.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zugang-erschwert"
      },
      "name" : "Zugang erschwert (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang erschwert“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangErschwert.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zugang-groesse.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zugang-groesse"
      },
      "name" : "Zugang Größe",
      "description" : "Value Set für die Werteliste „Zugang Größe“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zugang-groesse.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zugang-groesse"
      },
      "name" : "Zugang Größe (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Größe“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangGroesse.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zugang-ort.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zugang-ort"
      },
      "name" : "Zugang Ort",
      "description" : "Value Set für die Werteliste „Zugang Ort“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zugang-ort.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zugang-ort"
      },
      "name" : "Zugang Ort (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Ort“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangOrt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zugang-seite.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zugang-seite"
      },
      "name" : "Zugang Seite",
      "description" : "Value Set für die Werteliste „Zugang Seite“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zugang-seite.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zugang-seite"
      },
      "name" : "Zugang Seite (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zugang Seite“ (Kapitel 6 „Codes DIVI“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: ZugangSeite.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-zustand-vor-eintritt-des-notfalls.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-zustand-vor-eintritt-des-notfalls"
      },
      "name" : "Zustand vor Eintritt des Notfalls",
      "description" : "Value Set für die Werteliste „Zustand vor Eintritt des Notfalls“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zustand-vor-eintritt-des-notfalls"
      },
      "name" : "Zustand vor Eintritt des Notfalls (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Zustand vor Eintritt des Notfalls“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: PreEmergencyStatus.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-referral-setting.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-referral-setting"
      },
      "name" : "Zuweiser",
      "description" : "Zuweiser",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-zuweiser.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-zuweiser"
      },
      "name" : "Zuweiser (Code System)",
      "description" : "Zuweiser der AKTIN Notfalldokumentation. In FHIR werden nur KVNPIK und KVNDAK verwendet. Die übrigen Codes gelten nur noch in der CDA-Transitionsversion und sind in FHIR durch SNOMED-CT-Codes ersetzt.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-aktin-pr-zuweisung.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/aktin-pr-zuweisung"
      },
      "name" : "Zuweisung (AKTIN)",
      "description" : "Art der Zuweisung des Patienten. Von welchem medizinischen Fachpersonal ist der Patient ins Krankenhaus geschickt worden?",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-aktin-vs-aerztliche-transportbegleitung.html"
      }],
      "reference" : {
        "reference" : "ValueSet/aktin-vs-aerztliche-transportbegleitung"
      },
      "name" : "Ärztliche Transportbegleitung",
      "description" : "Value Set für die Werteliste „Ärztliche Transportbegleitung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-aktin-cs-aerztliche-transportbegleitung.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/aktin-cs-aerztliche-transportbegleitung"
      },
      "name" : "Ärztliche Transportbegleitung (Code System)",
      "description" : "Kodesystem mit den gültigen Kodes der Werteliste „Ärztliche Transportbegleitung“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)). Verwendet von: AerztlBegleit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-bausteine.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-bausteine"
      },
      "name" : "aktin-sm-prae-bausteine",
      "description" : "Bausteine: Gruppen, die mehrere Module der präklinischen Episodenzusammenfassung gemeinsam nutzen\r\nAufruf: aus den Modulen, die diese Datei mit imports einbinden. Die Datei hat keinen eigenen Einstieg.\r\nÜbernimmt ein Coding aus einer Antwort ohne den Anzeigenamen.\r\nDer Anzeigename einer Antwort stammt vom erfassenden System. Weicht er vom Anzeigenamen des Code Systems ab,\r\nwäre das Coding ungültig. Das Modul übernimmt deshalb System, Version und Code. Den Anzeigenamen der Antwort\r\nschreibt das aufrufende Modul in das Textelement daneben (CodeableConcept.text), wo es eines gibt."
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-befunde.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-befunde"
      },
      "name" : "aktin-sm-prae-befunde",
      "description" : "Modul Befunde: kodierte Befunde des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Befunde"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-episodenzusammenfassung.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-episodenzusammenfassung"
      },
      "name" : "aktin-sm-prae-episodenzusammenfassung",
      "description" : "Hauptskript zum Notfalleinsatzprotokoll: präklinische Episodenzusammenfassung als FHIR-Dokument, bindet die Module ein"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-medikation.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-medikation"
      },
      "name" : "aktin-sm-prae-medikation",
      "description" : "Modul Medikation: Medikamenten- und Infusionsgaben als MedicationAdministration, Vorbehandlung als MedicationStatement im Abschnitt Medikation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-verdachtsdiagnosen.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-verdachtsdiagnosen"
      },
      "name" : "aktin-sm-prae-verdachtsdiagnosen",
      "description" : "Modul Verdachtsdiagnosen: je Verdachtsdiagnose des Notfalleinsatzes eine Condition im Abschnitt Verdachtsdiagnosen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureMap-aktin-sm-prae-vitalparameter.html"
      }],
      "reference" : {
        "reference" : "StructureMap/aktin-sm-prae-vitalparameter"
      },
      "name" : "aktin-sm-prae-vitalparameter",
      "description" : "Modul Vitalparameter: Messwerte, Scores und Alter des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Vitalparameter und Scores"
    }],
    "page" : {
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "nameUrl" : "index.html",
        "title" : "Startseite",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "introduction.html",
        "title" : "Einführung",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "technicalbackground.html",
        "title" : "Technischer Hintergrund",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "scenarios.html",
        "title" : "Datenmodelle und Szenarien",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "emergencydepartment.html",
        "title" : "Notaufnahme",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "prehospital.html",
        "title" : "Präklinische Notfalldokumentation",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "profiles.html",
        "title" : "Profile",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "examples.html",
        "title" : "Beispiele",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "fmlmodules.html",
        "title" : "FHIR Mapping Language Module",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "extensions.html",
        "title" : "Extensions",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "registrymessages.html",
        "title" : "Registermeldungen",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "terminology.html",
        "title" : "Terminologien",
        "generation" : "markdown"
      },
      {
        "nameUrl" : "downloads.html",
        "title" : "Downloads",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "input/assets"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
