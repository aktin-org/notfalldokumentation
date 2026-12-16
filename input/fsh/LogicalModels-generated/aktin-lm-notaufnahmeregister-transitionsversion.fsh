// Generiert aus ART-DECOR: Transaktion Notaufnahmeregister Transitionsversion (2.16.840.1.113883.2.6.60.3.4.60, 2026-03-25)
// Datensatz Notfalldokumentation (2.16.840.1.113883.2.6.60.3.1.9), Generator: build_lm.py
Logical: AKTIN_LM_Notaufnahmeregister_Transitionsversion
Parent:  Element
Id:      aktin-lm-notaufnahmeregister-transitionsversion
Title:       "Notaufnahmeregister Transitionsversion 2026 (Logisches Modell)"
Description: """Szenario Registermeldung Transitionsversion (Transaktionsgruppe 2.16.840.1.113883.2.6.60.3.4.61) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60) und Datenelementen aus dem Datensatz **Notfalldokumentation**. Die Meldung an das Notaufnahmeregister entsteht zunächst als Dokument (CDA-Template 1.2.276.0.76.3.1.195.10.93, als FHIR-Dokument die Episodenzusammenfassung Notaufnahmeregister)."""
* insert Meta
* insert Version
* insert Publisher

* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-lm-notaufnahmeregister-transitionsversion"

* Patient 0..1 BackboneElement "Patient (10002)" """Demografische Informationen zum Patienten

ID: 2.16.840.1.113883.2.6.60.3.2.9.10002--20231120000000"""
* Patient.Anschrift 0..1 BackboneElement "Anschrift (20119)" """Adresse des Patienten

ID: 2.16.840.1.113883.2.6.60.3.2.9.20119--20231120000000"""
* Patient.Anschrift.Postleitzahl 1..1 string "Postleitzahl (20123)" """Postleitzahl der Patientenadresse

ID: 2.16.840.1.113883.2.6.60.3.2.9.20123--20231120000000"""
* Patient.Identifikatoren 1..1 BackboneElement "Identifikatoren (20187)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20187--20231228114105"""
* Patient.Identifikatoren.PatientenId 0..1 Identifier "Patienten ID (3)" """Eindeutige organisationsspezifische Patienten-ID, z. B. im KIS des Krankenhauses

ID: 2.16.840.1.113883.2.6.60.3.2.9.3--20231120000000"""
* Hauptkostentrager 0..1 BackboneElement "Hauptkostenträger (20096)" """Kostenträger, der fallbezogen die Kosten übernimmt = Hauptkostenträger

ID: 2.16.840.1.113883.2.6.60.3.2.9.20096--20231120000000"""
* Hauptkostentrager.Kostentrager 0..1 BackboneElement "Kostenträger (21578)" """Versicherungsgesellschaft, Amt oder sonstige Organisation, Selbstzahler, der die Kosten des Falles übernimmt

ID: 2.16.840.1.113883.2.6.60.3.2.9.21578--20231120000000"""
* Hauptkostentrager.Kostentrager.Name 0..1 string "Name (21579)" """Name der Versicherungsgesellschaft

ID: 2.16.840.1.113883.2.6.60.3.2.9.21579--20231120000000"""
* Hauptkostentrager.Versicherungsverhaltnis 0..1 BackboneElement "Versicherungsverhältnis (21581)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21581--20231120000000"""
* Hauptkostentrager.Versicherungsverhaltnis.Identifikation 0..1 Identifier "Identifikation (21582)" """Identifikation des Versicherungsverhältnisses, Versichertennummer

ID: 2.16.840.1.113883.2.6.60.3.2.9.21582--20231120000000"""
* AdministrativeAufnahmeinformationen 0..1 BackboneElement "Administrative Aufnahmeinformationen (20099)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20099--20231120000000"""
* AdministrativeAufnahmeinformationen.Aufnahmezeitpunkt 0..1 dateTime "Aufnahmezeitpunkt (58)" """Datum/Zeit der administrativen Aufnahme im Krankenhaus. Dieser Zeitstempel kann durch den Aufnahmeevent vom KIS automatisch vom geliefert werden

ID: 2.16.840.1.113883.2.6.60.3.2.9.58--20231120000000"""
* AdministrativeAufnahmeinformationen.Fallnummer 0..1 Identifier "Fallnummer (20094)" """Krankenhausinternes Kennzeichen des Behandlungsfalles, vulgo Fallnummer, die zur Zuordnung von Dokumenten zu einem Behandlungsfall innerhalb eines Krankenhauses verwendet wird.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20094--20231120000000"""
* AdministrativeAufnahmeinformationen.Episodennummer 1..1 Identifier "Episodennummer (20093)" """Diese Aufenthalts-Identifikation oder Episodennummer wird bei jedem Kontakt eines Patienten mit einer Notaufnahme neu vergeben. Damit können z.B. bei mehreren ambulanten Kontakten eines Patienten mit einer Notaufnahme, die mit einer ambulanten Fallnummer pro Quartal zusammengefasst werden, die einzelnen Episoden in der Notaufnahme identifiziert werden.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20093--20231120000000"""
* AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme 1..1 BackboneElement "Zuweisung zur Notaufnahme (10017)" """Zuweisung

ID: 2.16.840.1.113883.2.6.60.3.2.9.10017--20231120000000"""
* AdministrativeAufnahmeinformationen.ZuweisungZurNotaufnahme.Zuweisung 1..1 CodeableConcept "Zuweisung (22)" """Art der Zuweisung des Patienten. Von welchem medizinischen Fachpersonal ist der Patient ins Krankenhaus geschickt worden?

ID: 2.16.840.1.113883.2.6.60.3.2.9.22--20231120000000"""
* AdministrativeAufnahmeinformationen.Transport 0..1 BackboneElement "Transport (10005)" """Informationen über den Transport des Patienten in die Notaufnahme mit einem Transportmittel des Gesundheitswesens

ID: 2.16.840.1.113883.2.6.60.3.2.9.10005--20231120000000"""
* AdministrativeAufnahmeinformationen.Transport.Transportmittel 0..1 CodeableConcept "Transportmittel (20139)" """Mit welchem Transportmittel des Gesundheitswesens wird der Patient in die Notaufnahme transportiert

ID: 2.16.840.1.113883.2.6.60.3.2.9.20139--20231120000000"""
* AdministrativeAufnahmeinformationen.Transport.MedizinischeBegleitung 0..1 CodeableConcept "Medizinische Begleitung (20140)" """Mit welcher medizinischen Begleitung war das Transportmittel des Gesundheitswesen besetzt

ID: 2.16.840.1.113883.2.6.60.3.2.9.20140--20231120000000"""
* Ersteinschatzung 0..1 BackboneElement "Ersteinschätzung (10029)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10029--20231120000000"""
* Ersteinschatzung.DirekterArztkontakt 0..1 boolean "Direkter Arztkontakt (21559)" """Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21559--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung 0..1 BackboneElement "Parameter der Ersteinschätzung (29249)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.29249--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ErgebnisDerErsteinschatzung 1..1 CodeableConcept "Ergebnis der Ersteinschätzung (21746)" """Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System

