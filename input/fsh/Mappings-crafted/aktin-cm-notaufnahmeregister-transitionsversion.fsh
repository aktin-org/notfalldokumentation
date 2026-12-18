// Generiert: build_cm.py. Mapping des logischen Modells der Transitionsversion auf die Profile.
Instance: aktin-cm-notaufnahmeregister-transitionsversion
InstanceOf: ConceptMap
Usage: #definition
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-notaufnahmeregister-transitionsversion"
* name = "AktinConceptMapNotaufnahmeregisterTransitionsversion"
* title = "AKTIN Mapping Notaufnahmeregister Transitionsversion"
* status = #draft
* experimental = true
* description = """Mapping der Elemente des logischen Modells Notaufnahmeregister Transitionsversion (ART-DECOR-Transaktion 2.16.840.1.113883.2.6.60.3.4.60) auf die Profile und Elemente der Episodenzusammenfassung Notaufnahmeregister.

Alle Elemente der Transaktion haben ein Zielprofil."""

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-patient"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Patient
* group[=].element[=].display = "Patient (10002)"
* group[=].element[=].target[+].code = #Patient
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift
* group[=].element[=].display = "Anschrift (20119)"
* group[=].element[=].target[+].code = #Patient.address
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Patient.Anschrift.Postleitzahl
* group[=].element[=].display = "Postleitzahl (20123)"
* group[=].element[=].target[+].code = #Patient.address.postalCode
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren
* group[=].element[=].display = "Identifikatoren (20187)"
* group[=].element[=].target[+].code = #Patient.identifier
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Patient.Identifikatoren.PatientenId
* group[=].element[=].display = "Patienten ID (3)"
* group[=].element[=].target[+].code = #Patient.identifier:Patientennummer
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-kostentrager"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager
* group[=].element[=].display = "Hauptkostenträger (20096)"
* group[=].element[=].target[+].code = #Coverage
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "Selbstzahler: ISiKVersicherungsverhaeltnisSelbstzahler"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager
* group[=].element[=].display = "Kostenträger (21578)"
* group[=].element[=].target[+].code = #Coverage.payor
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Kostentrager.Name
* group[=].element[=].display = "Name (21579)"
* group[=].element[=].target[+].code = #Coverage.payor.display
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis
* group[=].element[=].display = "Versicherungsverhältnis (21581)"
* group[=].element[=].target[+].code = #Coverage
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Hauptkostentrager.Versicherungsverhaltnis.Identifikation
* group[=].element[=].display = "Identifikation (21582)"
* group[=].element[=].target[+].code = #Coverage.subscriber.identifier.value
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "zusätzlich Patient.identifier:VersichertenId"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-aufenthalt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen
* group[=].element[=].display = "Administrative Aufnahmeinformationen (20099)"
* group[=].element[=].target[+].code = #Encounter
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Aufnahmezeitpunkt
* group[=].element[=].display = "Aufnahmezeitpunkt (58)"
* group[=].element[=].target[+].code = #Encounter.period.start
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Fallnummer
* group[=].element[=].display = "Fallnummer (20094)"
* group[=].element[=].target[+].code = #Encounter.identifier:Aufnahmenummer
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Episodennummer
* group[=].element[=].display = "Episodennummer (20093)"
* group[=].element[=].target[+].code = #Encounter.identifier:Episodennummer
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.ZeitpunktErsterArztkontakt
* group[=].element[=].display = "Zeitpunkt erster Arztkontakt (37)"
* group[=].element[=].target[+].code = #Encounter.participant.period.start
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FuhrendeAbschlussdiagnoseqSequenznummer
* group[=].element[=].display = "Führende Abschlussdiagnose? / Sequenznummer (20023)"
* group[=].element[=].target[+].code = #Encounter.diagnosis.rank
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen
* group[=].element[=].display = "Administrative Verlegungs-/Entlassungsinformationen (21607)"
* group[=].element[=].target[+].code = #Encounter.hospitalization
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypVerlegung
* group[=].element[=].display = "Typ Verlegung (20021)"
* group[=].element[=].target[+].code = #Encounter.hospitalization.dischargeDisposition
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.TypEntlassung
* group[=].element[=].display = "Typ Entlassung (20022)"
* group[=].element[=].target[+].code = #Encounter.hospitalization.dischargeDisposition
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-zuweisung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme
* group[=].element[=].display = "Zuweisung zur Notaufnahme (10017)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme.Zuweisung
* group[=].element[=].display = "Zuweisung (22)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-episodenzusammenfassung-notaufnahmeregister"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport
* group[=].element[=].display = "Transport (10005)"
* group[=].element[=].target[+].code = #Composition.section:sectionTransportmittel
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung
* group[=].element[=].display = "Ersteinschätzung (10029)"
* group[=].element[=].target[+].code = #Composition.section:sectionErsteinschatzung
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese
* group[=].element[=].display = "Notfallanamnese (10030)"
* group[=].element[=].target[+].code = #Composition.section:sectionNotfallanamnese
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung
* group[=].element[=].display = "Beschwerden bei Vorstellung (10034)"
* group[=].element[=].target[+].code = #Composition.section:sectionNotfallanamnese
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungFreitext
* group[=].element[=].display = "Beschwerden bei Vorstellung (Freitext) (36)"
* group[=].element[=].target[+].code = #Composition.section:sectionNotfallanamnese.text
* group[=].element[=].target[=].equivalence = #wider
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.NotfallanamneseDesPatienten
* group[=].element[=].display = "Notfallanamnese des Patienten (40)"
* group[=].element[=].target[+].code = #Composition.section:sectionNotfallanamnese.text
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese
* group[=].element[=].display = "Unfall-Anamnese (20154)"
* group[=].element[=].target[+].code = #Composition.section:sectionNotfallanamnese
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient
* group[=].element[=].display = "Klinische Basisdaten Patient (10016)"
* group[=].element[=].target[+].code = #Composition.section:sectionAllergien
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "mit sectionKlinischeBasisinformationen"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe
* group[=].element[=].display = "Abgeleitete Informationen zur Weitergabe (29219)"
* group[=].element[=].target[+].code = #Composition.section:sectionAllergien
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter
* group[=].element[=].display = "Vitalparameter (10006)"
* group[=].element[=].target[+].code = #Composition.section:sectionVitalparameter
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Zeitpunkt
* group[=].element[=].display = "Zeitpunkt (20366)"
* group[=].element[=].target[+].code = #Composition.section:sectionVitalparameter
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "Observation.effective[x] der einzelnen Vitalparameter"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores
* group[=].element[=].display = "Scores (20207)"
* group[=].element[=].target[+].code = #Composition.section:sectionVitalparameter
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik
* group[=].element[=].display = "Diagnostik (10011)"
* group[=].element[=].target[+].code = #Composition.section:sectionDiagnostik
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik
* group[=].element[=].display = "Bildgebende Diagnostik (20720)"
* group[=].element[=].target[+].code = #Composition.section:sectionDiagnostik
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe
* group[=].element[=].display = "Abgeleitete Informationen über Diagnostik zur Weitergabe (21762)"
* group[=].element[=].target[+].code = #Composition.section:sectionDiagnostik
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen
* group[=].element[=].display = "Maßnahmen (22159)"
* group[=].element[=].target[+].code = #Composition.section:sectionMassnahmen
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie
* group[=].element[=].display = "Medikamentöse Therapie (20668)"
* group[=].element[=].target[+].code = #Composition.section:sectionPharmakotherapie
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.MedikamentoseTherapie.Medikation
* group[=].element[=].display = "Medikation (30086)"
* group[=].element[=].target[+].code = #Composition.section:sectionPharmakotherapie.entry
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "ISiKMedikationsVerabreichung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen
* group[=].element[=].display = "Abschlussdiagnosen (10018)"
* group[=].element[=].target[+].code = #Composition.section:sectionAbschlussdiagnosen
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler
* group[=].element[=].display = "Weiteres Procedere / Therapieempfehlung / Weiterbehandler (10014)"
* group[=].element[=].target[+].code = #Composition.section:sectionProcedere
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.WeiteresProcedereTherapieempfehlungWeiterbehandler.Procedere
* group[=].element[=].display = "Procedere (46)"
* group[=].element[=].target[+].code = #Composition.section:sectionProcedere.text
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen
* group[=].element[=].display = "Dokumentationsinformationen (21743)"
* group[=].element[=].target[+].code = #Composition.section:sectionAddendumDokument
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle
* group[=].element[=].display = "Berechnete Zeitintervalle (21755)"
* group[=].element[=].target[+].code = #Composition.section:sectionAddendumDokument
* group[=].element[=].target[=].equivalence = #relatedto

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-transportmittel"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.Transportmittel
* group[=].element[=].display = "Transportmittel (20139)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-medizinische-begleitung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeAufnahmeinformationen.Transport.MedizinischeBegleitung
* group[=].element[=].display = "Medizinische Begleitung (20140)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ergebnis-der-ersteinschatzung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung
* group[=].element[=].display = "Parameter der Ersteinschätzung (29249)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ErgebnisDerErsteinschatzung
* group[=].element[=].display = "Ergebnis der Ersteinschätzung (21746)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ZeitpunktDerErsteinschatzung
* group[=].element[=].display = "Zeitpunkt der Ersteinschätzung (770)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.VerwendetesErsteinschatzungssystem
* group[=].element[=].display = "verwendetes Ersteinschätzungssystem (804)"
* group[=].element[=].target[+].code = #Observation.method
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "Zielelement zu prüfen"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-manchester-triage-system"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem
* group[=].element[=].display = "Manchester Triage System (21715)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsprasentationsdiagramm
* group[=].element[=].display = "MTS-Präsentationsdiagramm (21074)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Präsentationsdiagramm"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator
* group[=].element[=].display = "MTS-Indikator (22156)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Indikator"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenRot
* group[=].element[=].display = "MTS-Indikatoren ROT (21047)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Indikatoren ROT"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenOrange
* group[=].element[=].display = "MTS-Indikatoren ORANGE (21048)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Indikatoren ORANGE"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGelb
* group[=].element[=].display = "MTS-Indikatoren GELB (21049)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Indikatoren GELB"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGrun
* group[=].element[=].display = "MTS-Indikatoren GRÜN (21050)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "MTS-Indikatoren GRÜN"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-esitriage"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.ParameterDerErsteinschatzung.Esitriage
* group[=].element[=].display = "ESI-Triage (21073)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-beschwerden-bei-vorstellung-cedis"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungCedis
* group[=].element[=].display = "Beschwerden bei Vorstellung (CEDIS) (805)"
* group[=].element[=].target[+].code = #Condition.code
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.BeschwerdenBeiVorstellung.Ereigniseintritt
* group[=].element[=].display = "Ereigniseintritt (20101)"
* group[=].element[=].target[+].code = #Condition.onset[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "Ein unbekannter Ereigniseintritt wird als onsetDateTime ohne Wert mit der Extension data-absent-reason angegeben, entsprechend nullFlavor UNK im CDA."

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallursache"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallursache
* group[=].element[=].display = "Unfallursache (20156)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-fahrzeug-des-verunfallten"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.FahrzeugDesVerunfallten
* group[=].element[=].display = "Fahrzeug des Verunfallten (20278)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallkinetik"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.Unfallkinetik
* group[=].element[=].display = "Unfallkinetik (20280)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-unfallart-trauma-register"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.Unfallanamnese.UnfallartTraumaregister
* group[=].element[=].display = "Unfallart TraumaRegister (21748)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Notfallanamnese.VerdachtAufAlkoholDrogenMedikamenteneinflussq
* group[=].element[=].display = "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (20365)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-allergie"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien
* group[=].element[=].display = "Allergien (10009)"
* group[=].element[=].target[+].code = #AllergyIntolerance
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AllergieBeschreibung
* group[=].element[=].display = "Allergie Beschreibung (35)"
* group[=].element[=].target[+].code = #AllergyIntolerance.code.text
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.Agens
* group[=].element[=].display = "Agens (21593)"
* group[=].element[=].target[+].code = #AllergyIntolerance.code.coding
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-antibiotikaallergie"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Antibiotikaallergie
* group[=].element[=].display = "Antibiotikaallergie (21598)"
* group[=].element[=].target[+].code = #AllergyIntolerance.verificationStatus
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = confirmed, nein = refuted"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-kontrastmittelallergie"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Kontrastmittelallergie
* group[=].element[=].display = "Kontrastmittelallergie (21599)"
* group[=].element[=].target[+].code = #AllergyIntolerance.verificationStatus
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = confirmed, nein = refuted"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-schwangerschaftsstatus"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Schwangerschaft
* group[=].element[=].display = "Schwangerschaft (5)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-tetanusschutz"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.KlinischeBasisdatenPatient.Tetanusschutz
* group[=].element[=].display = "Tetanusschutz (6)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-atemfrequenz"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Atemfrequenz
* group[=].element[=].display = "Atemfrequenz (9)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.PulsoximetrischeSauerstoffsattigung
* group[=].element[=].display = "Pulsoximetrische Sauerstoffsättigung (10)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-blutdruck"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck
* group[=].element[=].display = "Blutdruck (20141)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.SystolischerBlutdruck
* group[=].element[=].display = "Systolischer Blutdruck (11)"
* group[=].element[=].target[+].code = #Observation.component:SystolicBP
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Blutdruck.DiastolischerBlutdruck
* group[=].element[=].display = "Diastolischer Blutdruck (20143)"
* group[=].element[=].target[+].code = #Observation.component:DiastolicBP
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-herzfrequenz"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Herzfrequenz
* group[=].element[=].display = "Herzfrequenz (12)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-pulsfrequenz"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls
* group[=].element[=].display = "Puls (20146)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Puls.Pulsfrequenz
* group[=].element[=].display = "Pulsfrequenz (20282)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenweite"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite
* group[=].element[=].display = "Pupillenweite (10032)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteRechts
* group[=].element[=].display = "Pupillenweite (rechts) (18)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "bodySite = 52378001 (rechts)"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenweite.PupillenweiteLinks
* group[=].element[=].display = "Pupillenweite (links) (20018)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "bodySite = 16089004 (links)"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-pupillenreaktion"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion
* group[=].element[=].display = "Pupillenreaktion (10033)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionRechts
* group[=].element[=].display = "Pupillenreaktion (rechts) (19)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "bodySite = 52378001 (rechts)"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Pupillenreaktion.PupillenreaktionLinks
* group[=].element[=].display = "Pupillenreaktion (links) (20019)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "bodySite = 16089004 (links)"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-korperkerntemperatur"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur
* group[=].element[=].display = "Körperkerntemperatur (20)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Vitalparameter.Korperkerntemperatur.Korperkerntemperatur
* group[=].element[=].display = "Körperkerntemperatur (20050)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-glasgow-coma-scale"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs
* group[=].element[=].display = "Glasgow Coma Scale (GCS) (10007)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsAugenoffnen
* group[=].element[=].display = "GCS Augenöffnen (13)"
* group[=].element[=].target[+].code = #Observation.component:Eye
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsVerbaleAntwort
* group[=].element[=].display = "GCS verbale Antwort (14)"
* group[=].element[=].target[+].code = #Observation.component:Verbal
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsMotorischeAntwort
* group[=].element[=].display = "GCS motorische Antwort (16)"
* group[=].element[=].target[+].code = #Observation.component:Motor
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.GlasgowComaScaleGcs.GcsSumme
* group[=].element[=].display = "GCS Summe (17)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-modified-rankin-scale"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.ModifiedRankinSkalaScore
* group[=].element[=].display = "modified Rankin Skala Score (114)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-vitalsigns-schmerz"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung
* group[=].element[=].display = "Schmerzmessung (20815)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Scores.Schmerzmessung.NumerischenRatingSkala
* group[=].element[=].display = "Numerischen Rating Skala (21)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-mrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie
* group[=].element[=].display = "Magnetresonanztomographie (20727)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie.Untersuchungsregion
* group[=].element[=].display = "Untersuchungsregion (20726)"
* group[=].element[=].target[+].code = #Procedure.bodySite
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-roentgen"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen
* group[=].element[=].display = "Röntgen (20728)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.BildgebendeDiagnostik.Rontgen.Untersuchungsregion
* group[=].element[=].display = "Untersuchungsregion (20729)"
* group[=].element[=].target[+].code = #Procedure.bodySite
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-mikrobiologie-angefordert"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.MikrobiologieAngefordert
* group[=].element[=].display = "Mikrobiologie angefordert (21764)"
* group[=].element[=].target[+].code = #ServiceRequest
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = ServiceRequest vorhanden"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-bga-angefordert"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.BgaAngefordert
* group[=].element[=].display = "BGA angefordert (29264)"
* group[=].element[=].target[+].code = #ServiceRequest
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = ServiceRequest vorhanden"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ekg-angefordert"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.EkgAngefordert
* group[=].element[=].display = "EKG angefordert (29265)"
* group[=].element[=].target[+].code = #ServiceRequest
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = ServiceRequest vorhanden"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-sonographie-angefordert"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.SonographieAngefordert
* group[=].element[=].display = "Sonographie angefordert (29266)"
* group[=].element[=].target[+].code = #ServiceRequest
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = ServiceRequest vorhanden"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-angefordert"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxAngefordert
* group[=].element[=].display = "Röntgenthorax angefordert (29267)"
* group[=].element[=].target[+].code = #ServiceRequest
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = ServiceRequest vorhanden"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenthorax-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxDurchgefuhrt
* group[=].element[=].display = "Röntgen-Thorax durchgeführt (21964)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenbecken-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenbeckenDurchgefuhrt
* group[=].element[=].display = "Röntgen-Becken durchgeführt (21966)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-rontgenwirbelsaule-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenwirbelsauleDurchgefuhrt
* group[=].element[=].display = "Röntgen-Wirbelsäule durchgeführt (21968)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-kopf-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtKopfDurchgefuhrt
* group[=].element[=].display = "CT Kopf durchgeführt (21972)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-hws-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtHwsDurchgefuhrt
* group[=].element[=].display = "CT HWS durchgeführt (21974)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-thorax-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtThoraxDurchgefuhrt
* group[=].element[=].display = "CT Thorax durchgeführt (21976)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-abdomen-durchgefuhrt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtAbdomenDurchgefuhrt
* group[=].element[=].display = "CT Abdomen durchgeführt (21978)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = status completed, nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status); keine Procedure = nicht dokumentiert"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-ct-bzw-mr-bzw-dsangiographie"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtBzwMrBzwDsangiographie
* group[=].element[=].display = "CT- bzw. MR- bzw. DS-Angiographie (22056)"
* group[=].element[=].target[+].code = #Procedure.code
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "Angabe über Procedure.code; nein = status not-done, unbekannt = status unknown (aktin-vs-prozedur-status)"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-isolation"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation
* group[=].element[=].display = "Isolation (10004)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.Isolation
* group[=].element[=].display = "Isolation (7)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "ja = Procedure vorhanden"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.Isolation.IsolationBegrundung
* group[=].element[=].display = "Isolation Begründung (8)"
* group[=].element[=].target[+].code = #Procedure.reasonCode
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-abschlussdiagnose"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose
* group[=].element[=].display = "Abschlussdiagnose (10012)"
* group[=].element[=].target[+].code = #Condition
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.FreitextAbschlussdiagnose
* group[=].element[=].display = "Freitext Abschlussdiagnose (42)"
* group[=].element[=].target[+].code = #Condition.code.text
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10
* group[=].element[=].display = "ICD-10 (44)"
* group[=].element[=].target[+].code = #Condition.code.coding:ICD-10-GM
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Icd10Sekundardiagnose
* group[=].element[=].display = "ICD-10 Sekundärdiagnose (29508)"
* group[=].element[=].target[+].code = #Condition.code.coding:ICD-10-GM
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[=].target[=].comment = "eigene Condition mit extension:related auf die Primärdiagnose"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Abschlussdiagnosen.Abschlussdiagnose.Zusatzkennzeichen
* group[=].element[=].display = "Zusatzkennzeichen (20024)"
* group[=].element[=].target[+].code = #Condition.code.coding:ICD-10-GM.extension:Diagnosesicherheit
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktEntscheidungZurVerlegungEntlassung
* group[=].element[=].display = "Zeitpunkt Entscheidung zur Verlegung / Entlassung (20237)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegungsEntlassungsfahig
* group[=].element[=].display = "Zeitpunkt Patient verlegungs- / entlassungsfähig (20814)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegtEntlassenNach
* group[=].element[=].display = "Zeitpunkt Patient verlegt / entlassen nach (882)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-zeit-bis-zum-export"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.BerechneteZeitintervalle.ZeitBisZumExport
* group[=].element[=].display = "Zeit bis zum Export (21742)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-edis"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung
* group[=].element[=].display = "Datenbereitstellung (21739)"
* group[=].element[=].target[+].code = #Device
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.NameDesEdis
* group[=].element[=].display = "Name des EDIS (21738)"
* group[=].element[=].target[+].code = #Device.deviceName.name
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Dokumentationsinformationen.Datenbereitstellung.VersionDesEdis
* group[=].element[=].display = "Version des EDIS (21740)"
* group[=].element[=].target[+].code = #Device.version.value
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-direkter-arztkontakt"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Ersteinschatzung.DirekterArztkontakt
* group[=].element[=].display = "Direkter Arztkontakt (21559)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-diagnostik"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik
* group[=].element[=].display = "Wildcard: Diagnostik (29601)"
* group[=].element[=].target[+].code = #Observation
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben
* group[=].element[=].display = "Klinisch relevante Zeitangaben (29608)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitpunkt
* group[=].element[=].display = "Zeitpunkt (29603)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "effectiveDateTime"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitraum
* group[=].element[=].display = "Zeitraum (29609)"
* group[=].element[=].target[+].code = #Observation.effective[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "effectivePeriod"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Code
* group[=].element[=].display = "Code (29604)"
* group[=].element[=].target[+].code = #Observation.code
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.Wert
* group[=].element[=].display = "Wert (29605)"
* group[=].element[=].target[+].code = #Observation.value[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Diagnostik.WildcardDiagnostik.DefinitorischerLink
* group[=].element[=].display = "Definitorischer Link (29606)"
* group[=].element[=].target[+].code = #Observation.extension
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "Extension workflow-instantiatesUri"

