Profile: AKTIN_PR_episodenzusammenfassung_notaufnahmeregister
Parent: Composition
Id: aktin-pr-episodenzusammenfassung-notaufnahmeregister
Title: "Composition (Episodenzusammenfassung Notaufnahmeregister)"
Description: "Informationen zu einer Behandlungsepisode in der Notaufnahme. Zusammenfassung im Rahmen des Notaufnahmeregisters von AKTIN als FHIR Dokument."
* . ^short = "Episodenzusammenfassung Notaufnahmeregister (Composition)"
* . ^definition = """
Episodenzusammenfassung Notaufnahmeregister (Composition). 

Eine Composition ist ein Satz Informationen mit Gesundheitsbezug,
die in einem einzigen logischen Dokument zusammengefasst sind,
das eine einzige zusammenhängende Aussage enthält, seinen
eigenen Kontext etabliert und über eine klinische Bestätigung
hinsichtlich des Urhebers der Aussage verfügt.

Eine Composition definiert zwar die Struktur, enthält jedoch
nicht den Inhalt selbst: Der vollständige Inhalt eines Dokuments
ist vielmehr in einem Bundle enthalten, dessen erste enthaltene
Ressource die Composition ist.
"""

* insert SetFmmandStatusRule (1, draft)

* identifier ^short = "Business Identifier dieser Episodenzusammenfassung Notaufnahmeregister "

* status ^short = "Status der Episodenzusammenfassung Notaufnahmeregister"

* type = http://loinc.org#97663-9 "Emergency medicine Emergency department Discharge summary"
* type ^short = "Type der Composition (\"Episodenzusammenfassung Notaufnahmeregister\")"
* type ^definition = "Gibt an dass diese Composition eine \"Episodenzusammenfassung Notaufnahmeregister\" ist"

* subject only Reference(AKTIN_PR_patient)
* subject 1..1
* subject ^short = "Patient der Episodenzusammenfassung Notaufnahmeregister"
* subject ^definition = "Für die Episodenzusammenfassung Notaufnahmeregister ist \"subject\" immer der Patient."

* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_aufenthalt)
* encounter ^short = "Aufenthalt in der Notaufnahme mit Aufnahmezeitpunkt, Fallnummer, Episodennummer, Typ Verlegung oder Entlassung"

* date ^short = "Datum der Erstellung der Episodenzusammenfassung Notaufnahmeregister"

* author only Reference(Practitioner or PractitionerRole)
  * ^short = "Autor der Episodenzusammenfassung Notaufnahmeregister"
  * ^definition = "Gibt an, wer für die Informationen in der Episodenzusammenfassung Notaufnahmeregister verantwortlich ist, nicht unbedingt, wer sie eingegeben hat."

* title 1..1 MS
* title ^short = "Episodenzusammenfassung Notaufnahmeregister als Abschluss-Dokument"
* title ^definition = "Offizielle, menschenlesbare Bezeichnung für die Zusammensetzung.\r\n\r\nFür dieses Dokument sollte \"Episodenzusammenfassung Notaufnahmeregister\" oder eine gleichwertige Übersetzung verwendet werden."

* attester.mode ^short = "The type of attestation"
* attester.time ^short = "When the composition was attested"
* attester.party ^short = "Who attested the composition"

* section 1.. MS
* section.code MS
* section.text MS
* section.entry MS

* section ^slicing.discriminator[0].type = #pattern
* section ^slicing.discriminator[0].path = "code"
* section ^slicing.ordered = false
* section ^slicing.rules = #open
* section ^short = "Sections für die Episodenzusammenfassung Notaufnahmeregister"
* section ^definition = "Sections für die Episodenzusammenfassung Notaufnahmeregister."

// Zuweisung zur Notaufnahme (10017)
* section contains sectionZuweisung ..1
* section[sectionZuweisung]
  * ^short = "Zuweisung"
  * ^definition = """
    Informationen zur Zuweisung
  """
  * insert SectionCommonRules ( 
      Zuweisung Section, 
      Informationen zur Zuweisung,
      "Zuweisung",
      http://loinc.org#11293-8 "Type of Referral source"
    )
  * entry 0..1
  * entry only Reference(AKTIN_PR_zuweisung)

