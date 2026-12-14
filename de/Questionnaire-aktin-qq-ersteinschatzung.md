# AKTIN Registermeldung als Questionnaire: Ersteinschätzung - AKTIN Notfalldokumentation v2.0.0

## Questionnaire: AKTIN Registermeldung als Questionnaire: Ersteinschätzung 

*  [Baumansicht](#tabs-tree) 
*  [Beispielanzeige](#tabs-sample) 
*  [Formularlogik](#tabs-logic) 

### Diesen Fragebogen testen

### Antworten zu diesem Fragebogen

Es sind derzeit keine QuestionnaireResponse-Instanzen für diesen Fragebogen in diesem IG definiert.



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "aktin-qq-ersteinschatzung",
  "meta" : {
    "lastUpdated" : "2024-07-26T14:26:10Z",
    "source" : "https://art-decor.org/fhir/4.0/aktin-",
    "tag" : [{
      "system" : "http://hl7.org/fhir/FHIR-version",
      "code" : "4.0.1"
    }]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/Questionnaire/aktin-qq-ersteinschatzung",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.3.26.1"
  }],
  "version" : "2.0.0",
  "name" : "Beispiel_Registermeldung_Ersteinschatzung",
  "title" : "AKTIN Registermeldung als Questionnaire: Ersteinschätzung",
  "status" : "draft",
  "experimental" : false,
  "date" : "2024-07-26T14:06:55Z",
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
  "description" : "AKTIN Registermeldung als Questionnaire: Ersteinschätzung, Beispiel nicht zur Implementierung.\n\nSzenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) als kleine Beispiel-Registermeldung.\n\nEntwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung\nfür Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und\nKommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg\nund dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "effectivePeriod" : {
    "start" : "2024-07-26T14:06:55Z"
  },
  "item" : [{
    "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.10029",
    "text" : "Ersteinschätzung",
    "type" : "group",
    "required" : true,
    "repeats" : true,
    "readOnly" : false,
    "item" : [{
      "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21559",
      "text" : "Direkter Arztkontakt",
      "type" : "boolean",
      "required" : false,
      "repeats" : false,
      "readOnly" : false
    },
    {
      "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.29249",
      "text" : "Parameter der Ersteinschätzung",
      "type" : "group",
      "required" : true,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21746",
        "text" : "Ergebnis der Ersteinschätzung",
        "type" : "choice",
        "required" : true,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-generic-5level-triage-system"
      },
      {
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.770",
        "text" : "Zeitpunkt der Ersteinschätzung",
        "type" : "dateTime",
        "required" : true,
        "repeats" : false,
        "readOnly" : false
      },
      {
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.804",
        "text" : "Verwendetes Ersteinschätzungssystem",
        "type" : "choice",
        "enableBehavior" : "all",
        "required" : true,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-used-triage-system"
      },
      {
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21560",
        "text" : "Version Ersteinschätzungssystem",
        "type" : "string",
        "enableBehavior" : "all",
        "required" : false,
        "repeats" : false,
        "readOnly" : false
      }]
    },
    {
      "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21715",
      "text" : "Manchester Triage System",
      "type" : "group",
      "enableWhen" : [{
        "question" : "2.16.840.1.113883.2.6.60.3.2.9.804",
        "operator" : "=",
        "answerCoding" : {
          "system" : "http://snomed.info/sct",
          "code" : "713009001",
          "display" : "Manchester Triage System (assessment scale)"
        }
      }],
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "item" : [{
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21074",
        "text" : "MTS-Präsentationsdiagramm",
        "type" : "choice",
        "enableBehavior" : "all",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-presenting-diagram"
      },
      {
        "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.22156",
        "text" : "MTS-Indikator",
        "type" : "group",
        "required" : false,
        "repeats" : false,
        "readOnly" : false,
        "item" : [{
          "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21047",
          "text" : "MTS-Indikatoren ROT",
          "type" : "choice",
          "enableBehavior" : "all",
          "required" : false,
          "repeats" : false,
          "readOnly" : false,
          "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-red"
        },
        {
          "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21048",
          "text" : "MTS-Indikatoren ORANGE",
          "type" : "choice",
          "required" : false,
          "repeats" : false,
          "readOnly" : false,
          "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-orange"
        },
        {
          "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21049",
          "text" : "MTS-Indikatoren GELB",
          "type" : "choice",
          "required" : false,
          "repeats" : false,
          "readOnly" : false,
          "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-yellow"
        },
        {
          "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21050",
          "text" : "MTS-Indikatoren GRÜN",
          "type" : "choice",
          "required" : false,
          "repeats" : false,
          "readOnly" : false,
          "answerValueSet" : "http://aktin.org/fhir/ValueSet/aktin-vs-mts-indicators-green"
        }]
      }]
    },
    {
      "linkId" : "2.16.840.1.113883.2.6.60.3.2.9.21073",
      "text" : "ESI-Triage",
      "type" : "choice",
      "enableWhen" : [{
        "question" : "2.16.840.1.113883.2.6.60.3.2.9.804",
        "operator" : "=",
        "answerCoding" : {
          "system" : "http://snomed.info/sct",
          "code" : "713010006",
          "display" : "Emergency Severity Index (assessment scale)"
        }
      }],
      "enableBehavior" : "all",
      "required" : false,
      "repeats" : false,
      "readOnly" : false,
      "answerValueSet" : "http://aktin.org/fhir/CodeSystem/aktin-vs-esi-triage-factors"
    }]
  }]
}

```
