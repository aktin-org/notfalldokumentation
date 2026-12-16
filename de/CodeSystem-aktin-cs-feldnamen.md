# Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (Code System) - AKTIN Notfalldokumentation v2.0.0

## CodeSystem: Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (Code System) 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "aktin-cs-feldnamen",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablecodesystem"]
  },
  "language" : "de-DE",
  "url" : "http://aktin.org/fhir/CodeSystem/aktin-cs-feldnamen",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113883.2.6.60.9.5.1"
  }],
  "version" : "2.0.0",
  "name" : "AKTIN_CS_feldnamen",
  "title" : "Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (Code System)",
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
  "description" : "Kodesystem mit den Kapitel- und Feldnamen (Spalte „Kapitel-/Feldname“) des Datensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 als Kodes.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DEU"
    }]
  }],
  "copyright" : "Inhalte aus der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).",
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 283,
  "concept" : [{
    "code" : "Strukturdaten",
    "display" : "Strukturdaten"
  },
  {
    "code" : "Protokolltyp",
    "display" : "Protokolltyp (NA/RD)"
  },
  {
    "code" : "Standortkennung",
    "display" : "Standort Rettungsmittel (AGS)"
  },
  {
    "code" : "ProjektID",
    "display" : "Projekt-ID"
  },
  {
    "code" : "Leitstelle",
    "display" : "Heimatleitstelle"
  },
  {
    "code" : "Softwarekennung",
    "display" : "Dokumentationssoftware und Version"
  },
  {
    "code" : "EinsatzNr",
    "display" : "Einsatznummer"
  },
  {
    "code" : "PatNr",
    "display" : "Patientennummer"
  },
  {
    "code" : "AuftrNr",
    "display" : "Auftragsnummer"
  },
  {
    "code" : "RettungstechnischeDaten",
    "display" : "Rettungstechnische Daten"
  },
  {
    "code" : "Primaerschluessel",
    "display" : "Primärschlüssel (Auftragsnummer Leitstelle)"
  },
  {
    "code" : "EinsatzArt",
    "display" : "Einsatzart"
  },
  {
    "code" : "Gemeindeschluessel",
    "display" : "Gemeindeschlüssel Einsatzort"
  },
  {
    "code" : "Postleitzahl",
    "display" : "Postleitzahl Einsatzort"
  },
  {
    "code" : "GeoEinsatzort",
    "display" : "Geokoordinaten Einsatzort"
  },
  {
    "code" : "EinsatzortTyp",
    "display" : "Art des Einsatzortes"
  },
  {
    "code" : "RDTransport",
    "display" : "Transportierendes Rettungsmittel"
  },
  {
    "code" : "AerztlBegleit",
    "display" : "Ärztliche Transportbegleitung"
  },
  {
    "code" : "NotarztNachgefordert",
    "display" : "Notarzt nachgefordert"
  },
  {
    "code" : "TNANachgefordert",
    "display" : "Telenotarzt nachgefordert"
  },
  {
    "code" : "KeinTranspMitPat",
    "display" : "Kein Transport trotz Patientenkontakt"
  },
  {
    "code" : "KeinTranspOhnePat",
    "display" : "Kein Transport ohne Patientenkontakt"
  },
  {
    "code" : "DokRM",
    "display" : "Dokumentierendes Rettungsmittel"
  },
  {
    "code" : "BeteilRM",
    "display" : "Beteiligte Rettungsmittel"
  },
  {
    "code" : "AerztlQualifikation",
    "display" : "Ärztliche Qualifikation"
  },
  {
    "code" : "StatusPersonal",
    "display" : "Qualifikation Personal"
  },
  {
    "code" : "EinsatzOrtName",
    "display" : "Einsatzort (Ort)"
  },
  {
    "code" : "EinsatzStrasseName",
    "display" : "Einsatzort (Straße)"
  },
  {
    "code" : "KollapsBeobachtet",
    "display" : "Kollaps beobachtet"
  },
  {
    "code" : "AnkunftVorRettungsdienst",
    "display" : "Notarzt vor Rettungsdienst eingetroffen"
  },
  {
    "code" : "NotarztName",
    "display" : "Name Notärztin oder Notarzt"
  },
  {
    "code" : "AssistenzName",
    "display" : "Name Assistenz"
  },
  {
    "code" : "TeamName",
    "display" : "Weitere Teammitglieder"
  },
  {
    "code" : "RufnameFahrzeug",
    "display" : "Funkrufname Fahrzeug"
  },
  {
    "code" : "FehleinsatzGrund",
    "display" : "Grund Fehleinsatz"
  },
  {
    "code" : "Dokumentierend",
    "display" : "Dokumentierende Person"
  },
  {
    "code" : "ZeitenEinsatzablauf",
    "display" : "Zeiten Einsatzablauf"
  },
  {
    "code" : "Einsatzdatum",
    "display" : "Einsatzdatum"
  },
  {
    "code" : "SymptombeginnVor24h",
    "display" : "Symptombeginn länger als 24 h"
  },
  {
    "code" : "Symptombeginn",
    "display" : "Zeitpunkt Symptombeginn"
  },
  {
    "code" : "SymptombeginnGesichert",
    "display" : "Symptombeginn gesichert oder geschätzt"
  },
  {
    "code" : "ZeitNotfallmeldung",
    "display" : "Eingang Notruf"
  },
  {
    "code" : "ZeitAlarm",
    "display" : "Alarmierung"
  },
  {
    "code" : "ZeitAusruecken",
    "display" : "Ausrücken (Status 3)"
  },
  {
    "code" : "ZeitAnkunftEinsatzort",
    "display" : "Ankunft Einsatzort (Status 4)"
  },
  {
    "code" : "ZeitAnkunftPatientPatientenkontakt",
    "display" : "Ankunft beim Patienten"
  },
  {
    "code" : "ZeitTransportbeginn",
    "display" : "Transportbeginn (Status 7)"
  },
  {
    "code" : "ZeitEintreffenTransportziel",
    "display" : "Ankunft Transportziel (Status 8)"
  },
  {
    "code" : "ZeitUebergabePatient",
    "display" : "Patientenübergabe"
  },
  {
    "code" : "ZeitEinsatzende",
    "display" : "Einsatzende"
  },
  {
    "code" : "Patientendaten",
    "display" : "Patientendaten"
  },
  {
    "code" : "Alter",
    "display" : "Alter"
  },
  {
    "code" : "ValiditaetAlter",
    "display" : "Alter gesichert oder geschätzt"
  },
  {
    "code" : "Geschlecht",
    "display" : "Geschlecht"
  },
  {
    "code" : "PatName",
    "display" : "Nachname"
  },
  {
    "code" : "PatPseudonym",
    "display" : "Pseudonym verwendet"
  },
  {
    "code" : "PatVorname",
    "display" : "Vorname"
  },
  {
    "code" : "PatGebDat",
    "display" : "Geburtsdatum"
  },
  {
    "code" : "GebDatGeschaetzt",
    "display" : "Geburtsdatum geschätzt"
  },
  {
    "code" : "Strasse",
    "display" : "Wohnadresse Straße"
  },
  {
    "code" : "Plz",
    "display" : "Wohnadresse Postleitzahl"
  },
  {
    "code" : "Ort",
    "display" : "Wohnadresse Ort"
  },
  {
    "code" : "Kasse",
    "display" : "Krankenkasse"
  },
  {
    "code" : "KasseNr",
    "display" : "Kassennummer"
  },
  {
    "code" : "VersNr",
    "display" : "Versichertennummer"
  },
  {
    "code" : "Notfallgeschehen",
    "display" : "Notfallgeschehen und Anamnese"
  },
  {
    "code" : "BMIunter40",
    "display" : "BMI unter 40"
  },
  {
    "code" : "Versorgungssituation",
    "display" : "Versorgungssituation vor dem Notfall"
  },
  {
    "code" : "AntikoagulanzienVorEreignis",
    "display" : "Antikoagulation vor dem Notfall"
  },
  {
    "code" : "Ersthelfermassnahmen",
    "display" : "Ersthelfermaßnahmen"
  },
  {
    "code" : "Dialysepflichtigkeit",
    "display" : "Dialysepflicht"
  },
  {
    "code" : "Infektiositaet",
    "display" : "Bekannte Infektiosität"
  },
  {
    "code" : "VitalProblem",
    "display" : "Vitale Probleme (cABCDE)"
  },
  {
    "code" : "ErsteMesswerteUndBefunde",
    "display" : "Erste Messwerte und Befunde"
  },
  {
    "code" : "Bewusstsein1",
    "display" : "Bewusstseinslage"
  },
  {
    "code" : "GlasgowComaScale1",
    "display" : "GCS"
  },
  {
    "code" : "NeurologischeAuffaelligkeiten1",
    "display" : "Neurologische Auffälligkeiten"
  },
  {
    "code" : "SystolischerBlutdruck1",
    "display" : "Blutdruck systolisch"
  },
  {
    "code" : "EKGBefund1",
    "display" : "EKG-Befund"
  },
  {
    "code" : "Herzfrequenz1",
    "display" : "Herzfrequenz"
  },
  {
    "code" : "Atemfrequenz1",
    "display" : "Atemfrequenz"
  },
  {
    "code" : "Sauerstoffsaettigung1",
    "display" : "Sauerstoffsättigung (SpO₂)"
  },
  {
    "code" : "Rekapillarisierungszeit",
    "display" : "Rekapillarisierungszeit"
  },
  {
    "code" : "Schmerzempfinden1",
    "display" : "Schmerz (NRS)"
  },
  {
    "code" : "Schmerzerleben",
    "display" : "Schmerz tolerabel"
  },
  {
    "code" : "Blutzuckerwert1",
    "display" : "Blutzucker"
  },
  {
    "code" : "BlutzuckerEinheit",
    "display" : "Einheit Blutzucker"
  },
  {
    "code" : "Temperatur",
    "display" : "Körpertemperatur"
  },
  {
    "code" : "Atmung1",
    "display" : "Atmung (klinisch)"
  },
  {
    "code" : "Hautbefunde",
    "display" : "Hautbefund"
  },
  {
    "code" : "Psyche1",
    "display" : "Psychischer Zustand"
  },
  {
    "code" : "Pupillenweite1",
    "display" : "Pupillenweite"
  },
  {
    "code" : "Lichtreaktion1",
    "display" : "Lichtreaktion"
  },
  {
    "code" : "EtCO2Wert1",
    "display" : "etCO₂ unter Beatmung"
  },
  {
    "code" : "ZeitErsteWerte",
    "display" : "Zeitpunkt Erstbefund"
  },
  {
    "code" : "GCSAugenOeffnen1",
    "display" : "GCS Augenöffnen"
  },
  {
    "code" : "GCSVerbaleReaktion1",
    "display" : "GCS verbale Reaktion"
  },
  {
    "code" : "GCSMotorischArmRechts1",
    "display" : "GCS Motorik Arm rechts"
  },
  {
    "code" : "GCSMotorischArmLinks1",
    "display" : "GCS Motorik Arm links"
  },
  {
    "code" : "GCSMotorischBeinRechts1",
    "display" : "GCS Motorik Bein rechts"
  },
  {
    "code" : "GCSMotorischBeinLinks1",
    "display" : "GCS Motorik Bein links"
  },
  {
    "code" : "NeurologischeAuffaelligkeitenSonstige1",
    "display" : "Sonstige neurologische Auffälligkeiten"
  },
  {
    "code" : "ExtremitaetenbewegungArmRechts1",
    "display" : "Kraft Arm rechts"
  },
  {
    "code" : "ExtremitaetenbewegungArmLinks1",
    "display" : "Kraft Arm links"
  },
  {
    "code" : "ExtremitaetenbewegungBeinRechts1",
    "display" : "Kraft Bein rechts"
  },
  {
    "code" : "ExtremitaetenbewegungBeinLinks1",
    "display" : "Kraft Bein links"
  },
  {
    "code" : "PupillenweiteRechts1",
    "display" : "Pupillenweite rechts"
  },
  {
    "code" : "PupillenweiteLinks1",
    "display" : "Pupillenweite links"
  },
  {
    "code" : "LichtreaktionRechts1",
    "display" : "Lichtreaktion rechts"
  },
  {
    "code" : "LichtreaktionLinks1",
    "display" : "Lichtreaktion links"
  },
  {
    "code" : "DiastolischerBlutdruck1",
    "display" : "Blutdruck diastolisch"
  },
  {
    "code" : "SauerstoffsaettigungRaumluft1",
    "display" : "SpO₂ bei Raumluft gemessen"
  },
  {
    "code" : "HerzfrequenzRhythmisch1",
    "display" : "Herzaktion rhythmisch"
  },
  {
    "code" : "qSOFA",
    "display" : "qSOFA-Score"
  },
  {
    "code" : "NEWS2Score",
    "display" : "NEWS2-Score"
  },
  {
    "code" : "ErstbefundeVerlegung",
    "display" : "Erstbefunde Verlegung"
  },
  {
    "code" : "VBeatmung",
    "display" : "Beatmung bei Verlegung"
  },
  {
    "code" : "VBeatmungDetail",
    "display" : "Differenzierte Beatmung (FiO₂ > 0,4)"
  },
  {
    "code" : "KatecholaminPflicht",
    "display" : "Katecholaminpflichtig"
  },
  {
    "code" : "KatecholaminTherapie",
    "display" : "Mehr als ein Katecholamin"
  },
  {
    "code" : "FortlaufendSedierung",
    "display" : "Laufende Sedierung oder Narkose"
  },
  {
    "code" : "VigilanzMinderung",
    "display" : "Vigilanzminderung (GCS < 9)"
  },
  {
    "code" : "InvasivBlutdruck",
    "display" : "Invasive Blutdruckmessung"
  },
  {
    "code" : "SpezDevices",
    "display" : "Spezielle Devices"
  },
  {
    "code" : "AnzahlPerfusor",
    "display" : "Anzahl Perfusoren"
  },
  {
    "code" : "EinschaetzungVerlegungsarzt",
    "display" : "Einschätzung ärztliche Verlegungsbegleitung"
  },
  {
    "code" : "IndikationArztbegleitung",
    "display" : "Indikation Arztbegleitung"
  },
  {
    "code" : "ZDringlichkeit",
    "display" : "Zeitliche Dringlichkeit"
  },
  {
    "code" : "IndikationIT",
    "display" : "Indikation Intensivtransport"
  },
  {
    "code" : "Diagnosen",
    "display" : "Diagnosen"
  },
  {
    "code" : "Diagnose",
    "display" : "Verdachtsdiagnosen"
  },
  {
    "code" : "DiagnoseSonstige_ZNS",
    "display" : "Sonstige Diagnose ZNS"
  },
  {
    "code" : "DiagnoseSonstige_HerzKreislauf",
    "display" : "Sonstige Diagnose Herz-Kreislauf"
  },
  {
    "code" : "DiagnoseSonstige_Atmung",
    "display" : "Sonstige Diagnose Atmung"
  },
  {
    "code" : "DiagnoseSonstige_Abdomen",
    "display" : "Sonstige Diagnose Abdomen"
  },
  {
    "code" : "DiagnoseSonstige_Psychiatrie",
    "display" : "Sonstige Diagnose Psychiatrie"
  },
  {
    "code" : "DiagnoseSonstige_Stoffwechsel",
    "display" : "Sonstige Diagnose Stoffwechsel"
  },
  {
    "code" : "DiagnoseSonstige_Paediatrie",
    "display" : "Sonstige Diagnose Pädiatrie"
  },
  {
    "code" : "DiagnoseSonstige_Gynaekologie",
    "display" : "Sonstige Diagnose Gynäkologie"
  },
  {
    "code" : "DiagnoseSonstige_Sonstige",
    "display" : "Sonstige Diagnose, übrige"
  },
  {
    "code" : "Heimbeatmung",
    "display" : "Heimbeatmung"
  },
  {
    "code" : "Heimsauerstoff",
    "display" : "Heimsauerstoff"
  },
  {
    "code" : "Erstdiagnosen",
    "display" : "Erstdiagnosen (Freitext)"
  },
  {
    "code" : "VerletzungenDetails",
    "display" : "Verletzungen im Detail"
  },
  {
    "code" : "Verletzungsmuster",
    "display" : "Verletzungsmuster"
  },
  {
    "code" : "Unfallursache",
    "display" : "Unfallursache"
  },
  {
    "code" : "Unfallmechanismus",
    "display" : "Unfallmechanismus"
  },
  {
    "code" : "Unfallhergang",
    "display" : "Unfallhergang"
  },
  {
    "code" : "HelmPat",
    "display" : "Helm getragen"
  },
  {
    "code" : "Penetrierend",
    "display" : "Penetrierende Verletzung"
  },
  {
    "code" : "Instabil",
    "display" : "Instabile Verletzung"
  },
  {
    "code" : "SensomotorDefizit",
    "display" : "Sensomotorisches Defizit"
  },
  {
    "code" : "Amputation",
    "display" : "Amputation"
  },
  {
    "code" : "Unfallhergang2",
    "display" : "Unfallart (Zusatz)"
  },
  {
    "code" : "VerletzungenSonstige",
    "display" : "Sonstige Verletzung"
  },
  {
    "code" : "GewaltSonstige",
    "display" : "Sonstige Gewalteinwirkung"
  },
  {
    "code" : "Scores",
    "display" : "Scores"
  },
  {
    "code" : "NACAScore",
    "display" : "NACA-Score"
  },
  {
    "code" : "MNACAScore",
    "display" : "M-NACA-Score (berechnet)"
  },
  {
    "code" : "RDMassnahmen",
    "display" : "Rettungsdienstliche Maßnahmen"
  },
  {
    "code" : "Airway",
    "display" : "Atemwegsmaßnahmen"
  },
  {
    "code" : "Atemunterst",
    "display" : "Atemunterstützung und Beatmung"
  },
  {
    "code" : "CirculationZugang",
    "display" : "Gefäßzugang"
  },
  {
    "code" : "SpezMassn",
    "display" : "Spezielle Maßnahmen"
  },
  {
    "code" : "EKG12Kanal",
    "display" : "12-Kanal-EKG"
  },
  {
    "code" : "Medizintechnik",
    "display" : "Medizintechnik"
  },
  {
    "code" : "LagTrans",
    "display" : "Lagerung und Rettungstechnik"
  },
  {
    "code" : "DurchfHeilkundlMassn",
    "display" : "Eigenverantwortliche heilkundliche Maßnahmen"
  },
  {
    "code" : "Behandlungspfad",
    "display" : "Behandlungspfad"
  },
  {
    "code" : "Airway2",
    "display" : "Atemwegsmaßnahmen (Detail)"
  },
  {
    "code" : "EndotrachealGroesse",
    "display" : "Tubusgröße"
  },
  {
    "code" : "SauerstoffgabeLiterMin",
    "display" : "Sauerstoff (l/min)"
  },
  {
    "code" : "IntubationVersuchAnzahl",
    "display" : "Anzahl Intubationsversuche"
  },
  {
    "code" : "CirculationZugang2",
    "display" : "Vorhandene Zugänge"
  },
  {
    "code" : "ZugangArt",
    "display" : "Art Gefäßzugang"
  },
  {
    "code" : "ZugangArtSonstige",
    "display" : "Art Gefäßzugang, sonstige"
  },
  {
    "code" : "ZugangOrt",
    "display" : "Ort Gefäßzugang"
  },
  {
    "code" : "ZugangOrtSonstige",
    "display" : "Ort Gefäßzugang, sonstiger"
  },
  {
    "code" : "ZugangSeite",
    "display" : "Seite Gefäßzugang"
  },
  {
    "code" : "ZugangGroesse",
    "display" : "Größe Gefäßzugang"
  },
  {
    "code" : "ZugangGroesseSonstige",
    "display" : "Größe Gefäßzugang, sonstige"
  },
  {
    "code" : "ZugangAnzahl",
    "display" : "Anzahl Gefäßzugänge"
  },
  {
    "code" : "ZugangErschwert",
    "display" : "Zugang erschwert"
  },
  {
    "code" : "Beatmung",
    "display" : "Beatmungsform"
  },
  {
    "code" : "BeatmungFiO2",
    "display" : "FiO₂ maximal"
  },
  {
    "code" : "BeatmungAF",
    "display" : "Beatmungsfrequenz maximal"
  },
  {
    "code" : "BeatmungAMV",
    "display" : "Atemminutenvolumen maximal"
  },
  {
    "code" : "BeatmungPEEP",
    "display" : "PEEP maximal"
  },
  {
    "code" : "BeatmungPmax",
    "display" : "Spitzendruck maximal"
  },
  {
    "code" : "DefiArtGeraet",
    "display" : "Art des Defibrillators"
  },
  {
    "code" : "DefiSchockZ1",
    "display" : "Zeitpunkt erster Schock"
  },
  {
    "code" : "DefiSchockAnzahl",
    "display" : "Anzahl Schocks"
  },
  {
    "code" : "DefiSchockEnergie",
    "display" : "Energie maximal"
  },
  {
    "code" : "MassnahmenWeitere",
    "display" : "Weitere Maßnahmen"
  },
  {
    "code" : "MassnahmenLagerungSonstige",
    "display" : "Lagerung, sonstige"
  },
  {
    "code" : "MassnahmenSpritzenpumpenAnzahl",
    "display" : "Anzahl Spritzenpumpen"
  },
  {
    "code" : "MassnahmenSonstige",
    "display" : "Sonstige Maßnahmen"
  },
  {
    "code" : "DurchfHeilkundlMassnText",
    "display" : "Heilkundliche Maßnahmen (Freitext)"
  },
  {
    "code" : "MedikamentoeseTherapie",
    "display" : "Medikamentöse Therapie"
  },
  {
    "code" : "MedikamentengabeEintrag",
    "display" : "Einzelne Medikamentengabe"
  },
  {
    "code" : "InfusionsgabeEintrag",
    "display" : "Einzelne Infusionsgabe"
  },
  {
    "code" : "GefaesszugangEintrag",
    "display" : "Einzelner Gefäßzugang"
  },
  {
    "code" : "Medikamentengabe",
    "display" : "Medikamente"
  },
  {
    "code" : "Infusionsgabe",
    "display" : "Infusionen"
  },
  {
    "code" : "MedikamentengabeDosis",
    "display" : "Dosis"
  },
  {
    "code" : "InfusionsgabeMenge",
    "display" : "Infusionsmenge"
  },
  {
    "code" : "Lysetherapie",
    "display" : "Lysetherapie"
  },
  {
    "code" : "LysetherapieBeginn",
    "display" : "Beginn Lysetherapie"
  },
  {
    "code" : "AbschlussBefundeBT",
    "display" : "Abschlussbefunde bei Transport"
  },
  {
    "code" : "Bewusstsein2",
    "display" : "Bewusstseinslage"
  },
  {
    "code" : "GlasgowComaScale2",
    "display" : "GCS"
  },
  {
    "code" : "NeurologischeAuffaelligkeiten2",
    "display" : "Neurologische Auffälligkeiten"
  },
  {
    "code" : "SystolischerBlutdruck2",
    "display" : "Blutdruck systolisch"
  },
  {
    "code" : "EKGBefund2",
    "display" : "EKG-Befund"
  },
  {
    "code" : "Herzfrequenz2",
    "display" : "Herzfrequenz"
  },
  {
    "code" : "Atemfrequenz2",
    "display" : "Atemfrequenz"
  },
  {
    "code" : "Sauerstoffsaettigung2",
    "display" : "Sauerstoffsättigung (SpO₂)"
  },
  {
    "code" : "Schmerzempfinden2",
    "display" : "Schmerz (NRS)"
  },
  {
    "code" : "Atmung2",
    "display" : "Atmung (klinisch)"
  },
  {
    "code" : "Psyche2",
    "display" : "Psychischer Zustand"
  },
  {
    "code" : "Pupillenweite2",
    "display" : "Pupillenweite"
  },
  {
    "code" : "Lichtreaktion2",
    "display" : "Lichtreaktion"
  },
  {
    "code" : "SoSiTransport",
    "display" : "Sondersignal bei Transport"
  },
  {
    "code" : "OrtPatUeberg",
    "display" : "Übergabeort"
  },
  {
    "code" : "ZeitWerte2",
    "display" : "Zeitpunkt Abschlussbefund"
  },
  {
    "code" : "NeurologieVerlauf",
    "display" : "Neurologischer Verlauf"
  },
  {
    "code" : "GCSWert2",
    "display" : "GCS-Summe"
  },
  {
    "code" : "NeurologischeAuffaelligkeitenSonstige2",
    "display" : "Sonstige neurologische Auffälligkeiten"
  },
  {
    "code" : "ExtremitaetenbewegungArmRechts2",
    "display" : "Kraft Arm rechts"
  },
  {
    "code" : "ExtremitaetenbewegungArmLinks2",
    "display" : "Kraft Arm links"
  },
  {
    "code" : "ExtremitaetenbewegungBeinRechts2",
    "display" : "Kraft Bein rechts"
  },
  {
    "code" : "ExtremitaetenbewegungBeinLinks2",
    "display" : "Kraft Bein links"
  },
  {
    "code" : "PupillenweiteRechts2",
    "display" : "Pupillenweite rechts"
  },
  {
    "code" : "PupillenweiteLinks2",
    "display" : "Pupillenweite links"
  },
  {
    "code" : "LichtreaktionRechts2",
    "display" : "Lichtreaktion rechts"
  },
  {
    "code" : "LichtreaktionLinks2",
    "display" : "Lichtreaktion links"
  },
  {
    "code" : "DiastolischerBlutdruck2",
    "display" : "Blutdruck diastolisch"
  },
  {
    "code" : "SauerstoffsaettigungRaumluft2",
    "display" : "SpO₂ bei Raumluft gemessen"
  },
  {
    "code" : "HerzfrequenzRhythmisch2",
    "display" : "Herzaktion rhythmisch"
  },
  {
    "code" : "OrtPatUebergSonstige",
    "display" : "Übergabeort, sonstiger"
  },
  {
    "code" : "UebergVerzoegert",
    "display" : "Übergabe verzögert"
  },
  {
    "code" : "UebergName",
    "display" : "Übernehmende Person"
  },
  {
    "code" : "Bemerkungen",
    "display" : "Bemerkungen"
  },
  {
    "code" : "AbschlussBefundeBTAV",
    "display" : "Abschlussbefunde bei Transport und ambulanter Versorgung"
  },
  {
    "code" : "Blutzuckerwert2",
    "display" : "Blutzucker (letzter Wert)"
  },
  {
    "code" : "EtCO2Wert2",
    "display" : "etCO₂ (letzter Wert)"
  },
  {
    "code" : "Zielklinik",
    "display" : "Zielklinik"
  },
  {
    "code" : "NummerZK",
    "display" : "Kennung Zielklinik"
  },
  {
    "code" : "AnmeldungPatient",
    "display" : "Voranmeldung erfolgt"
  },
  {
    "code" : "AnmeldungWo",
    "display" : "Voranmeldung bei Ressource"
  },
  {
    "code" : "AnmeldungWoSonstige",
    "display" : "Voranmeldung, sonstige Ressource"
  },
  {
    "code" : "Transportziel",
    "display" : "Transportziel (Freitext)"
  },
  {
    "code" : "EinsatzBesonderheiten",
    "display" : "Einsatzbesonderheiten"
  },
  {
    "code" : "Einsatzbesonderheiten",
    "display" : "Einsatzbesonderheiten"
  },
  {
    "code" : "PreEmergencyStatus",
    "display" : "Zustand vor dem Notfall"
  },
  {
    "code" : "Reanimation",
    "display" : "Reanimation"
  },
  {
    "code" : "Reanimationssituation",
    "display" : "Reanimationssituation"
  },
  {
    "code" : "ReanimationDetails",
    "display" : "Reanimation im Detail"
  },
  {
    "code" : "Reanimationstechnik",
    "display" : "Reanimationstechnik"
  },
  {
    "code" : "URKRSTST",
    "display" : "Vermutete Ursache Kreislaufstillstand"
  },
  {
    "code" : "SPORT",
    "display" : "Zusammenhang mit Sport"
  },
  {
    "code" : "ZEOFR",
    "display" : "Eintreffen First Responder"
  },
  {
    "code" : "ZCKB",
    "display" : "Kollaps beobachtet durch"
  },
  {
    "code" : "ZCHDM",
    "display" : "Herzdruckmassage begonnen durch"
  },
  {
    "code" : "ZCDEFI",
    "display" : "Erste Defibrillation durch"
  },
  {
    "code" : "ZHDM",
    "display" : "Beginn Herzdruckmassage"
  },
  {
    "code" : "ZDEFI1",
    "display" : "Zeitpunkt erste Defibrillation"
  },
  {
    "code" : "ZROSC1",
    "display" : "Zeitpunkt erster ROSC"
  },
  {
    "code" : "ROSC",
    "display" : "ROSC erreicht"
  },
  {
    "code" : "KHAUF",
    "display" : "Zustand bei Klinikaufnahme"
  },
  {
    "code" : "ZTOD",
    "display" : "Ende der Reanimationsmaßnahmen"
  },
  {
    "code" : "ReanimationJa",
    "display" : "Reanimationsverlauf"
  },
  {
    "code" : "ReanimationFeedback",
    "display" : "Feedbacksystem eingesetzt"
  },
  {
    "code" : "ReanimationTelefon",
    "display" : "Telefonreanimation"
  },
  {
    "code" : "ReanimationNein",
    "display" : "Grund keine Reanimation"
  },
  {
    "code" : "ReanimationNeinSonstige",
    "display" : "Grund keine Reanimation, sonstiger"
  },
  {
    "code" : "UrsacheSonstige",
    "display" : "Ursache, sonstige"
  },
  {
    "code" : "KollapsBeobachtetSonstige",
    "display" : "Kollaps beobachtet durch, sonstige"
  },
  {
    "code" : "BeginnHDMSonstige",
    "display" : "Herzdruckmassage begonnen durch, sonstige"
  },
  {
    "code" : "ErsteDefiSonstige",
    "display" : "Erste Defibrillation durch, sonstige"
  },
  {
    "code" : "TodInfo",
    "display" : "Todesumstände"
  },
  {
    "code" : "TodArt",
    "display" : "Todesart"
  },
  {
    "code" : "TodZeit",
    "display" : "Todeszeitpunkt"
  }]
}

```