// Transport (10005)
* section contains sectionTransportmittel ..1
* section[sectionTransportmittel]
  * ^short = "Transportmittel"
  * ^definition = """
    Informationen zum Transportmittel
  """
  * insert SectionCommonRules ( 
      Transportmittel Section, 
      Informationen zum Transportmittel,
      "Transportmittel",
      http://loinc.org#11459-5 "Transport mode EMS system"
    )
  * insert SectionEntrySliceCommonRules(Transportmittel, Transportmittel)
  * insert SectionEntrySliceDefRules (
      Transportmethode,
      0..1,
      Transportmethode,
      Transportmethode,
      AKTIN_PR_transportmittel)
  * insert SectionEntrySliceDefRules (
      MedizinischeBegleitung,
      0..1,
      Medizinische Begleitung,
      Medizinische Begleitung,
      AKTIN_PR_medizinische_begleitung)
  * entry 0..2 MS

// Ersteinschätzung (10029)
* section contains sectionErsteinschatzung ..1
* section[sectionErsteinschatzung]
  * ^short = "Ersteinschätzung"
  * ^definition = """
    Informationen zur Ersteinschätzung
  """
  * insert SectionCommonRules ( 
      Ersteinschätzung Section, 
      Informationen zur Ersteinschätzung,
      "Ersteinschätzung",
      http://loinc.org#11283-9 "Acuity assessment [Function] at First encounter"
    )
  * insert SectionEntrySliceCommonRules(Ersteinschatzung, Ersteinschatzung)
  * insert SectionEntrySliceDefRules (
      Ersteinschatzung,
      0..1,
      Ersteinschätzung,
      Ersteinschätzung,
      AKTIN_PR_ergebnis_der_ersteinschatzung)
  * insert SectionEntrySliceDefRules (
      Manchester,
      0..1,
      Manchester Triage System,
      Manchester Triage System,
      AKTIN_PR_manchester_triage_system)
  * insert SectionEntrySliceDefRules (
      ESITriage,
      0..1,
      ESI Triage,
      ESI Triage,
      AKTIN_PR_esitriage)
  * insert SectionEntrySliceDefRules (
      DirekterArztkontakt,
      0..1,
      Direkter Arztkontakt,
      Direkter Arztkontakt,
      AKTIN_PR_direkter_arztkontakt)

// Notfallanamnese (10030)
* section contains sectionNotfallanamnese ..1
* section[sectionNotfallanamnese]
  * ^short = "Notfallanamnese"
  * ^definition = """
    Notfallanamnese
  """
  * insert SectionCommonRules ( 
      Notfallanamnese Section, 
      Notfallanamnese,
      "Notfallanamnese",
      http://loinc.org#10164-2 "History of Present illness Narrative"
    )
  * text ^short = "Notfallanamnese des Patienten (Datenelement 40)"
  * insert SectionEntrySliceCommonRules(Notfallanamnese, Notfallanamnese)
  * insert SectionEntrySliceDefRules (
      Unfallursache,
      0..1,
      Unfallursache,
      Unfallursache,
      AKTIN_PR_unfallursache)
  * insert SectionEntrySliceDefRules (
      Unfallkinetik,
      0..1,
      Unfallkinetik,
      Unfallkinetik,
      AKTIN_PR_unfallkinetik)
  * insert SectionEntrySliceDefRules (
      Unfallart,
      0..1,
      Unfallart,
      Unfallart,
      AKTIN_PR_unfallart_trauma_register)
  * insert SectionEntrySliceDefRules (
      Fahrzeug,
      0..1,
      Fahrzeug des Verunfallten,
      Fahrzeug des Verunfallten,
      AKTIN_PR_fahrzeug_des_verunfallten)
  * insert SectionEntrySliceDefRules (
      Substanzeinfluss,
      0..1,
      Substanzeinfluss,
      Substanzeinfluss,
      AKTIN_PR_verdacht_auf_alkohol_drogen_medikamenteneinfluss)