ID: 2.16.840.1.113883.2.6.60.3.2.9.21746--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ZeitpunktDerErsteinschatzung 1..1 dateTime "Zeitpunkt der Ersteinschätzung (770)" """Zeitpunkt der Ersteinschätzung gemäß MTS oder ESI

ID: 2.16.840.1.113883.2.6.60.3.2.9.770--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.VerwendetesErsteinschatzungssystem 1..1 CodeableConcept "verwendetes Ersteinschätzungssystem (804)" """Welches Ersteinschätzungssystem findet Verwendung in der Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.804--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem 0..1 BackboneElement "Manchester Triage System (21715)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21715--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsprasentationsdiagramm 0..1 CodeableConcept "MTS-Präsentationsdiagramm (21074)" """Dokumentation des verwendeten Präsentationsdiagrammes.

ID: 2.16.840.1.113883.2.6.60.3.2.9.21074--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator 0..1 BackboneElement "MTS-Indikator (22156)" """Optional. Pflichtangabe bei der Verwendung von MTS. Angegeben wird der Triage-Gruppe bestimmende Indikator.

ID: 2.16.840.1.113883.2.6.60.3.2.9.22156--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenRot 0..1 CodeableConcept "MTS-Indikatoren ROT (21047)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21047--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenOrange 0..1 CodeableConcept "MTS-Indikatoren ORANGE (21048)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21048--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGelb 0..1 CodeableConcept "MTS-Indikatoren GELB (21049)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21049--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.ManchesterTriageSystem.Mtsindikator.MtsindikatorenGrun 0..1 CodeableConcept "MTS-Indikatoren GRÜN (21050)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21050--20231120000000"""
* Ersteinschatzung.ParameterDerErsteinschatzung.Esitriage 0..1 CodeableConcept "ESI-Triage (21073)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21073--20231120000000"""
* Notfallanamnese 1..1 BackboneElement "Notfallanamnese (10030)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10030--20231120000000"""
* Notfallanamnese.BeschwerdenBeiVorstellung 1..1 BackboneElement "Beschwerden bei Vorstellung (10034)" """Beschwerden, die den Patienten in die Notaufnahme geführt haben aus der Sicht des Patient

Ursprünglich bis 29.09.2017:

Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.

ID: 2.16.840.1.113883.2.6.60.3.2.9.10034--20231120000000"""
* Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungFreitext 1..1 string "Beschwerden bei Vorstellung (Freitext) (36)" """Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.

ID: 2.16.840.1.113883.2.6.60.3.2.9.36--20231120000000"""
* Notfallanamnese.BeschwerdenBeiVorstellung.BeschwerdenBeiVorstellungCedis 0..1 CodeableConcept "Beschwerden bei Vorstellung (CEDIS) (805)" """Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. 
Version CEDIS-PCL Version 5.1

ID: 2.16.840.1.113883.2.6.60.3.2.9.805--20231120000000"""
* Notfallanamnese.BeschwerdenBeiVorstellung.Ereigniseintritt 0..1 dateTime "Ereigniseintritt (20101)" """Genauer Zeitpunkt des Ereigniseintritts bzw. Symptombeginns bei Schlaganfall, Herzinfarkt, Unfall, Reanimation, etc. (minimal Angabe des Datums und der Uhrzeit) – oder – auf der Basis der Angabe einer Symptomdauer ausgerechnetes Datum (minimal Angabe des Datums)

ID: 2.16.840.1.113883.2.6.60.3.2.9.20101--20231120000000"""
* Notfallanamnese.ZeitpunktErsterArztkontakt 1..1 dateTime "Zeitpunkt erster Arztkontakt (37)" """Zeitpunkt des ersten Arztkontaktes in der Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.37--20231120000000"""
* Notfallanamnese.NotfallanamneseDesPatienten 1..1 markdown "Notfallanamnese des Patienten (40)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.40--20231120000000"""
* Notfallanamnese.Unfallanamnese 0..1 BackboneElement "Unfall-Anamnese (20154)" """Spezielle Informationen zur Unfall-Anamnese

ID: 2.16.840.1.113883.2.6.60.3.2.9.20154--20231120000000"""
* Notfallanamnese.Unfallanamnese.Unfallursache 0..1 CodeableConcept "Unfallursache (20156)" """Ursache des Unfalles

ID: 2.16.840.1.113883.2.6.60.3.2.9.20156--20231120000000"""
* Notfallanamnese.Unfallanamnese.FahrzeugDesVerunfallten 0..1 CodeableConcept "Fahrzeug des Verunfallten (20278)" """Welches Fahrzeug hat die verunfallte Person gefahren

ID: 2.16.840.1.113883.2.6.60.3.2.9.20278--20231120000000"""
* Notfallanamnese.Unfallanamnese.Unfallkinetik 0..1 CodeableConcept "Unfallkinetik (20280)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20280--20231120000000"""
* Notfallanamnese.Unfallanamnese.UnfallartTraumaregister 0..1 CodeableConcept "Unfallart TraumaRegister (21748)" """Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation.

ID: 2.16.840.1.113883.2.6.60.3.2.9.21748--20231120000000"""
* Notfallanamnese.VerdachtAufAlkoholDrogenMedikamenteneinflussq 0..1 CodeableConcept "Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (20365)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20365--20231120000000"""
* KlinischeBasisdatenPatient 0..1 BackboneElement "Klinische Basisdaten Patient (10016)" """Klinische Basisdaten zum Patienten

ID: 2.16.840.1.113883.2.6.60.3.2.9.10016--20231120000000"""
* KlinischeBasisdatenPatient.Allergien 0..1 BackboneElement "Allergien (10009)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10009--20231120000000"""
* KlinischeBasisdatenPatient.Allergien.AllergieBeschreibung 1..1 markdown "Allergie Beschreibung (35)" """Freitext für anamnestisch bestehende Unverträglichkeiten / Allergien

ID: 2.16.840.1.113883.2.6.60.3.2.9.35--20231120000000"""
* KlinischeBasisdatenPatient.Allergien.Agens 0..1 CodeableConcept "Agens (21593)" """Substanz oder Stoff, für die eine Allergie/Unverträglichkeit vorliegt

ID: 2.16.840.1.113883.2.6.60.3.2.9.21593--20231120000000"""
* KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe 0..1 BackboneElement "Abgeleitete Informationen zur Weitergabe (29219)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.29219--20231120000000"""
* KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Antibiotikaallergie 0..1 boolean "Antibiotikaallergie (21598)" """Anamnestischer Verdacht oder bestehende Antibiotikaallergie

ID: 2.16.840.1.113883.2.6.60.3.2.9.21598--20231120000000"""
* KlinischeBasisdatenPatient.Allergien.AbgeleiteteInformationenZurWeitergabe.Kontrastmittelallergie 0..1 boolean "Kontrastmittelallergie (21599)" """Anamnestisch bestehende oder Verdacht auf eine Kontrastmittelallergie

ID: 2.16.840.1.113883.2.6.60.3.2.9.21599--20231120000000"""
* KlinischeBasisdatenPatient.Schwangerschaft 0..1 CodeableConcept "Schwangerschaft (5)" """Patient ist schwanger, bzw. die Möglichkeit einer Schwangerschaft kann nicht ausgeschlossen werden.

ID: 2.16.840.1.113883.2.6.60.3.2.9.5--20231120000000"""
* KlinischeBasisdatenPatient.Tetanusschutz 0..1 CodeableConcept "Tetanusschutz (6)" """Status des Tetanusschutz

ID: 2.16.840.1.113883.2.6.60.3.2.9.6--20231120000000"""
* Vitalparameter 1..* BackboneElement "Vitalparameter (10006)" """Gruppe der Vitalparameter

ID: 2.16.840.1.113883.2.6.60.3.2.9.10006--20231120000000"""
* Vitalparameter.Zeitpunkt 1..1 dateTime "Zeitpunkt (20366)" """Zeitpunkt des einzelnen Vitalparameters.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20366--20231120000000"""
* Vitalparameter.Atemfrequenz 0..1 Quantity "Atemfrequenz (9)" """Atemzüge des Patienten pro Minute

ID: 2.16.840.1.113883.2.6.60.3.2.9.9--20231120000000"""
* Vitalparameter.PulsoximetrischeSauerstoffsattigung 0..1 Quantity "Pulsoximetrische Sauerstoffsättigung (10)" """Pulsoximetrisch bestimmte periphere Sauerstoffsättigung des Patienten in Prozent  [%]

ID: 2.16.840.1.113883.2.6.60.3.2.9.10--20231120000000"""
* Vitalparameter.Blutdruck 0..1 BackboneElement "Blutdruck (20141)" """Datenelemente des Blutdrucks

ID: 2.16.840.1.113883.2.6.60.3.2.9.20141--20231120000000"""
* Vitalparameter.Blutdruck.SystolischerBlutdruck 0..1 Quantity "Systolischer Blutdruck (11)" """Systolischer Blutdruck des Patienten in der Notaufnahme [mmHg]

ID: 2.16.840.1.113883.2.6.60.3.2.9.11--20231120000000"""
* Vitalparameter.Blutdruck.DiastolischerBlutdruck 0..1 Quantity "Diastolischer Blutdruck (20143)" """Diastolischer Blutdruckwert

ID: 2.16.840.1.113883.2.6.60.3.2.9.20143--20231120000000"""
* Vitalparameter.Herzfrequenz 0..1 Quantity "Herzfrequenz (12)" """Herzfrequenz des Patienten [Schläge/min] per EKG abgeleitet

ID: 2.16.840.1.113883.2.6.60.3.2.9.12--20231120000000"""
* Vitalparameter.Puls 0..1 BackboneElement "Puls (20146)" """Puls des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen

ID: 2.16.840.1.113883.2.6.60.3.2.9.20146--20231120000000"""
* Vitalparameter.Puls.Pulsfrequenz 0..1 Quantity "Pulsfrequenz (20282)" """Pulsfrequenz des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen

ID: 2.16.840.1.113883.2.6.60.3.2.9.20282--20231120000000"""
* Vitalparameter.Pupillenweite 0..1 BackboneElement "Pupillenweite (10032)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10032--20231120000000"""
* Vitalparameter.Pupillenweite.PupillenweiteRechts 1..1 CodeableConcept "Pupillenweite (rechts) (18)" """Pupillenweite (rechts) bei Aufnahme in die Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.18--20231120000000"""
* Vitalparameter.Pupillenweite.PupillenweiteLinks 1..1 CodeableConcept "Pupillenweite (links) (20018)" """Pupillenweite (links) bei Aufnahme in die Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.20018--20231120000000"""
* Vitalparameter.Pupillenreaktion 0..1 BackboneElement "Pupillenreaktion (10033)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10033--20231120000000"""
* Vitalparameter.Pupillenreaktion.PupillenreaktionRechts 1..1 CodeableConcept "Pupillenreaktion (rechts) (19)" """Pupillenreaktion (rechts) bei Aufnahme in der Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.19--20231120000000"""
* Vitalparameter.Pupillenreaktion.PupillenreaktionLinks 1..1 CodeableConcept "Pupillenreaktion (links) (20019)" """Pupillenreaktion (links) bei Aufnahme in der Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.20019--20231120000000"""
* Vitalparameter.Korperkerntemperatur 0..1 BackboneElement "Körperkerntemperatur (20)" """Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]

ID: 2.16.840.1.113883.2.6.60.3.2.9.20--20231120000000"""
* Vitalparameter.Korperkerntemperatur.Korperkerntemperatur 0..1 Quantity "Körperkerntemperatur (20050)" """Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]

ID: 2.16.840.1.113883.2.6.60.3.2.9.20050--20231120000000"""
* Scores 0..1 BackboneElement "Scores (20207)" """Gruppe von Scores in der Notfallmedizin

ID: 2.16.840.1.113883.2.6.60.3.2.9.20207--20231120000000"""
* Scores.GlasgowComaScaleGcs 0..1 BackboneElement "Glasgow Coma Scale (GCS) (10007)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10007--20231120000000"""
* Scores.GlasgowComaScaleGcs.GcsAugenoffnen 1..1 CodeableConcept "GCS Augenöffnen (13)" """Initialer Parameter "Augenöffnen" der GCS bei Aufnahme des Patienten in die Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.13--20231120000000"""
* Scores.GlasgowComaScaleGcs.GcsVerbaleAntwort 1..1 CodeableConcept "GCS verbale Antwort (14)" """Initialer Parameter "verbale Antwort" der GCS bei Aufnahme des Patienten in die Notaufnahme

ID: 2.16.840.1.113883.2.6.60.3.2.9.14--20231120000000"""
* Scores.GlasgowComaScaleGcs.GcsMotorischeAntwort 1..1 CodeableConcept "GCS motorische Antwort (16)" """Initialer Parameter "motorische Antwort" der GCS bei Aufnahme des Patienten in die Notfallaufnahnme

ID: 2.16.840.1.113883.2.6.60.3.2.9.16--20231120000000"""
* Scores.GlasgowComaScaleGcs.GcsSumme 1..1 CodeableConcept "GCS Summe (17)" """Summe der GCS bei Aufnahme des Patienten

ID: 2.16.840.1.113883.2.6.60.3.2.9.17--20231120000000"""
* Scores.ModifiedRankinSkalaScore 0..1 CodeableConcept "modified Rankin Skala Score (114)" """Die Rankin Skala ist eine einfache Ordinalskala, die die funktionelle Einschränkung eines Patienten beschreibt, vor einer Akuterkrankung aber auch als Outcome nach z.B. Rehabilitation. Sie reicht von 0 bis 5 Punkten bei Aufnahme im Krankenhaus. 

- Keine Symptome, kann alle gewohnten Aufgaben und Aktivitäten verrichten (0
Punkte) - Keine wesentliche Funktionseinschränkung trotz Symptomen, kann alle gewohnten Aufgaben und Aktivitäten verrichten (1 Punkt) - Geringgradige Funktionseinschränkung, nicht alle früheren Aktivitäten möglich, aber unabhängig im täglichen Leben (2 Punkte) - Mäßiggradige Funktionseinschränkung, bedarf einiger Unterstützung, ist aber ohne Hilfe gehfähig (3 Punkte) -
Mittelschwere Funktionseinschränkung, Hilfe zum Gehen und für eigene körperliche Bedürfnisse nötig (4 Punkte) - Schwere Funktionseinschränkung, bettlägrig, inkontinent, kontinuierliche Pflege notwendig (5 Punkte)

ID: 2.16.840.1.113883.2.6.60.3.2.9.114--20231120000000"""
* Scores.Schmerzmessung 0..1 BackboneElement "Schmerzmessung (20815)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20815--20231120000000"""
* Scores.Schmerzmessung.NumerischenRatingSkala 0..1 Quantity "Numerischen Rating Skala (21)" """Schmerzmessung mit der Numerischen Rating Skala von 0 (kein Schmerz) bis 10 (maximal vorstellbarer Schmerz)

ID: 2.16.840.1.113883.2.6.60.3.2.9.21--20231120000000"""
* Diagnostik 0..1 BackboneElement "Diagnostik (10011)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10011--20231120000000"""
* Diagnostik.BildgebendeDiagnostik 0..1 BackboneElement "Bildgebende Diagnostik (20720)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20720--20231120000000"""
* Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie 0..1 BackboneElement "Magnetresonanztomographie (20727)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20727--20231120000000"""
* Diagnostik.BildgebendeDiagnostik.Magnetresonanztomographie.Untersuchungsregion 0..1 CodeableConcept "Untersuchungsregion (20726)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20726--20231120000000"""
* Diagnostik.BildgebendeDiagnostik.Rontgen 0..* BackboneElement "Röntgen (20728)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20728--20231120000000"""
* Diagnostik.BildgebendeDiagnostik.Rontgen.Untersuchungsregion 0..1 CodeableConcept "Untersuchungsregion (20729)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20729--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe 0..1 BackboneElement "Abgeleitete Informationen über Diagnostik zur Weitergabe (21762)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21762--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.MikrobiologieAngefordert 0..1 boolean "Mikrobiologie angefordert (21764)" """Wurde ein Mikrobiologische Untersuchung angefordert?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21764--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.BgaAngefordert 0..1 boolean "BGA angefordert (29264)" """Wurde eine BGA angefordert?

