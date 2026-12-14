# Medikamente - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Medikamente 

 **References** 

* [Medikamenten- und Infusionsgabe (Präklinik)](StructureDefinition-aktin-pr-prae-medikationsgabe.md)
* [Vorbehandlung mit Medikament oder Infusion (Präklinik)](StructureDefinition-aktin-pr-prae-vorbehandlung.md)
* [Erfassung Notfalleinsatzprotokoll (DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1)](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-medikamente",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-medikamente",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.11.82"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_medikamente",
  "title" : "Medikamente",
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
  "description" : "Value Set für die Werteliste „Medikamente“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
    }]
  }
}

```