// Beschwerden bei Vorstellung (10034), eigener Abschnitt wie im CDA-Leitfaden
* section contains sectionBeschwerden ..1
* section[sectionBeschwerden]
  * ^short = "Beschwerden bei Vorstellung"
  * ^definition = """
    Beschwerden bei Vorstellung
  """
  * insert SectionCommonRules ( 
      Beschwerden bei Vorstellung Section, 
      Beschwerden bei Vorstellung,
      "Beschwerden bei Vorstellung",
      http://loinc.org#46239-0 "Chief complaint+Reason for visit Narrative"
    )
  * text ^short = "Beschwerden bei Vorstellung als Freitext (Datenelement 36)"
  * insert SectionEntrySliceCommonRules(Beschwerden, Beschwerden)
  * insert SectionEntrySliceDefRules (
      Cedis,
      0..1,
      Cedis,
      Cedis,
      AKTIN_PR_beschwerden_bei_vorstellung_cedis)

// Klinische Basisdaten Patient (10016): Allergien (10009)
* section contains sectionAllergien ..1
* section[sectionAllergien]
  * ^short = "Allergien"
  * ^definition = """
    Allergien und Unverträglichkeiten
  """
  * insert SectionCommonRules ( 
      Allergien Section, 
      Allergien und Unverträglichkeiten,
      "Allergien",
      http://loinc.org#48765-2 "Allergies and adverse reactions Document"
    )
  * insert SectionEntrySliceCommonRules(Allergien, Allergien)
  * insert SectionEntrySliceDefRules (
      Allergie,
      0..*,
      Allergie,
      Allergie,
      AKTIN_PR_allergie)
  * insert SectionEntrySliceDefRules (
      Antibiotikaallergie,
      0..1,
      Antibiotikaallergie,
      Antibiotikaallergie,
      AKTIN_PR_antibiotikaallergie)
  * insert SectionEntrySliceDefRules (
      Kontrastmittelallergie,
      0..1,
      Kontrastmittelallergie,
      Kontrastmittelallergie,
      AKTIN_PR_kontrastmittelallergie)

// Klinische Basisdaten Patient (10016): Schwangerschaft (5) und Tetanusschutz (6)
// Ein Abschnitt wie im CDA-Leitfaden („Klinische Basisinformationen“, gleicher Code)
* section contains sectionKlinischeBasisinformationen ..1
* section[sectionKlinischeBasisinformationen]
  * ^short = "Klinische Basisinformationen"
  * ^definition = """
    Klinische Basisinformationen: Schwangerschaftsstatus und Tetanusschutz
  """
  * insert SectionCommonRules ( 
      Klinische Basisinformationen Section, 
      Klinische Basisinformationen,
      "Klinische Basisinformationen",
      http://loinc.org#55752-0 "Clinical information"
    )
  * insert SectionEntrySliceCommonRules(Klinische Basisinformationen, Klinische Basisinformationen)
  * insert SectionEntrySliceDefRules (
      Schwangerschaft,
      0..1,
      Schwangerschaftsstatus,
      Schwangerschaftsstatus,
      AKTIN_PR_schwangerschaftsstatus)
  * insert SectionEntrySliceDefRules (
      Tetanusschutz,
      0..1,
      Tetanusschutz,
      Tetanusschutz,
      AKTIN_PR_tetanusschutz)