ID: 2.16.840.1.113883.2.6.60.3.2.9.29264--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.EkgAngefordert 0..1 boolean "EKG angefordert (29265)" """Wurde ein 12-Kanal-EKG angefordert?

ID: 2.16.840.1.113883.2.6.60.3.2.9.29265--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.SonographieAngefordert 0..1 boolean "Sonographie angefordert (29266)" """Wurde eine Sonographie angefordert?

ID: 2.16.840.1.113883.2.6.60.3.2.9.29266--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxAngefordert 0..1 boolean "Röntgenthorax angefordert (29267)" """Wurde ein Röntgenthorax angefordert?

ID: 2.16.840.1.113883.2.6.60.3.2.9.29267--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenthoraxDurchgefuhrt 0..1 boolean "Röntgen-Thorax durchgeführt (21964)" """Wurde ein Röntgen-Thorax durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21964--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenbeckenDurchgefuhrt 0..1 boolean "Röntgen-Becken durchgeführt (21966)" """Wurde ein Röntgen-Becken durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21966--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.RontgenwirbelsauleDurchgefuhrt 0..1 boolean "Röntgen-Wirbelsäule durchgeführt (21968)" """Wurde ein Röntgen der Wirbelsäule durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21968--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtKopfDurchgefuhrt 0..1 boolean "CT Kopf durchgeführt (21972)" """Wurde ein selektives Kopf-CT durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21972--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtHwsDurchgefuhrt 0..1 boolean "CT HWS durchgeführt (21974)" """Wurde ein selektives CT der Halswirbelsäule durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21974--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtThoraxDurchgefuhrt 0..1 boolean "CT Thorax durchgeführt (21976)" """Wurde ein CT des Thorax durchgeführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21976--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtAbdomenDurchgefuhrt 0..1 boolean "CT Abdomen durchgeführt (21978)" """Wurde ein selektives CT des Abdomens durchgführt?

