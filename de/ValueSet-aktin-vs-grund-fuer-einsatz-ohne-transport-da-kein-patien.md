# Grund für Einsatz ohne Transport, da kein Patientenkontakt - AKTIN Notfalldokumentation v2.0.0

## ValueSet: Grund für Einsatz ohne Transport, da kein Patientenkontakt 

 **References** 

* [Erfassung Notfalleinsatzprotokoll (DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1)](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset"]
  },
  "url" : "http://aktin.org/fhir/ValueSet/aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.11.11"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_VS_grund_fuer_einsatz_ohne_transport_da_kein_patien",
  "title" : "Grund für Einsatz ohne Transport, da kein Patientenkontakt",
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
  "description" : "Value Set für die Werteliste „Grund für Einsatz ohne Transport, da kein Patientenkontakt“ (Kapitel 3 „Codes MIND“ der Spezifikation 7.1.2 (7.1 R2)).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "compose" : {
    "include" : [{
      "system" : "http://aktin.org/fhir/CodeSystem/aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien"
    }]
  }
}

```
