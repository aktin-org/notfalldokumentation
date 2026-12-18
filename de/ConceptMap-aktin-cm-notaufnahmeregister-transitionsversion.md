# AKTIN Mapping Notaufnahmeregister Transitionsversion - AKTIN Notfalldokumentation v2.0.0

## ConceptMap: AKTIN Mapping Notaufnahmeregister Transitionsversion (Experimentell) 



## Resource Content

```json
{
  "resourceType" : "ConceptMap",
  "id" : "aktin-cm-notaufnahmeregister-transitionsversion",
  "url" : "http://aktin.org/fhir/ConceptMap/aktin-cm-notaufnahmeregister-transitionsversion",
  "version" : "2.0.0",
  "name" : "AktinConceptMapNotaufnahmeregisterTransitionsversion",
  "title" : "AKTIN Mapping Notaufnahmeregister Transitionsversion",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-18T15:21:39+00:00",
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
  "description" : "Mapping der Elemente des logischen Modells Notaufnahmeregister Transitionsversion (ART-DECOR-Transaktion 2.16.840.1.113883.2.6.60.3.4.60) auf die Profile und Elemente der Episodenzusammenfassung Notaufnahmeregister.\n\nAlle Elemente der Transaktion haben ein Zielprofil.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "group" : [{
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-patient",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient",
      "display" : "Patient (10002)",
      "target" : [{
        "code" : "Patient",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift",
      "display" : "Anschrift (20119)",
      "target" : [{
        "code" : "Patient.address",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift.Postleitzahl",
      "display" : "Postleitzahl (20123)",
      "target" : [{
        "code" : "Patient.address.postalCode",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren",
      "display" : "Identifikatoren (20187)",
      "target" : [{
        "code" : "Patient.identifier",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren.PatientenId",
      "display" : "Patienten ID (3)",
      "target" : [{
        "code" : "Patient.identifier:Patientennummer",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-kostentrager",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager",
      "display" : "Hauptkostenträger (20096)",
      "target" : [{
        "code" : "Coverage",
        "equivalence" : "relatedto",
        "comment" : "Selbstzahler: ISiKVersicherungsverhaeltnisSelbstzahler"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager",
      "display" : "Kostenträger (21578)",
      "target" : [{
        "code" : "Coverage.payor",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager.Name",
      "display" : "Name (21579)",
      "target" : [{
        "code" : "Coverage.payor.display",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis",
      "display" : "Versicherungsverhältnis (21581)",
      "target" : [{
        "code" : "Coverage",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis.Identifikation",
      "display" : "Identifikation (21582)",
      "target" : [{
        "code" : "Coverage.subscriber.identifier.value",
        "equivalence" : "equivalent",
        "comment" : "zusätzlich Patient.identifier:VersichertenId"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen",
      "display" : "Administrative Aufnahmeinformationen (20099)",
      "target" : [{
        "code" : "Encounter",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Aufnahmezeitpunkt",
      "display" : "Aufnahmezeitpunkt (58)",
      "target" : [{
        "code" : "Encounter.period.start",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Fallnummer",
      "display" : "Fallnummer (20094)",
      "target" : [{
        "code" : "Encounter.identifier:Aufnahmenummer",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Episodennummer",
      "display" : "Episodennummer (20093)",
      "target" : [{
        "code" : "Encounter.identifier:Episodennummer",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.ZeitpunktErsterArztkontakt",
      "display" : "Zeitpunkt erster Arztkontakt (37)",
      "target" : [{
        "code" : "Encounter.participant.period.start",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FuhrendeAbschlussdiagnoseqSequenznummer",
      "display" : "Führende Abschlussdiagnose? / Sequenznummer (20023)",
      "target" : [{
        "code" : "Encounter.diagnosis.rank",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen",
      "display" : "Administrative Verlegungs-/Entlassungsinformationen (21607)",
      "target" : [{
        "code" : "Encounter.hospitalization",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypVerlegung",
      "display" : "Typ Verlegung (20021)",
      "target" : [{
        "code" : "Encounter.hospitalization.dischargeDisposition",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypEntlassung",
      "display" : "Typ Entlassung (20022)",
      "target" : [{
        "code" : "Encounter.hospitalization.dischargeDisposition",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme",
      "display" : "Zuweisung zur Notaufnahme (10017)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme.Zuweisung",
      "display" : "Zuweisung (22)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport",
      "display" : "Transport (10005)",
      "target" : [{
        "code" : "Composition.section:sectionTransportmittel",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung",
      "display" : "Ersteinschätzung (10029)",
      "target" : [{
        "code" : "Composition.section:sectionErsteinschatzung",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese",
      "display" : "Notfallanamnese (10030)",
      "target" : [{
        "code" : "Composition.section:sectionNotfallanamnese",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung",
      "display" : "Beschwerden bei Vorstellung (10034)",
      "target" : [{
        "code" : "Composition.section:sectionNotfallanamnese",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungFreitext",
      "display" : "Beschwerden bei Vorstellung (Freitext) (36)",
      "target" : [{
        "code" : "Composition.section:sectionNotfallanamnese.text",
        "equivalence" : "wider"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.NotfallanamneseDesPatienten",
      "display" : "Notfallanamnese des Patienten (40)",
      "target" : [{
        "code" : "Composition.section:sectionNotfallanamnese.text",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese",
      "display" : "Unfall-Anamnese (20154)",
      "target" : [{
        "code" : "Composition.section:sectionNotfallanamnese",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient",
      "display" : "Klinische Basisdaten Patient (10016)",
      "target" : [{
        "code" : "Composition.section:sectionAllergien",
        "equivalence" : "relatedto",
        "comment" : "mit sectionKlinischeBasisinformationen"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe",
      "display" : "Abgeleitete Informationen zur Weitergabe (29219)",
      "target" : [{
        "code" : "Composition.section:sectionAllergien",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter",
      "display" : "Vitalparameter (10006)",
      "target" : [{
        "code" : "Composition.section:sectionVitalparameter",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Zeitpunkt",
      "display" : "Zeitpunkt (20366)",
      "target" : [{
        "code" : "Composition.section:sectionVitalparameter",
        "equivalence" : "relatedto",
        "comment" : "Observation.effective[x] der einzelnen Vitalparameter"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores",
      "display" : "Scores (20207)",
      "target" : [{
        "code" : "Composition.section:sectionVitalparameter",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik",
      "display" : "Diagnostik (10011)",
      "target" : [{
        "code" : "Composition.section:sectionDiagnostik",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik",
      "display" : "Bildgebende Diagnostik (20720)",
      "target" : [{
        "code" : "Composition.section:sectionDiagnostik",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe",
      "display" : "Abgeleitete Informationen über Diagnostik zur Weitergabe (21762)",
      "target" : [{
        "code" : "Composition.section:sectionDiagnostik",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen",
      "display" : "Maßnahmen (22159)",
      "target" : [{
        "code" : "Composition.section:sectionMassnahmen",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie",
      "display" : "Medikamentöse Therapie (20668)",
      "target" : [{
        "code" : "Composition.section:sectionPharmakotherapie",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie.Medikation",
      "display" : "Medikation (30086)",
      "target" : [{
        "code" : "Composition.section:sectionPharmakotherapie.entry",
        "equivalence" : "relatedto",
        "comment" : "ISiKMedikationsVerabreichung"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen",
      "display" : "Abschlussdiagnosen (10018)",
      "target" : [{
        "code" : "Composition.section:sectionAbschlussdiagnosen",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler",
      "display" : "Weiteres Procedere / Therapieempfehlung / Weiterbehandler (10014)",
      "target" : [{
        "code" : "Composition.section:sectionProcedere",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler.Procedere",
      "display" : "Procedere (46)",
      "target" : [{
        "code" : "Composition.section:sectionProcedere.text",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen",
      "display" : "Dokumentationsinformationen (21743)",
      "target" : [{
        "code" : "Composition.section:sectionAddendumDokument",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle",
      "display" : "Berechnete Zeitintervalle (21755)",
      "target" : [{
        "code" : "Composition.section:sectionAddendumDokument",
        "equivalence" : "relatedto"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.Transportmittel",
      "display" : "Transportmittel (20139)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-medizinische-begleitung",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.MedizinischeBegleitung",
      "display" : "Medizinische Begleitung (20140)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung",
      "display" : "Parameter der Ersteinschätzung (29249)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ErgebnisDerErsteinschatzung",
      "display" : "Ergebnis der Ersteinschätzung (21746)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ZeitpunktDerErsteinschatzung",
      "display" : "Zeitpunkt der Ersteinschätzung (770)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.VerwendetesErsteinschatzungssystem",
      "display" : "verwendetes Ersteinschätzungssystem (804)",
      "target" : [{
        "code" : "Observation.method",
        "equivalence" : "relatedto",
        "comment" : "Zielelement zu prüfen"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem",
      "display" : "Manchester Triage System (21715)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsprasentationsdiagramm",
      "display" : "MTS-Präsentationsdiagramm (21074)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Präsentationsdiagramm"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator",
      "display" : "MTS-Indikator (22156)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Indikator"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenRot",
      "display" : "MTS-Indikatoren ROT (21047)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Indikatoren ROT"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenOrange",
      "display" : "MTS-Indikatoren ORANGE (21048)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Indikatoren ORANGE"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGelb",
      "display" : "MTS-Indikatoren GELB (21049)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Indikatoren GELB"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGrun",
      "display" : "MTS-Indikatoren GRÜN (21050)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto",
        "comment" : "MTS-Indikatoren GRÜN"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-esitriage",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.Esitriage",
      "display" : "ESI-Triage (21073)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungCedis",
      "display" : "Beschwerden bei Vorstellung (CEDIS) (805)",
      "target" : [{
        "code" : "Condition.code",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.Ereigniseintritt",
      "display" : "Ereigniseintritt (20101)",
      "target" : [{
        "code" : "Condition.onset[x]",
        "equivalence" : "equivalent",
        "comment" : "Ein unbekannter Ereigniseintritt wird als onsetDateTime ohne Wert mit der Extension data-absent-reason angegeben, entsprechend nullFlavor UNK im CDA."
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallursache",
      "display" : "Unfallursache (20156)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.FahrzeugDesVerunfallten",
      "display" : "Fahrzeug des Verunfallten (20278)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallkinetik",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallkinetik",
      "display" : "Unfallkinetik (20280)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.UnfallartTraumaregister",
      "display" : "Unfallart TraumaRegister (21748)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.VerdachtAufAlkoholDrogenMedikamenteneinflussq",
      "display" : "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (20365)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-allergie",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien",
      "display" : "Allergien (10009)",
      "target" : [{
        "code" : "AllergyIntolerance",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AllergieBeschreibung",
      "display" : "Allergie Beschreibung (35)",
      "target" : [{
        "code" : "AllergyIntolerance.code.text",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.Agens",
      "display" : "Agens (21593)",
      "target" : [{
        "code" : "AllergyIntolerance.code.coding",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-antibiotikaallergie",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Antibiotikaallergie",
      "display" : "Antibiotikaallergie (21598)",
      "target" : [{
        "code" : "AllergyIntolerance.verificationStatus",
        "equivalence" : "equivalent",
        "comment" : "ja = confirmed, nein = refuted"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-kontrastmittelallergie",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Kontrastmittelallergie",
      "display" : "Kontrastmittelallergie (21599)",
      "target" : [{
        "code" : "AllergyIntolerance.verificationStatus",
        "equivalence" : "equivalent",
        "comment" : "ja = confirmed, nein = refuted"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-schwangerschaftsstatus",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Schwangerschaft",
      "display" : "Schwangerschaft (5)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-tetanusschutz",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Tetanusschutz",
      "display" : "Tetanusschutz (6)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Atemfrequenz",
      "display" : "Atemfrequenz (9)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.PulsoximetrischeSauerstoffsattigung",
      "display" : "Pulsoximetrische Sauerstoffsättigung (10)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck",
      "display" : "Blutdruck (20141)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.SystolischerBlutdruck",
      "display" : "Systolischer Blutdruck (11)",
      "target" : [{
        "code" : "Observation.component:SystolicBP",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.DiastolischerBlutdruck",
      "display" : "Diastolischer Blutdruck (20143)",
      "target" : [{
        "code" : "Observation.component:DiastolicBP",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Herzfrequenz",
      "display" : "Herzfrequenz (12)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsfrequenz",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls",
      "display" : "Puls (20146)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls.Pulsfrequenz",
      "display" : "Pulsfrequenz (20282)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite",
      "display" : "Pupillenweite (10032)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteRechts",
      "display" : "Pupillenweite (rechts) (18)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent",
        "comment" : "bodySite = 52378001 (rechts)"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteLinks",
      "display" : "Pupillenweite (links) (20018)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent",
        "comment" : "bodySite = 16089004 (links)"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion",
      "display" : "Pupillenreaktion (10033)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionRechts",
      "display" : "Pupillenreaktion (rechts) (19)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent",
        "comment" : "bodySite = 52378001 (rechts)"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionLinks",
      "display" : "Pupillenreaktion (links) (20019)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent",
        "comment" : "bodySite = 16089004 (links)"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur",
      "display" : "Körperkerntemperatur (20)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur.Korperkerntemperatur",
      "display" : "Körperkerntemperatur (20050)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs",
      "display" : "Glasgow Coma Scale (GCS) (10007)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsAugenoffnen",
      "display" : "GCS Augenöffnen (13)",
      "target" : [{
        "code" : "Observation.component:Eye",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsVerbaleAntwort",
      "display" : "GCS verbale Antwort (14)",
      "target" : [{
        "code" : "Observation.component:Verbal",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsMotorischeAntwort",
      "display" : "GCS motorische Antwort (16)",
      "target" : [{
        "code" : "Observation.component:Motor",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsSumme",
      "display" : "GCS Summe (17)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-modified-rankin-scale",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.ModifiedRankinSkalaScore",
      "display" : "modified Rankin Skala Score (114)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung",
      "display" : "Schmerzmessung (20815)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung.NumerischenRatingSkala",
      "display" : "Numerischen Rating Skala (21)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-mrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie",
      "display" : "Magnetresonanztomographie (20727)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie.Untersuchungsregion",
      "display" : "Untersuchungsregion (20726)",
      "target" : [{
        "code" : "Procedure.bodySite",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-roentgen",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen",
      "display" : "Röntgen (20728)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen.Untersuchungsregion",
      "display" : "Untersuchungsregion (20729)",
      "target" : [{
        "code" : "Procedure.bodySite",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-mikrobiologie-angefordert",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.MikrobiologieAngefordert",
      "display" : "Mikrobiologie angefordert (21764)",
      "target" : [{
        "code" : "ServiceRequest",
        "equivalence" : "equivalent",
        "comment" : "ja = ServiceRequest vorhanden"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-bga-angefordert",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.BgaAngefordert",
      "display" : "BGA angefordert (29264)",
      "target" : [{
        "code" : "ServiceRequest",
        "equivalence" : "equivalent",
        "comment" : "ja = ServiceRequest vorhanden"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ekg-angefordert",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.EkgAngefordert",
      "display" : "EKG angefordert (29265)",
      "target" : [{
        "code" : "ServiceRequest",
        "equivalence" : "equivalent",
        "comment" : "ja = ServiceRequest vorhanden"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-sonographie-angefordert",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.SonographieAngefordert",
      "display" : "Sonographie angefordert (29266)",
      "target" : [{
        "code" : "ServiceRequest",
        "equivalence" : "equivalent",
        "comment" : "ja = ServiceRequest vorhanden"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-angefordert",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxAngefordert",
      "display" : "Röntgenthorax angefordert (29267)",
      "target" : [{
        "code" : "ServiceRequest",
        "equivalence" : "equivalent",
        "comment" : "ja = ServiceRequest vorhanden"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxDurchgefuhrt",
      "display" : "Röntgen-Thorax durchgeführt (21964)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenbecken-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenbeckenDurchgefuhrt",
      "display" : "Röntgen-Becken durchgeführt (21966)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenwirbelsauleDurchgefuhrt",
      "display" : "Röntgen-Wirbelsäule durchgeführt (21968)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtKopfDurchgefuhrt",
      "display" : "CT Kopf durchgeführt (21972)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-hws-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtHwsDurchgefuhrt",
      "display" : "CT HWS durchgeführt (21974)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-thorax-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtThoraxDurchgefuhrt",
      "display" : "CT Thorax durchgeführt (21976)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-abdomen-durchgefuhrt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtAbdomenDurchgefuhrt",
      "display" : "CT Abdomen durchgeführt (21978)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtBzwMrBzwDsangiographie",
      "display" : "CT- bzw. MR- bzw. DS-Angiographie (22056)",
      "target" : [{
        "code" : "Procedure.code",
        "equivalence" : "equivalent",
        "comment" : "Angabe über Procedure.code; nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status)"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation",
      "display" : "Isolation (10004)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.Isolation",
      "display" : "Isolation (7)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "equivalent",
        "comment" : "ja = Procedure vorhanden"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.IsolationBegrundung",
      "display" : "Isolation Begründung (8)",
      "target" : [{
        "code" : "Procedure.reasonCode",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose",
      "display" : "Abschlussdiagnose (10012)",
      "target" : [{
        "code" : "Condition",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FreitextAbschlussdiagnose",
      "display" : "Freitext Abschlussdiagnose (42)",
      "target" : [{
        "code" : "Condition.code.text",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10",
      "display" : "ICD-10 (44)",
      "target" : [{
        "code" : "Condition.code.coding:ICD-10-GM",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10Sekundardiagnose",
      "display" : "ICD-10 Sekundärdiagnose (29508)",
      "target" : [{
        "code" : "Condition.code.coding:ICD-10-GM",
        "equivalence" : "relatedto",
        "comment" : "eigene Condition mit extension:related auf die Primärdiagnose"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Zusatzkennzeichen",
      "display" : "Zusatzkennzeichen (20024)",
      "target" : [{
        "code" : "Condition.code.coding:ICD-10-GM.extension:Diagnosesicherheit",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktEntscheidungZurVerlegungEntlassung",
      "display" : "Zeitpunkt Entscheidung zur Verlegung / Entlassung (20237)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegungsEntlassungsfahig",
      "display" : "Zeitpunkt Patient verlegungs- / entlassungsfähig (20814)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegtEntlassenNach",
      "display" : "Zeitpunkt Patient verlegt / entlassen nach (882)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeit-bis-zum-export",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle.ZeitBisZumExport",
      "display" : "Zeit bis zum Export (21742)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-edis",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung",
      "display" : "Datenbereitstellung (21739)",
      "target" : [{
        "code" : "Device",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.NameDesEdis",
      "display" : "Name des EDIS (21738)",
      "target" : [{
        "code" : "Device.deviceName.name",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.VersionDesEdis",
      "display" : "Version des EDIS (21740)",
      "target" : [{
        "code" : "Device.version.value",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-direkter-arztkontakt",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.DirekterArztkontakt",
      "display" : "Direkter Arztkontakt (21559)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-diagnostik",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik",
      "display" : "Wildcard: Diagnostik (29601)",
      "target" : [{
        "code" : "Observation",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben",
      "display" : "Klinisch relevante Zeitangaben (29608)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitpunkt",
      "display" : "Zeitpunkt (29603)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent",
        "comment" : "effectiveDateTime"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitraum",
      "display" : "Zeitraum (29609)",
      "target" : [{
        "code" : "Observation.effective[x]",
        "equivalence" : "equivalent",
        "comment" : "effectivePeriod"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Code",
      "display" : "Code (29604)",
      "target" : [{
        "code" : "Observation.code",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Wert",
      "display" : "Wert (29605)",
      "target" : [{
        "code" : "Observation.value[x]",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.DefinitorischerLink",
      "display" : "Definitorischer Link (29606)",
      "target" : [{
        "code" : "Observation.extension",
        "equivalence" : "equivalent",
        "comment" : "Extension workflow-instantiatesUri"
      }]
    }]
  },
  {
    "source" : "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion",
    "target" : "http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie",
    "element" : [{
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie",
      "display" : "Wildcard: Therapie (29610)",
      "target" : [{
        "code" : "Procedure",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben",
      "display" : "Klinisch relevante Zeitangaben (29613)",
      "target" : [{
        "code" : "Procedure.performed[x]",
        "equivalence" : "relatedto"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitpunkt",
      "display" : "Zeitpunkt (29614)",
      "target" : [{
        "code" : "Procedure.performed[x]",
        "equivalence" : "equivalent",
        "comment" : "performedDateTime"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitraum",
      "display" : "Zeitraum (29615)",
      "target" : [{
        "code" : "Procedure.performed[x]",
        "equivalence" : "equivalent",
        "comment" : "performedPeriod"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.Code",
      "display" : "Code (29612)",
      "target" : [{
        "code" : "Procedure.code",
        "equivalence" : "equivalent"
      }]
    },
    {
      "code" : "aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.DefinitorischerLink",
      "display" : "Definitorischer Link (29611)",
      "target" : [{
        "code" : "Procedure.instantiatesUri",
        "equivalence" : "equivalent"
      }]
    }]
  }]
}

```