ID: 2.16.840.1.113883.2.6.60.3.2.9.21978--20231120000000"""
* Diagnostik.AbgeleiteteInformationenUberDiagnostikZurWeitergabe.CtBzwMrBzwDsangiographie 0..1 CodeableConcept "CT- bzw. MR- bzw. DS-Angiographie (22056)" """Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?

ID: 2.16.840.1.113883.2.6.60.3.2.9.22056--20231120000000"""
* Diagnostik.WildcardDiagnostik 0..* BackboneElement "Wildcard: Diagnostik (29601)" """Wildcard für Diagnostische Befunde und Beobachtungen

Mehr Informationen finden sich im zugehörigen Datensatz in diesem Projekt.

ID: 2.16.840.1.113883.2.6.60.3.2.9.29601--20231228213831"""
* Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben 0..1 BackboneElement "Klinisch relevante Zeitangaben (29608)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.29608--20231228221955"""
* Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitpunkt 0..1 dateTime "Zeitpunkt (29603)" """Klinisch relevanter Zeitpunkt

ID: 2.16.840.1.113883.2.6.60.3.2.9.29603--20231228220809"""
* Diagnostik.WildcardDiagnostik.KlinischRelevanteZeitangaben.Zeitraum 0..1 Duration "Zeitraum (29609)" """Klinisch relevanter Zeitraum von / (bis)

ID: 2.16.840.1.113883.2.6.60.3.2.9.29609--20231228222054"""
* Diagnostik.WildcardDiagnostik.Code 1..1 CodeableConcept "Code (29604)" """Code der Wildcard-Diagnostilk / Wildcard-Therapie laut Verzeichnis.

ID: 2.16.840.1.113883.2.6.60.3.2.9.29604--20231228220904"""
* Diagnostik.WildcardDiagnostik.Wert 1..1 string "Wert (29605)" """Ergebnis der diagnostischen Verrichtung / Ergebnis der Beobachtung laut Verzeichnis.

ID: 2.16.840.1.113883.2.6.60.3.2.9.29605--20231228220950"""
* Diagnostik.WildcardDiagnostik.DefinitorischerLink 1..1 string "Definitorischer Link (29606)" """Link zur Definition im Verzeichnis der Wildcard-Diagnostilk / Wildcard-Therapie

ID: 2.16.840.1.113883.2.6.60.3.2.9.29606--20231228221114"""
* Masnahmen 1..1 BackboneElement "Maßnahmen (22159)" """Maßnahmen, die in der Notaufnahme an dem Patienten durchgeführt werden

ID: 2.16.840.1.113883.2.6.60.3.2.9.22159--20231120000000"""
* Masnahmen.MedikamentoseTherapie 0..* BackboneElement "Medikamentöse Therapie (20668)" """Informationen zur medikamentösen Therapie

ID: 2.16.840.1.113883.2.6.60.3.2.9.20668--20231120000000"""
* Masnahmen.MedikamentoseTherapie.Medikation 0..1 BackboneElement "Medikation (30086)" """(An anderer Stelle im Detail definiert, hier nur referenziert)

ID: 2.16.840.1.113883.2.6.60.3.2.9.30086--20231228162951"""
* Masnahmen.Isolation 0..1 BackboneElement "Isolation (10004)" """Isolation des Patienten notwendig?

ID: 2.16.840.1.113883.2.6.60.3.2.9.10004--20231120000000"""
* Masnahmen.Isolation.Isolation 1..1 CodeableConcept "Isolation (7)" """Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.

ID: 2.16.840.1.113883.2.6.60.3.2.9.7--20231120000000"""
* Masnahmen.Isolation.IsolationBegrundung 1..1 CodeableConcept "Isolation Begründung (8)" """Begründung und Beschreibung der Hintergründe der Patientenisolation

ID: 2.16.840.1.113883.2.6.60.3.2.9.8--20231120000000"""
* Masnahmen.WildcardTherapie 0..* BackboneElement "Wildcard: Therapie (29610)" """Wildcard für Therapien und Prozeduren

Mehr Informationen finden sich im zugehörigen Datensatz in diesem Projekt.

ID: 2.16.840.1.113883.2.6.60.3.2.9.29610--20231228223048"""
* Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben 0..1 BackboneElement "Klinisch relevante Zeitangaben (29613)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.29613--20231228224019"""
* Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitpunkt 1..1 dateTime "Zeitpunkt (29614)" """Klinisch relevanter Zeitpunkt

ID: 2.16.840.1.113883.2.6.60.3.2.9.29614--20231228224044"""
* Masnahmen.WildcardTherapie.KlinischRelevanteZeitangaben.Zeitraum 1..1 Duration "Zeitraum (29615)" """Klinisch relevanter Zeitraum von / (bis)

ID: 2.16.840.1.113883.2.6.60.3.2.9.29615--20231228224044"""
* Masnahmen.WildcardTherapie.Code 1..1 CodeableConcept "Code (29612)" """Code der Wildcard-Diagnostilk / Wildcard-Therapie laut Verzeichnis.

ID: 2.16.840.1.113883.2.6.60.3.2.9.29612--20231228223439"""
* Masnahmen.WildcardTherapie.DefinitorischerLink 1..1 string "Definitorischer Link (29611)" """Link zur Definition im Verzeichnis der Wildcard-Diagnostilk / Wildcard-Therapie

ID: 2.16.840.1.113883.2.6.60.3.2.9.29611--20231228223439"""
* Abschlussdiagnosen 0..1 BackboneElement "Abschlussdiagnosen (10018)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10018--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose 0..* BackboneElement "Abschlussdiagnose (10012)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10012--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose.FreitextAbschlussdiagnose 0..1 markdown "Freitext Abschlussdiagnose (42)" """Freitext der Abschlussdiagnose

ID: 2.16.840.1.113883.2.6.60.3.2.9.42--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose.Icd10 1..1 CodeableConcept "ICD-10 (44)" """ICD10 Code / Primärdiagnose bei mehrfachkodierten ICD-10-Codes