// Vitalparameter (10006, wiederholbar je Zeitpunkt) und Scores (20207)
* section contains sectionVitalparameter ..1
* section[sectionVitalparameter]
  * ^short = "Vitalparameter/Scores"
  * ^definition = """
    Vitalparameter und Scores
  """
  * insert SectionCommonRules ( 
      Vitalparameter/Scores Section, 
      Vitalparameter und Scores,
      "Vitalparameter/Scores",
      http://loinc.org#8716-3 "Vital signs"
    )
  * entry MS
  * insert SectionEntrySliceCommonRules(Vitalparameter, Vitalparameter)
  * insert SectionEntrySliceDefRules (
      Atemfrequenz,
      0..*,
      Atemfrequenz,
      Atemfrequenz,
      AKTIN_PR_vitalsigns_atemfrequenz)
  * insert SectionEntrySliceDefRules (
      PulsoximetrischeSauerstoffsaettigung,
      0..*,
      Pulsoximetrische Sauerstoffsättigung,
      Pulsoximetrische Sauerstoffsättigung,
      AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung)
  * insert SectionEntrySliceDefRules (
      Blutdruck,
      0..*,
      Blutdruck,
      Blutdruck,
      AKTIN_PR_vitalsigns_blutdruck)
  * insert SectionEntrySliceDefRules (
      Herzfrequenz,
      0..*,
      Herzfrequenz,
      Herzfrequenz,
      AKTIN_PR_vitalsigns_herzfrequenz)
  * insert SectionEntrySliceDefRules (
      Pulsfrequenz,
      0..*,
      Pulsfrequenz,
      Pulsfrequenz,
      AKTIN_PR_vitalsigns_pulsfrequenz)
  * insert SectionEntrySliceDefRules (
      Pupillenweite,
      0..*,
      Pupillenweite,
      Pupillenweite,
      AKTIN_PR_pupillenweite)
  * insert SectionEntrySliceDefRules (
      Pupillenreaktion,
      0..*,
      Pupillenreaktion,
      Pupillenreaktion,
      AKTIN_PR_pupillenreaktion)
  * insert SectionEntrySliceDefRules (
      Koerperkerntemperatur,
      0..*,
      Körperkerntemperatur,
      Körperkerntemperatur,
      AKTIN_PR_vitalsigns_korperkerntemperatur)
  * insert SectionEntrySliceDefRules (
      GlasgowComaScale,
      0..1,
      Glasgow Coma Scale,
      Glasgow Coma Scale,
      AKTIN_PR_vitalsigns_glasgow_coma_scale)
  * insert SectionEntrySliceDefRules (
      ModifiedRankinScale,
      0..1,
      Modified Rankin Skala,
      Modified Rankin Skala,
      AKTIN_PR_modified_rankin_scale)
  * insert SectionEntrySliceDefRules (
      Schmerz,
      0..1,
      Schmerzmessung,
      Schmerzmessung,
      AKTIN_PR_vitalsigns_schmerz)

