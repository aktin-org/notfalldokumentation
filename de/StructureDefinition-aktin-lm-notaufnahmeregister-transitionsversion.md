# Notaufnahmeregister Transitionsversion 2026 (Logisches Modell) - AKTIN Notfalldokumentation v2.0.0

## Logisches Modell: Notaufnahmeregister Transitionsversion 2026 (Logisches Modell) 

**Usages:**

* This Logical Model is not used by any profiles in this Specification

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.aktin.notfalldokumentation|current/StructureDefinition/StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.json)

### Formale Ansichten des Profilinhalts

 [Beschreibung von Profilen, Differentials, Snapshots und deren Repräsentationen](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Differential-Tabelle](#tabs-diff) 
*  [Snapshot-Tabelle](#tabs-snap) 
*  [Statistiken/Referenzen](#tabs-summ) 
*  [Alle](#tabs-all) 

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 **Differential-Ansicht** 

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 **Snapshot-AnsichtView** 

#### Constraints

Diese Struktur ist abgeleitet von [Element](http://hl7.org/fhir/R4/datatypes.html#Element) 

 

Weitere Repräsentationen des Profils: [CSV](../StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.csv), [Excel](../StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.xlsx) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "aktin-lm-notaufnahmeregister-transitionsversion",
  "url" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
  "version" : "2.0.0",
  "name" : "AKTIN_LM_Notaufnahmeregister_Transitionsversion",
  "title" : "Notaufnahmeregister Transitionsversion 2026 (Logisches Modell)",
  "status" : "active",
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
  "description" : "Szenario Registermeldung Transitionsversion (Transaktionsgruppe 2.16.840.1.113883.2.6.60.3.4.61) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60) und Datenelementen aus dem Datensatz **Notfalldokumentation**. Die Meldung an das Notaufnahmeregister entsteht zunächst als Dokument (CDA-Template 1.2.276.0.76.3.1.195.10.93, als FHIR-Dokument die Episodenzusammenfassung Notaufnahmeregister).",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  }],
  "kind" : "logical",
  "abstract" : false,
  "type" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Element",
  "derivation" : "specialization",
  "differential" : {
    "element" : [{
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion",
      "short" : "Notaufnahmeregister Transitionsversion 2026 (Logisches Modell)",
      "definition" : "Szenario Registermeldung Transitionsversion (Transaktionsgruppe 2.16.840.1.113883.2.6.60.3.4.61) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60) und Datenelementen aus dem Datensatz **Notfalldokumentation**. Die Meldung an das Notaufnahmeregister entsteht zunächst als Dokument (CDA-Template 1.2.276.0.76.3.1.195.10.93, als FHIR-Dokument die Episodenzusammenfassung Notaufnahmeregister)."
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient",
      "short" : "Patient (10002)",
      "definition" : "Demografische Informationen zum Patienten\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10002--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift",
      "short" : "Anschrift (20119)",
      "definition" : "Adresse des Patienten\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20119--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift.Postleitzahl",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift.Postleitzahl",
      "short" : "Postleitzahl (20123)",
      "definition" : "Postleitzahl der Patientenadresse\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20123--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren",
      "short" : "Identifikatoren (20187)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20187--20231228114105",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren.PatientenId",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren.PatientenId",
      "short" : "Patienten ID (3)",
      "definition" : "Eindeutige organisationsspezifische Patienten-ID, z. B. im KIS des Krankenhauses\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.3--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager",
      "short" : "Hauptkostenträger (20096)",
      "definition" : "Kostenträger, der fallbezogen die Kosten übernimmt = Hauptkostenträger\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20096--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager",
      "short" : "Kostenträger (21578)",
      "definition" : "Versicherungsgesellschaft, Amt oder sonstige Organisation, Selbstzahler, der die Kosten des Falles übernimmt\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21578--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager.Name",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager.Name",
      "short" : "Name (21579)",
      "definition" : "Name der Versicherungsgesellschaft\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21579--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis",
      "short" : "Versicherungsverhältnis (21581)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21581--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis.Identifikation",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis.Identifikation",
      "short" : "Identifikation (21582)",
      "definition" : "Identifikation des Versicherungsverhältnisses, Versichertennummer\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21582--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen",
      "short" : "Administrative Aufnahmeinformationen (20099)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20099--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Aufnahmezeitpunkt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Aufnahmezeitpunkt",
      "short" : "Aufnahmezeitpunkt (58)",
      "definition" : "Datum/Zeit der administrativen Aufnahme im Krankenhaus. Dieser Zeitstempel kann durch den Aufnahmeevent vom KIS automatisch vom geliefert werden\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.58--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Fallnummer",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Fallnummer",
      "short" : "Fallnummer (20094)",
      "definition" : "Krankenhausinternes Kennzeichen des Behandlungsfalles, vulgo Fallnummer, die zur Zuordnung von Dokumenten zu einem Behandlungsfall innerhalb eines Krankenhauses verwendet wird.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20094--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Episodennummer",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Episodennummer",
      "short" : "Episodennummer (20093)",
      "definition" : "Diese Aufenthalts-Identifikation oder Episodennummer wird bei jedem Kontakt eines Patienten mit einer Notaufnahme neu vergeben. Damit können z.B. bei mehreren ambulanten Kontakten eines Patienten mit einer Notaufnahme, die mit einer ambulanten Fallnummer pro Quartal zusammengefasst werden, die einzelnen Episoden in der Notaufnahme identifiziert werden.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20093--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Identifier"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme",
      "short" : "Zuweisung zur Notaufnahme (10017)",
      "definition" : "Zuweisung\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10017--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme.Zuweisung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme.Zuweisung",
      "short" : "Zuweisung (22)",
      "definition" : "Art der Zuweisung des Patienten. Von welchem medizinischen Fachpersonal ist der Patient ins Krankenhaus geschickt worden?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.22--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport",
      "short" : "Transport (10005)",
      "definition" : "Informationen über den Transport des Patienten in die Notaufnahme mit einem Transportmittel des Gesundheitswesens\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10005--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.Transportmittel",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.Transportmittel",
      "short" : "Transportmittel (20139)",
      "definition" : "Mit welchem Transportmittel des Gesundheitswesens wird der Patient in die Notaufnahme transportiert\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20139--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.MedizinischeBegleitung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.MedizinischeBegleitung",
      "short" : "Medizinische Begleitung (20140)",
      "definition" : "Mit welcher medizinischen Begleitung war das Transportmittel des Gesundheitswesen besetzt\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20140--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung",
      "short" : "Ersteinschätzung (10029)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10029--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.DirekterArztkontakt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.DirekterArztkontakt",
      "short" : "Direkter Arztkontakt (21559)",
      "definition" : "Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21559--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung",
      "short" : "Parameter der Ersteinschätzung (29249)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.29249--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ErgebnisDerErsteinschatzung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ErgebnisDerErsteinschatzung",
      "short" : "Ergebnis der Ersteinschätzung (21746)",
      "definition" : "Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21746--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ZeitpunktDerErsteinschatzung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ZeitpunktDerErsteinschatzung",
      "short" : "Zeitpunkt der Ersteinschätzung (770)",
      "definition" : "Zeitpunkt der Ersteinschätzung gemäß MTS oder ESI\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.770--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.VerwendetesErsteinschatzungssystem",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.VerwendetesErsteinschatzungssystem",
      "short" : "verwendetes Ersteinschätzungssystem (804)",
      "definition" : "Welches Ersteinschätzungssystem findet Verwendung in der Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.804--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem",
      "short" : "Manchester Triage System (21715)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21715--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsprasentationsdiagramm",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsprasentationsdiagramm",
      "short" : "MTS-Präsentationsdiagramm (21074)",
      "definition" : "Dokumentation des verwendeten Präsentationsdiagrammes.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21074--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator",
      "short" : "MTS-Indikator (22156)",
      "definition" : "Optional. Pflichtangabe bei der Verwendung von MTS. Angegeben wird der Triage-Gruppe bestimmende Indikator.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.22156--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenRot",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenRot",
      "short" : "MTS-Indikatoren ROT (21047)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21047--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenOrange",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenOrange",
      "short" : "MTS-Indikatoren ORANGE (21048)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21048--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGelb",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGelb",
      "short" : "MTS-Indikatoren GELB (21049)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21049--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGrun",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGrun",
      "short" : "MTS-Indikatoren GRÜN (21050)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21050--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.Esitriage",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.Esitriage",
      "short" : "ESI-Triage (21073)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21073--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese",
      "short" : "Notfallanamnese (10030)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10030--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung",
      "short" : "Beschwerden bei Vorstellung (10034)",
      "definition" : "Beschwerden, die den Patienten in die Notaufnahme geführt haben aus der Sicht des Patient\n\nUrsprünglich bis 29.09.2017:\n\nBeschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10034--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungFreitext",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungFreitext",
      "short" : "Beschwerden bei Vorstellung (Freitext) (36)",
      "definition" : "Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.36--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungCedis",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungCedis",
      "short" : "Beschwerden bei Vorstellung (CEDIS) (805)",
      "definition" : "Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. \nVersion CEDIS-PCL Version 5.1\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.805--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.Ereigniseintritt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.Ereigniseintritt",
      "short" : "Ereigniseintritt (20101)",
      "definition" : "Genauer Zeitpunkt des Ereigniseintritts bzw. Symptombeginns bei Schlaganfall, Herzinfarkt, Unfall, Reanimation, etc. (minimal Angabe des Datums und der Uhrzeit) – oder – auf der Basis der Angabe einer Symptomdauer ausgerechnetes Datum (minimal Angabe des Datums)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20101--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.ZeitpunktErsterArztkontakt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.ZeitpunktErsterArztkontakt",
      "short" : "Zeitpunkt erster Arztkontakt (37)",
      "definition" : "Zeitpunkt des ersten Arztkontaktes in der Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.37--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.NotfallanamneseDesPatienten",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.NotfallanamneseDesPatienten",
      "short" : "Notfallanamnese des Patienten (40)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.40--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "markdown"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese",
      "short" : "Unfall-Anamnese (20154)",
      "definition" : "Spezielle Informationen zur Unfall-Anamnese\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20154--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallursache",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallursache",
      "short" : "Unfallursache (20156)",
      "definition" : "Ursache des Unfalles\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20156--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.FahrzeugDesVerunfallten",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.FahrzeugDesVerunfallten",
      "short" : "Fahrzeug des Verunfallten (20278)",
      "definition" : "Welches Fahrzeug hat die verunfallte Person gefahren\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20278--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallkinetik",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallkinetik",
      "short" : "Unfallkinetik (20280)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20280--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.UnfallartTraumaregister",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.UnfallartTraumaregister",
      "short" : "Unfallart TraumaRegister (21748)",
      "definition" : "Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21748--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.VerdachtAufAlkoholDrogenMedikamenteneinflussq",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.VerdachtAufAlkoholDrogenMedikamenteneinflussq",
      "short" : "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (20365)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20365--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient",
      "short" : "Klinische Basisdaten Patient (10016)",
      "definition" : "Klinische Basisdaten zum Patienten\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10016--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien",
      "short" : "Allergien (10009)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10009--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AllergieBeschreibung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AllergieBeschreibung",
      "short" : "Allergie Beschreibung (35)",
      "definition" : "Freitext für anamnestisch bestehende Unverträglichkeiten / Allergien\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.35--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "markdown"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.Agens",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.Agens",
      "short" : "Agens (21593)",
      "definition" : "Substanz oder Stoff, für die eine Allergie/Unverträglichkeit vorliegt\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21593--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe",
      "short" : "Abgeleitete Informationen zur Weitergabe (29219)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.29219--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Antibiotikaallergie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Antibiotikaallergie",
      "short" : "Antibiotikaallergie (21598)",
      "definition" : "Anamnestischer Verdacht oder bestehende Antibiotikaallergie\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21598--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Kontrastmittelallergie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Kontrastmittelallergie",
      "short" : "Kontrastmittelallergie (21599)",
      "definition" : "Anamnestisch bestehende oder Verdacht auf eine Kontrastmittelallergie\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21599--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Schwangerschaft",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Schwangerschaft",
      "short" : "Schwangerschaft (5)",
      "definition" : "Patient ist schwanger, bzw. die Möglichkeit einer Schwangerschaft kann nicht ausgeschlossen werden.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.5--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Tetanusschutz",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Tetanusschutz",
      "short" : "Tetanusschutz (6)",
      "definition" : "Status des Tetanusschutz\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.6--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter",
      "short" : "Vitalparameter (10006)",
      "definition" : "Gruppe der Vitalparameter\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10006--20231120000000",
      "min" : 1,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Zeitpunkt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Zeitpunkt",
      "short" : "Zeitpunkt (20366)",
      "definition" : "Zeitpunkt des einzelnen Vitalparameters.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20366--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Atemfrequenz",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Atemfrequenz",
      "short" : "Atemfrequenz (9)",
      "definition" : "Atemzüge des Patienten pro Minute\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.9--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.PulsoximetrischeSauerstoffsattigung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.PulsoximetrischeSauerstoffsattigung",
      "short" : "Pulsoximetrische Sauerstoffsättigung (10)",
      "definition" : "Pulsoximetrisch bestimmte periphere Sauerstoffsättigung des Patienten in Prozent  [%]\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck",
      "short" : "Blutdruck (20141)",
      "definition" : "Datenelemente des Blutdrucks\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20141--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.SystolischerBlutdruck",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.SystolischerBlutdruck",
      "short" : "Systolischer Blutdruck (11)",
      "definition" : "Systolischer Blutdruck des Patienten in der Notaufnahme [mmHg]\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.11--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.DiastolischerBlutdruck",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.DiastolischerBlutdruck",
      "short" : "Diastolischer Blutdruck (20143)",
      "definition" : "Diastolischer Blutdruckwert\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20143--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Herzfrequenz",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Herzfrequenz",
      "short" : "Herzfrequenz (12)",
      "definition" : "Herzfrequenz des Patienten [Schläge/min] per EKG abgeleitet\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.12--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls",
      "short" : "Puls (20146)",
      "definition" : "Puls des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20146--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls.Pulsfrequenz",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls.Pulsfrequenz",
      "short" : "Pulsfrequenz (20282)",
      "definition" : "Pulsfrequenz des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20282--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite",
      "short" : "Pupillenweite (10032)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10032--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteRechts",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteRechts",
      "short" : "Pupillenweite (rechts) (18)",
      "definition" : "Pupillenweite (rechts) bei Aufnahme in die Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.18--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteLinks",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteLinks",
      "short" : "Pupillenweite (links) (20018)",
      "definition" : "Pupillenweite (links) bei Aufnahme in die Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20018--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion",
      "short" : "Pupillenreaktion (10033)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10033--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionRechts",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionRechts",
      "short" : "Pupillenreaktion (rechts) (19)",
      "definition" : "Pupillenreaktion (rechts) bei Aufnahme in der Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.19--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionLinks",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionLinks",
      "short" : "Pupillenreaktion (links) (20019)",
      "definition" : "Pupillenreaktion (links) bei Aufnahme in der Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20019--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur",
      "short" : "Körperkerntemperatur (20)",
      "definition" : "Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur.Korperkerntemperatur",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur.Korperkerntemperatur",
      "short" : "Körperkerntemperatur (20050)",
      "definition" : "Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20050--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores",
      "short" : "Scores (20207)",
      "definition" : "Gruppe von Scores in der Notfallmedizin\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20207--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs",
      "short" : "Glasgow Coma Scale (GCS) (10007)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10007--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsAugenoffnen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsAugenoffnen",
      "short" : "GCS Augenöffnen (13)",
      "definition" : "Initialer Parameter \"Augenöffnen\" der GCS bei Aufnahme des Patienten in die Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.13--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsVerbaleAntwort",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsVerbaleAntwort",
      "short" : "GCS verbale Antwort (14)",
      "definition" : "Initialer Parameter \"verbale Antwort\" der GCS bei Aufnahme des Patienten in die Notaufnahme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.14--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsMotorischeAntwort",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsMotorischeAntwort",
      "short" : "GCS motorische Antwort (16)",
      "definition" : "Initialer Parameter \"motorische Antwort\" der GCS bei Aufnahme des Patienten in die Notfallaufnahnme\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.16--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsSumme",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsSumme",
      "short" : "GCS Summe (17)",
      "definition" : "Summe der GCS bei Aufnahme des Patienten\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.17--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.ModifiedRankinSkalaScore",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.ModifiedRankinSkalaScore",
      "short" : "modified Rankin Skala Score (114)",
      "definition" : "Die Rankin Skala ist eine einfache Ordinalskala, die die funktionelle Einschränkung eines Patienten beschreibt, vor einer Akuterkrankung aber auch als Outcome nach z.B. Rehabilitation. Sie reicht von 0 bis 5 Punkten bei Aufnahme im Krankenhaus. \n\n- Keine Symptome, kann alle gewohnten Aufgaben und Aktivitäten verrichten (0\nPunkte) - Keine wesentliche Funktionseinschränkung trotz Symptomen, kann alle gewohnten Aufgaben und Aktivitäten verrichten (1 Punkt) - Geringgradige Funktionseinschränkung, nicht alle früheren Aktivitäten möglich, aber unabhängig im täglichen Leben (2 Punkte) - Mäßiggradige Funktionseinschränkung, bedarf einiger Unterstützung, ist aber ohne Hilfe gehfähig (3 Punkte) -\nMittelschwere Funktionseinschränkung, Hilfe zum Gehen und für eigene körperliche Bedürfnisse nötig (4 Punkte) - Schwere Funktionseinschränkung, bettlägrig, inkontinent, kontinuierliche Pflege notwendig (5 Punkte)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.114--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung",
      "short" : "Schmerzmessung (20815)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20815--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung.NumerischenRatingSkala",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung.NumerischenRatingSkala",
      "short" : "Numerischen Rating Skala (21)",
      "definition" : "Schmerzmessung mit der Numerischen Rating Skala von 0 (kein Schmerz) bis 10 (maximal vorstellbarer Schmerz)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik",
      "short" : "Diagnostik (10011)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10011--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik",
      "short" : "Bildgebende Diagnostik (20720)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20720--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie",
      "short" : "Magnetresonanztomographie (20727)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20727--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie.Untersuchungsregion",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie.Untersuchungsregion",
      "short" : "Untersuchungsregion (20726)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20726--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen",
      "short" : "Röntgen (20728)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20728--20231120000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen.Untersuchungsregion",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen.Untersuchungsregion",
      "short" : "Untersuchungsregion (20729)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20729--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe",
      "short" : "Abgeleitete Informationen über Diagnostik zur Weitergabe (21762)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21762--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.MikrobiologieAngefordert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.MikrobiologieAngefordert",
      "short" : "Mikrobiologie angefordert (21764)",
      "definition" : "Wurde ein Mikrobiologische Untersuchung angefordert?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21764--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.BgaAngefordert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.BgaAngefordert",
      "short" : "BGA angefordert (29264)",
      "definition" : "Wurde eine BGA angefordert?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29264--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.EkgAngefordert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.EkgAngefordert",
      "short" : "EKG angefordert (29265)",
      "definition" : "Wurde ein 12-Kanal-EKG angefordert?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29265--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.SonographieAngefordert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.SonographieAngefordert",
      "short" : "Sonographie angefordert (29266)",
      "definition" : "Wurde eine Sonographie angefordert?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29266--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxAngefordert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxAngefordert",
      "short" : "Röntgenthorax angefordert (29267)",
      "definition" : "Wurde ein Röntgenthorax angefordert?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29267--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxDurchgefuhrt",
      "short" : "Röntgen-Thorax durchgeführt (21964)",
      "definition" : "Wurde ein Röntgen-Thorax durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21964--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenbeckenDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenbeckenDurchgefuhrt",
      "short" : "Röntgen-Becken durchgeführt (21966)",
      "definition" : "Wurde ein Röntgen-Becken durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21966--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenwirbelsauleDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenwirbelsauleDurchgefuhrt",
      "short" : "Röntgen-Wirbelsäule durchgeführt (21968)",
      "definition" : "Wurde ein Röntgen der Wirbelsäule durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21968--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtKopfDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtKopfDurchgefuhrt",
      "short" : "CT Kopf durchgeführt (21972)",
      "definition" : "Wurde ein selektives Kopf-CT durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21972--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtHwsDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtHwsDurchgefuhrt",
      "short" : "CT HWS durchgeführt (21974)",
      "definition" : "Wurde ein selektives CT der Halswirbelsäule durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21974--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtThoraxDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtThoraxDurchgefuhrt",
      "short" : "CT Thorax durchgeführt (21976)",
      "definition" : "Wurde ein CT des Thorax durchgeführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21976--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtAbdomenDurchgefuhrt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtAbdomenDurchgefuhrt",
      "short" : "CT Abdomen durchgeführt (21978)",
      "definition" : "Wurde ein selektives CT des Abdomens durchgführt?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21978--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "boolean"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtBzwMrBzwDsangiographie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtBzwMrBzwDsangiographie",
      "short" : "CT- bzw. MR- bzw. DS-Angiographie (22056)",
      "definition" : "Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.22056--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik",
      "short" : "Wildcard: Diagnostik (29601)",
      "definition" : "Wildcard für Diagnostische Befunde und Beobachtungen\n\nMehr Informationen finden sich im zugehörigen Datensatz in diesem Projekt.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29601--20231228213831",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben",
      "short" : "Klinisch relevante Zeitangaben (29608)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.29608--20231228221955",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitpunkt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitpunkt",
      "short" : "Zeitpunkt (29603)",
      "definition" : "Klinisch relevanter Zeitpunkt\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29603--20231228220809",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitraum",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitraum",
      "short" : "Zeitraum (29609)",
      "definition" : "Klinisch relevanter Zeitraum von / (bis)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29609--20231228222054",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Duration"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Code",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Code",
      "short" : "Code (29604)",
      "definition" : "Code der Wildcard-Diagnostilk / Wildcard-Therapie laut Verzeichnis.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29604--20231228220904",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Wert",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Wert",
      "short" : "Wert (29605)",
      "definition" : "Ergebnis der diagnostischen Verrichtung / Ergebnis der Beobachtung laut Verzeichnis.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29605--20231228220950",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.DefinitorischerLink",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.DefinitorischerLink",
      "short" : "Definitorischer Link (29606)",
      "definition" : "Link zur Definition im Verzeichnis der Wildcard-Diagnostilk / Wildcard-Therapie\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29606--20231228221114",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen",
      "short" : "Maßnahmen (22159)",
      "definition" : "Maßnahmen, die in der Notaufnahme an dem Patienten durchgeführt werden\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.22159--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie",
      "short" : "Medikamentöse Therapie (20668)",
      "definition" : "Informationen zur medikamentösen Therapie\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20668--20231120000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie.Medikation",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie.Medikation",
      "short" : "Medikation (30086)",
      "definition" : "(An anderer Stelle im Detail definiert, hier nur referenziert)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.30086--20231228162951",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation",
      "short" : "Isolation (10004)",
      "definition" : "Isolation des Patienten notwendig?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.10004--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.Isolation",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.Isolation",
      "short" : "Isolation (7)",
      "definition" : "Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.7--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.IsolationBegrundung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.IsolationBegrundung",
      "short" : "Isolation Begründung (8)",
      "definition" : "Begründung und Beschreibung der Hintergründe der Patientenisolation\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.8--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie",
      "short" : "Wildcard: Therapie (29610)",
      "definition" : "Wildcard für Therapien und Prozeduren\n\nMehr Informationen finden sich im zugehörigen Datensatz in diesem Projekt.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29610--20231228223048",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben",
      "short" : "Klinisch relevante Zeitangaben (29613)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.29613--20231228224019",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitpunkt",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitpunkt",
      "short" : "Zeitpunkt (29614)",
      "definition" : "Klinisch relevanter Zeitpunkt\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29614--20231228224044",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitraum",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitraum",
      "short" : "Zeitraum (29615)",
      "definition" : "Klinisch relevanter Zeitraum von / (bis)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29615--20231228224044",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "Duration"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.Code",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.Code",
      "short" : "Code (29612)",
      "definition" : "Code der Wildcard-Diagnostilk / Wildcard-Therapie laut Verzeichnis.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29612--20231228223439",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.DefinitorischerLink",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.DefinitorischerLink",
      "short" : "Definitorischer Link (29611)",
      "definition" : "Link zur Definition im Verzeichnis der Wildcard-Diagnostilk / Wildcard-Therapie\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29611--20231228223439",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen",
      "short" : "Abschlussdiagnosen (10018)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10018--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose",
      "short" : "Abschlussdiagnose (10012)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10012--20231120000000",
      "min" : 0,
      "max" : "*",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FreitextAbschlussdiagnose",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FreitextAbschlussdiagnose",
      "short" : "Freitext Abschlussdiagnose (42)",
      "definition" : "Freitext der Abschlussdiagnose\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.42--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "markdown"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10",
      "short" : "ICD-10 (44)",
      "definition" : "ICD10 Code / Primärdiagnose bei mehrfachkodierten ICD-10-Codes\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.44--20231120000000",
      "min" : 1,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10Sekundardiagnose",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10Sekundardiagnose",
      "short" : "ICD-10 Sekundärdiagnose (29508)",
      "definition" : "Bei mehrfachkodierten ICD-10-Codes: Sekundärdiagnose zur ICD-10 Primärdiagnose\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.29508--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Zusatzkennzeichen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Zusatzkennzeichen",
      "short" : "Zusatzkennzeichen (20024)",
      "definition" : "Ambulante Diagnosen, die den ambulanten Abrechnungskriterien unterliegen, können mit Zusatzkennzeichen erweitert werden.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20024--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FuhrendeAbschlussdiagnoseqSequenznummer",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FuhrendeAbschlussdiagnoseqSequenznummer",
      "short" : "Führende Abschlussdiagnose? / Sequenznummer (20023)",
      "definition" : "Ist diese Abschlussdiagnose die Hauptdiagnose?\nEine Abschlussdiagnose muss als führende Diagnose und damit Hauptdiagnose gekennzeichnet werden.\n\nFührende Abschlussdiagnose: Sequenznummer = 1\nWeitere Abschlussdiagnosen: Sequenznummer > 1\n\nID: 2.16.840.1.113883.2.6.60.3.2.2.20023--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Count"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler",
      "short" : "Weiteres Procedere / Therapieempfehlung / Weiterbehandler (10014)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.10014--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler.Procedere",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler.Procedere",
      "short" : "Procedere (46)",
      "definition" : "Freitext für weiteres Procedere / Therapieempfehlung an den Weiterbehandler\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.46--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "markdown"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen",
      "short" : "Administrative Verlegungs-/Entlassungsinformationen (21607)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21607--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypVerlegung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypVerlegung",
      "short" : "Typ Verlegung (20021)",
      "definition" : "Wohin wird der Patient bei Verlegung aus der Notaufnahme/INZ in das angeschlossene Krankenhaus verlegt?\n\nDie Verlegung in externe Häuser wurde vereinfacht, da das Ziel im dortigen Haus unbekannt.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20021--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypEntlassung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypEntlassung",
      "short" : "Typ Entlassung (20022)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.20022--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "CodeableConcept"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktEntscheidungZurVerlegungEntlassung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktEntscheidungZurVerlegungEntlassung",
      "short" : "Zeitpunkt Entscheidung zur Verlegung / Entlassung (20237)",
      "definition" : "Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20237--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegungsEntlassungsfahig",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegungsEntlassungsfahig",
      "short" : "Zeitpunkt Patient verlegungs- / entlassungsfähig (20814)",
      "definition" : "Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei weiterer dokumentationswürdigem Monitoring und Therapie.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.20814--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegtEntlassenNach",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegtEntlassenNach",
      "short" : "Zeitpunkt Patient verlegt / entlassen nach (882)",
      "definition" : "Wann wurde der Patient verlegt oder entlassen?\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.882--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "dateTime"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen",
      "short" : "Dokumentationsinformationen (21743)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21743--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle",
      "short" : "Berechnete Zeitintervalle (21755)",
      "definition" : "Berechnete Zeitintervalle zwischen verschiedenen Prozesszeitpunkten\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21755--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle.ZeitBisZumExport",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle.ZeitBisZumExport",
      "short" : "Zeit bis zum Export (21742)",
      "definition" : "Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21742--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung",
      "short" : "Datenbereitstellung (21739)",
      "definition" : "ID: 2.16.840.1.113883.2.6.60.3.2.9.21739--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "BackboneElement"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.NameDesEdis",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.NameDesEdis",
      "short" : "Name des EDIS (21738)",
      "definition" : "Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system); wenn keine ED-Spezialanwendung verwendet wird, das KIS.\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21738--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    },
    {
      "id" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.VersionDesEdis",
      "path" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.VersionDesEdis",
      "short" : "Version des EDIS (21740)",
      "definition" : "Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS (ggf. KIS)\n\nID: 2.16.840.1.113883.2.6.60.3.2.9.21740--20231120000000",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "string"
      }]
    }]
  }
}

```