ID: 2.16.840.1.113883.2.6.60.3.2.9.44--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose.Icd10Sekundardiagnose 0..1 CodeableConcept "ICD-10 Sekundärdiagnose (29508)" """Bei mehrfachkodierten ICD-10-Codes: Sekundärdiagnose zur ICD-10 Primärdiagnose

ID: 2.16.840.1.113883.2.6.60.3.2.9.29508--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose.Zusatzkennzeichen 0..1 CodeableConcept "Zusatzkennzeichen (20024)" """Ambulante Diagnosen, die den ambulanten Abrechnungskriterien unterliegen, können mit Zusatzkennzeichen erweitert werden.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20024--20231120000000"""
* Abschlussdiagnosen.Abschlussdiagnose.FuhrendeAbschlussdiagnoseqSequenznummer 0..1 Count "Führende Abschlussdiagnose? / Sequenznummer (20023)" """Ist diese Abschlussdiagnose die Hauptdiagnose?
Eine Abschlussdiagnose muss als führende Diagnose und damit Hauptdiagnose gekennzeichnet werden.

Führende Abschlussdiagnose: Sequenznummer = 1
Weitere Abschlussdiagnosen: Sequenznummer > 1

ID: 2.16.840.1.113883.2.6.60.3.2.2.20023--20231120000000"""
* WeiteresProcedereTherapieempfehlungWeiterbehandler 0..1 BackboneElement "Weiteres Procedere / Therapieempfehlung / Weiterbehandler (10014)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.10014--20231120000000"""
* WeiteresProcedereTherapieempfehlungWeiterbehandler.Procedere 0..1 markdown "Procedere (46)" """Freitext für weiteres Procedere / Therapieempfehlung an den Weiterbehandler

ID: 2.16.840.1.113883.2.6.60.3.2.9.46--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen 0..1 BackboneElement "Administrative Verlegungs-/Entlassungsinformationen (21607)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21607--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen.TypVerlegung 0..1 CodeableConcept "Typ Verlegung (20021)" """Wohin wird der Patient bei Verlegung aus der Notaufnahme/INZ in das angeschlossene Krankenhaus verlegt?