// Diagnostik (10011)
* section contains sectionDiagnostik ..1
* section[sectionDiagnostik]
  * ^short = "Diagnostik"
  * ^definition = """
    Angeforderte oder durchgeführte Diagnostik
  """
  * insert SectionCommonRules ( 
      Diagnostik Section, 
      Angeforderte oder durchgeführte Diagnostik,
      "Diagnostik",
      http://loinc.org#30954-2 "Relevant diagnostic tests/laboratory data Narrative"
    )
  * insert SectionEntrySliceCommonRules(Diagnostik, Diagnostik)
  * insert SectionEntrySliceDefRules (
      MRT,
      0..1,
      Magnetresonanztomographie,
      Magnetresonanztomographie,
      AKTIN_PR_mrt)
  * insert SectionEntrySliceDefRules (
      Roentgen,
      0..*,
      Röntgen,
      Röntgen,
      AKTIN_PR_roentgen)
  * insert SectionEntrySliceDefRules (
      Mikrobiologieangefordert,
      0..1,
      Mikrobiologie angefordert,
      Mikrobiologie angefordert,
      AKTIN_PR_mikrobiologie_angefordert)
  * insert SectionEntrySliceDefRules (
      BGAangefordert,
      0..1,
      BGA angefordert,
      BGA angefordert,
      AKTIN_PR_bga_angefordert)
  * insert SectionEntrySliceDefRules (
      EKGangefordert,
      0..1,
      EKG angefordert,
      EKG angefordert,
      AKTIN_PR_ekg_angefordert)
  * insert SectionEntrySliceDefRules (
      Sonographieangefordert,
      0..1,
      Sonographie angefordert,
      Sonographie angefordert,
      AKTIN_PR_sonographie_angefordert)
  * insert SectionEntrySliceDefRules (
      Rontgenthoraxangefordert,
      0..1,
      Röntgenthorax angefordert,
      Röntgenthorax angefordert,
      AKTIN_PR_rontgenthorax_angefordert)
  * insert SectionEntrySliceDefRules (
      RontgenThoraxdurchgefuhrt,
      0..1,
      Röntgen-Thorax durchgeführt,
      Röntgen-Thorax durchgeführt,
      AKTIN_PR_rontgenthorax_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      RontgenBeckendurchgefuhrt,
      0..1,
      Röntgen-Becken durchgeführt,
      Röntgen-Becken durchgeführt,
      AKTIN_PR_rontgenbecken_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      RontgenWirbelsauledurchgefuhrt,
      0..1,
      Röntgen-Wirbelsäule durchgeführt,
      Röntgen-Wirbelsäule durchgeführt,
      AKTIN_PR_rontgenwirbelsaule_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      CTKopfdurchgefuhrt,
      0..1,
      CT Kopf durchgeführt,
      CT Kopf durchgeführt,
      AKTIN_PR_ct_kopf_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      CTHWSdurchgefuhrt,
      0..1,
      CT HWS durchgeführt,
      CT HWS durchgeführt,
      AKTIN_PR_ct_hws_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      CTThoraxdurchgefuhrt,
      0..1,
      CT Thorax durchgeführt,
      CT Thorax durchgeführt,
      AKTIN_PR_ct_thorax_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      CTAbdomendurchgefuhrt,
      0..1,
      CT Abdomen durchgeführt,
      CT Abdomen durchgeführt,
      AKTIN_PR_ct_abdomen_durchgefuhrt)
  * insert SectionEntrySliceDefRules (
      Angiographie,
      0..1,
      CT- bzw. MR- bzw. DS-Angiographie,
      CT- bzw. MR- bzw. DS-Angiographie,
      AKTIN_PR_ct_bzw_mr_bzw_dsangiographie)
  * insert SectionEntrySliceDefRules (
      WildcardDiagnostik,
      0..*,
      Wildcard Diagnostik,
      Wildcard Diagnostik,
      AKTIN_PR_wildcard_diagnostik)
  * insert SectionEntrySliceDefRules (
      WildcardProzedur,
      0..*,
      Wildcard für durchgeführte diagnostische Prozeduren,
      Wildcard für durchgeführte diagnostische Prozeduren ohne eigenes Profil,
      AKTIN_PR_wildcard_therapie)

// Maßnahmen (22159)
* section contains sectionMassnahmen ..1
* section[sectionMassnahmen]
  * ^short = "Maßnahmen"
  * ^definition = """
    Durchgeführte Maßnahmen
  """
  * insert SectionCommonRules ( 
      Maßnahmen Section, 
      Durchgeführte Maßnahmen,
      "Prozeduren und Maßnahmen",
      http://loinc.org#29554-3 "Procedure Narrative"
    )
  * insert SectionEntrySliceCommonRules(Massnahmen, Massnahmen)
  * insert SectionEntrySliceDefRules (
      Isolation,
      0..1,
      Isolation,
      Isolation,
      AKTIN_PR_isolation)
  * insert SectionEntrySliceDefRules (
      WildcardTherapie,
      0..*,
      Wildcard Therapie,
      Wildcard Therapie,
      AKTIN_PR_wildcard_therapie)

// Medikamentöse Therapie (20668)
* section contains sectionPharmakotherapie ..1
* section[sectionPharmakotherapie]
  * ^short = "Medikamentöse Therapie"
  * ^definition = """
    Informationen zur medikamentösen Therapie
  """
  * insert SectionCommonRules ( 
      Medikamentöse Therapie Section, 
      Informationen zur medikamentösen Therapie,
      "Informationen zur medikamentösen Therapie",
      http://loinc.org#87232-5 "Medication administration.brief"
    )
  * entry 1..*
  * entry only Reference(ISiKMedikationsVerabreichung)

// Abschlussdiagnosen (10018)
* section contains sectionAbschlussdiagnosen ..1
* section[sectionAbschlussdiagnosen]
  * ^short = "Abschlussdiagnosen"
  * ^definition = """
    Abschlussdiagnosen
  """
  * insert SectionCommonRules ( 
      Abschlussdiagnosen Section, 
      Abschlussdiagnosen,
      "Abschlussdiagnosen",
      http://loinc.org#11300-1 "ED diagnosis"
    )
  * entry 1..*
  * entry only Reference(AKTIN_PR_abschlussdiagnose)