* group[+].source = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"
* group[=].target = "http://aktin.org/fhir/StructureDefinition/aktin-pr-wildcard-therapie"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie
* group[=].element[=].display = "Wildcard: Therapie (29610)"
* group[=].element[=].target[+].code = #Procedure
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben
* group[=].element[=].display = "Klinisch relevante Zeitangaben (29613)"
* group[=].element[=].target[+].code = #Procedure.performed[x]
* group[=].element[=].target[=].equivalence = #relatedto
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitpunkt
* group[=].element[=].display = "Zeitpunkt (29614)"
* group[=].element[=].target[+].code = #Procedure.performed[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "performedDateTime"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitraum
* group[=].element[=].display = "Zeitraum (29615)"
* group[=].element[=].target[+].code = #Procedure.performed[x]
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[=].target[=].comment = "performedPeriod"
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.Code
* group[=].element[=].display = "Code (29612)"
* group[=].element[=].target[+].code = #Procedure.code
* group[=].element[=].target[=].equivalence = #equivalent
* group[=].element[+].code = #aktin-lm-notaufnahmeregister-transitionsversion.Masnahmen.WildcardTherapie.DefinitorischerLink
* group[=].element[=].display = "Definitorischer Link (29611)"
* group[=].element[=].target[+].code = #Procedure.instantiatesUri
* group[=].element[=].target[=].equivalence = #equivalent
