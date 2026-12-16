// Entwurf Präklinik Priorität 1. Die Abschnitte umfassen vorerst nur die Profile der Priorität 1.
Profile: AKTIN_PR_prae_episodenzusammenfassung
Parent: Composition
Id: aktin-pr-prae-episodenzusammenfassung
Title: "Composition (Präklinische Episodenzusammenfassung)"
Description: "Klinisch relevante Angaben aus einem Notfalleinsatz des Rettungsdienstes als FHIR-Dokument. Die präklinische Episodenzusammenfassung ist das Ergebnis der Transformation einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll. Sie umfasst vorerst die Elemente der Priorität 1."
* . ^short = "Präklinische Episodenzusammenfassung (Composition)"
* . ^comment = "Abschnittscodes: generische LOINC-Codes, wo der Inhalt auch in der Episodenzusammenfassung der Notaufnahme oder im Hospital Discharge Report vorkommt (8716-3, 29545-1, 87232-5), sonst Codes der NEMSIS-Familie in LOINC (67796-3, 67666-8). Erstbefund und Abschlussbefund stehen in denselben Abschnitten und unterscheiden sich durch die Kategorie Befundzeitpunkt an der Observation."
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* identifier MS
* status MS
* type = $LOINC#67796-3 "EMS patient care report - version 3 Document NEMSIS"
* type ^short = "Rettungsdienstprotokoll (LOINC 67796-3, EMS patient care report)"
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_prae_einsatz)
* encounter ^short = "Notfalleinsatz des Rettungsdienstes"
* date MS
* author MS
* author only Reference(Practitioner or PractitionerRole or AKTIN_PR_prae_standort)
* author ^short = "Dokumentierende Person (Datenelement 5036) oder Standort des dokumentierenden Rettungsmittels (Projekt-ID, Datenelement 5004)"
* author ^comment = "Die Projekt-ID ist ein Pflichtfeld des Protokolls. Der Standort lässt sich deshalb immer als Autor angeben. Die dokumentierende Person ist optional."
* title 1..1 MS
* section 1.. MS
* section.code MS
* section.text MS
* section.entry MS
* section ^slicing.discriminator[0].type = #pattern
* section ^slicing.discriminator[0].path = "code"
* section ^slicing.ordered = false
* section ^slicing.rules = #open

// Messwerte und Scores des Erstbefunds und des Abschlussbefunds, dazu das Alter
* section contains sectionVitalparameter ..1
* section[sectionVitalparameter]
  * insert SectionCommonRules ( 
      Vitalparameter und Scores Section, 
      Vitalparameter und Scores,
      "Vitalparameter und Scores",
      http://loinc.org#8716-3 "Vital signs"
    )
  * ^comment = "Das Alter (Datenelement 5052) steht in diesem Abschnitt, weil die Observation in einem Dokument von der Composition aus erreichbar sein muss."
  * entry MS
  * entry only Reference(AKTIN_PR_vitalsigns_atemfrequenz or AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung or AKTIN_PR_vitalsigns_blutdruck or AKTIN_PR_vitalsigns_herzfrequenz or AKTIN_PR_vitalsigns_korperkerntemperatur or AKTIN_PR_vitalsigns_glasgow_coma_scale or AKTIN_PR_vitalsigns_schmerz or AKTIN_PR_prae_blutzucker or AKTIN_PR_prae_etco2 or AKTIN_PR_prae_spo2_raumluft or AKTIN_PR_prae_rekapillarisierungszeit or AKTIN_PR_prae_schmerz_tolerabel or AKTIN_PR_prae_qsofa or AKTIN_PR_prae_news2 or AKTIN_PR_prae_alter)

// Kodierte Befunde des Erstbefunds und des Abschlussbefunds
* section contains sectionBefunde ..1
* section[sectionBefunde]
  * insert SectionCommonRules ( 
      Befunde Section, 
      Befunde,
      "Befunde",
      http://loinc.org#29545-1 "Physical findings note"
    )
  * entry MS
  * entry only Reference(AKTIN_PR_prae_bewusstseinslage or AKTIN_PR_prae_neurologische_auffaelligkeit or AKTIN_PR_pupillenweite or AKTIN_PR_pupillenreaktion or AKTIN_PR_prae_pupillensymmetrie or AKTIN_PR_prae_pupillenform or AKTIN_PR_prae_extremitaetenbewegung or AKTIN_PR_prae_ekg_befund or AKTIN_PR_prae_herzrhythmus or AKTIN_PR_prae_atmung or AKTIN_PR_prae_hautbefund or AKTIN_PR_prae_psychischer_zustand)

// Verdachtsdiagnosen
* section contains sectionVerdachtsdiagnosen ..1
* section[sectionVerdachtsdiagnosen]
  * insert SectionCommonRules ( 
      Verdachtsdiagnosen Section, 
      Verdachtsdiagnosen,
      "Verdachtsdiagnosen",
      http://loinc.org#67666-8 "EMS situation Narrative NEMSIS"
    )
  * entry MS
  * entry only Reference(AKTIN_PR_prae_verdachtsdiagnose)

// Medikamenten- und Infusionsgaben im Einsatz und Vorbehandlung
* section contains sectionMedikation ..1
* section[sectionMedikation]
  * insert SectionCommonRules ( 
      Medikation Section, 
      Medikation,
      "Medikation",
      http://loinc.org#87232-5 "Medication administration.brief"
    )
  * ^comment = "Gaben im Einsatz und Vorbehandlung stehen vorerst im selben Abschnitt. Ob die Vorbehandlung einen eigenen Abschnitt bekommt, ist offen."
  * entry MS
  * entry only Reference(AKTIN_PR_prae_medikationsgabe or AKTIN_PR_prae_vorbehandlung)

// Hinweise der Transformation. Der Abschnitt entsteht nur, wenn kein anderer Abschnitt entsteht.
* section contains sectionHinweise ..1
* section[sectionHinweise]
  * insert SectionCommonRules ( 
      Hinweise Section, 
      Hinweise,
      "Hinweise",
      http://loinc.org#48767-8 "Annotation comment [Interpretation] Narrative"
    )
  * ^comment = "Enthält die QuestionnaireResponse keine Angaben für einen der anderen Abschnitte, trägt das Dokument nur diesen Abschnitt. Sein Text sagt, dass keine Angaben vorliegen. Er hat keine Einträge."
  * entry ..0