// Weiteres Procedere / Therapieempfehlung / Weiterbehandler (10014)
* section contains sectionProcedere ..1
* section[sectionProcedere]
  * ^short = "Weiteres Procedere"
  * ^definition = """
    Weiteres Procedere / Therapieempfehlung / Weiterbehandler
  """
  * insert SectionCommonRules ( 
      Weiteres Procedere Section, 
      Weiteres Procedere / Therapieempfehlung / Weiterbehandler,
      "Weiteres Procedere",
      http://loinc.org#18776-5 "Plan of care note"
    )
  * text ^short = "Procedere (Datenelement 46)"
  * entry 0..0

// Administrative Verlegungs-/Entlassungsinformationen (21607): kein eigener Abschnitt.
// Typ Verlegung und Typ Entlassung stehen kodiert und als Text in Encounter.hospitalization.dischargeDisposition des Aufenthalts.

// Verweise auf weitere Dokumentation, im CDA-Leitfaden der Abschnitt „Zusatzmodule“ (gleicher Code)
* section contains sectionZusatzmodule ..1
* section[sectionZusatzmodule]
  * ^short = "Zusatzmodule"
  * ^definition = """
    Verweise auf weitere Dokumentation zur Episode
  """
  * insert SectionCommonRules ( 
      Zusatzmodule Section, 
      Verweise auf weitere Dokumentation zur Episode,
      "Zusatzmodule",
      http://loinc.org#11516-2 "Physician Episode of care medical records"
    )
  * insert SectionEntrySliceCommonRules(Weitere Dokumentation, Weitere Dokumentation)
  * insert SectionEntrySliceDefRules (
      PraeklinischesProtokoll,
      0..*,
      Notfalleinsatzprotokoll des Rettungsdienstes,
      Verweis auf das Notfalleinsatzprotokoll des Rettungsdienstes,
      AKTIN_PR_dokumentverweis_praeklinik)

// Dokumentationsinformationen (21743)
* section contains sectionAddendumDokument ..1
* section[sectionAddendumDokument]
  * ^short = "Addendum Dokumentationsinformationen"
  * ^definition = """
    Addendum Dokumentationsinformationen
  """
  * insert SectionCommonRules ( 
      Addendum Dokumentationsinformationen Section, 
      Addendum Dokumentationsinformationen,
      "Addendum Dokumentationsinformationen",
      http://loinc.org#55107-7 "Addendum Document"
    )
  * insert SectionEntrySliceCommonRules(Dokumentationsinformationen, Dokumentationsinformationen)
  * insert SectionEntrySliceDefRules (
      ZeitpunktEntscheidungzurVerlegungEntlassung,
      0..1,
      Zeitpunkt Entscheidung zur Verlegung / Entlassung,
      Zeitpunkt Entscheidung zur Verlegung / Entlassung,
      AKTIN_PR_zeitpunkt_entscheidung_zur_verlegung_entlassung)
  * insert SectionEntrySliceDefRules (
      ZeitpunktPatientverlegungsentlassungsfahig,
      0..1,
      Zeitpunkt Patient verlegungs- / entlassungsfähig,
      Zeitpunkt Patient verlegungs- / entlassungsfähig,
      AKTIN_PR_zeitpunkt_patient_verlegungs_entlassungsfahig)
  * insert SectionEntrySliceDefRules (
      ZeitpunktPatientverlegtentlassennach,
      0..1,
      Zeitpunkt Patient verlegt / entlassen nach,
      Zeitpunkt Patient verlegt / entlassen nach,
      AKTIN_PR_zeitpunkt_patient_verlegt_entlassen_nach)
  * insert SectionEntrySliceDefRules (
      ZeitbiszumExport,
      0..1,
      Zeit bis zum Export,
      Zeit bis zum Export,
      AKTIN_PR_zeit_bis_zum_export)
  * insert SectionEntrySliceDefRules (
      EDIS,
      0..1,
      EDIS,
      EDIS,
      AKTIN_PR_edis)