Die Verlegung in externe Häuser wurde vereinfacht, da das Ziel im dortigen Haus unbekannt.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20021--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen.TypEntlassung 0..1 CodeableConcept "Typ Entlassung (20022)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.20022--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen.ZeitpunktEntscheidungZurVerlegungEntlassung 0..1 dateTime "Zeitpunkt Entscheidung zur Verlegung / Entlassung (20237)" """Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20237--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegungsEntlassungsfahig 0..1 dateTime "Zeitpunkt Patient verlegungs- / entlassungsfähig (20814)" """Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei weiterer dokumentationswürdigem Monitoring und Therapie.

ID: 2.16.840.1.113883.2.6.60.3.2.9.20814--20231120000000"""
* AdministrativeVerlegungsentlassungsinformationen.ZeitpunktPatientVerlegtEntlassenNach 0..1 dateTime "Zeitpunkt Patient verlegt / entlassen nach (882)" """Wann wurde der Patient verlegt oder entlassen?

ID: 2.16.840.1.113883.2.6.60.3.2.9.882--20231120000000"""
* Dokumentationsinformationen 0..1 BackboneElement "Dokumentationsinformationen (21743)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21743--20231120000000"""
* Dokumentationsinformationen.BerechneteZeitintervalle 0..1 BackboneElement "Berechnete Zeitintervalle (21755)" """Berechnete Zeitintervalle zwischen verschiedenen Prozesszeitpunkten

ID: 2.16.840.1.113883.2.6.60.3.2.9.21755--20231120000000"""
* Dokumentationsinformationen.BerechneteZeitintervalle.ZeitBisZumExport 0..1 Quantity "Zeit bis zum Export (21742)" """Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben.

ID: 2.16.840.1.113883.2.6.60.3.2.9.21742--20231120000000"""
* Dokumentationsinformationen.Datenbereitstellung 0..1 BackboneElement "Datenbereitstellung (21739)" """ID: 2.16.840.1.113883.2.6.60.3.2.9.21739--20231120000000"""
* Dokumentationsinformationen.Datenbereitstellung.NameDesEdis 0..1 string "Name des EDIS (21738)" """Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system); wenn keine ED-Spezialanwendung verwendet wird, das KIS.

ID: 2.16.840.1.113883.2.6.60.3.2.9.21738--20231120000000"""
* Dokumentationsinformationen.Datenbereitstellung.VersionDesEdis 0..1 string "Version des EDIS (21740)" """Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS (ggf. KIS)

ID: 2.16.840.1.113883.2.6.60.3.2.9.21740--20231120000000"""
