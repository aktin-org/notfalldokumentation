// Generiert aus ART-DECOR: Transaktion MIND-Export (2.16.840.1.113883.2.6.60.9.4.14, 2026-11-02)
// Datensatz DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2, Generator: gen_lm71.py
Logical: AKTIN_LM_MIND_Export
Parent:  Element
Id:      aktin-lm-mind-export
Title:       "MIND-Export 7.1 (Logisches Modell)"
Description: """Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) und den 123 Datenelementen der MIND-Sicht aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Im Export ist jedes Feld befüllt, deshalb haben alle Elemente die Mindestkardinalität 1. Medikamente und Infusionen stehen in den Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe."""
* insert Meta
* insert Version
* insert Publisher

* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-lm-mind-export"

* Strukturdaten 1..1 BackboneElement "Strukturdaten (5001)" """Kapitel Strukturdaten

ID: 2.16.840.1.113883.2.6.60.9.2.5001--20260921000000"""
* Strukturdaten.Protokolltyp 1..1 CodeableConcept "Protokolltyp (NA/RD) (5002)" """Typ des verwendeten Protokolls: NA für Notarztdokumentation RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.

ID: 2.16.840.1.113883.2.6.60.9.2.5002--20260921000000"""
* Strukturdaten.Standortkennung 1..1 Identifier "Standort Rettungsmittel (AGS) (5003)" """Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)
Amtlicher Gemeindeschlüssel des Rettungsmittel-Standorts.

ID: 2.16.840.1.113883.2.6.60.9.2.5003--20260921000000"""
* Strukturdaten.ProjektID 1..1 Identifier "Projekt-ID (5004)" """ProjektID
Standortspezifische Nummer, die von einer zentralen Stelle vergeben und verwaltet wird. Standortverantwortliche sind aufgefordert, sich dort um eine ID-Zuteilung zu bemühen.
Einmalig in Stammdaten einzupflegen.

ID: 2.16.840.1.113883.2.6.60.9.2.5004--20260921000000"""
* Strukturdaten.Leitstelle 1..1 string "Heimatleitstelle (5005)" """Landkreiskennung der Heimatleitstelle (z.B. S für Stuttgart, OG für Offenburg)
Für einen Standort immer konstant und sollte automatisiert beim Export zugeordnet werden.
Einmalig in Stammdaten einzupflegen.

ID: 2.16.840.1.113883.2.6.60.9.2.5005--20260921000000"""
* Strukturdaten.Softwarekennung 1..1 string "Dokumentationssoftware und Version (5006)" """Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version
Identifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.

ID: 2.16.840.1.113883.2.6.60.9.2.5006--20260921000000"""
* RettungstechnischeDaten 1..1 BackboneElement "Rettungstechnische Daten (5010)" """Kapitel Rettungstechnische Daten

ID: 2.16.840.1.113883.2.6.60.9.2.5010--20260921000000"""
* RettungstechnischeDaten.Primaerschluessel 1..1 Identifier "Primärschlüssel (Auftragsnummer Leitstelle) (5011)" """eindeutiger Primärschlüssel für alle Fälle pro Jahr; Zeichenlimit 20
Innerhalb eines Leitstellenbereiches darf in einem Kalenderjahr kein Primärschlüssel mehrfach vergeben werden.
Es ist unbedingt darauf zu achten, dass im NA-Protokoll die NA-Auftragsnummer und im RD-Protokoll die RD- Auftragsnummer verwendet wird!
Bei mehreren Patienten in einem Einsatz, soll von der "Heimatleitstelle" für jeden Patienten eine separate Auftragsnummer zugeteilt werden. Diese ist ggf. anzufordern. Dort wo dies leitstellen-/abrechnungsseitig nicht möglich ist, soll der Primärschlüssel im jeweiligen Datensatz durch ein eindeutiges Suffix gekennzeichnet werden (bspw.
Auftragsnummer der Leitstelle ergänzt mit -01 bis -99 oder mit -A bis -Z)

ID: 2.16.840.1.113883.2.6.60.9.2.5011--20260921000000"""
* RettungstechnischeDaten.EinsatzArt 1..1 CodeableConcept "Einsatzart (5012)" """Art des RD-Einsatzes/Notarzteinsatzes Für die Auswahl des zutreffenden Codes ist der Status zum Zeitpunkt der Alarmierung des dokumentierenden Rettungsmittels durch die Leitstelle maßgeblich.
(d.h. in einem NA-Protokoll dürfen unter EinsatzArt nur Ausprägungen mit dem Inhalt "mit (physisch anwesendem) NA" dokumentiert werden, auch wenn der NA nachgefordert wurde und die primäre Alarmierung des RTW ohne NA erfolgte.
Im RD-Protokoll dürfen - sofern bei Alarmierung des RTW (noch) keine Alarmierung eines NA/TNA erfolgt ist - unter EinsatzArt nur Ausprägungen mit dem Inhalt "ohne NA" dokumentiert werden, auch wenn es später zu einer NA- Nachforderung kam.)
Einsatzarten "mit (physisch anwesendem) NA" (01, 03, 05, 07) bzw. "mit...TNA" (02, 03, 06, 07) sind immer dann auszuwählen, wenn bis zum Zeitpunkt der Alarmierung des dokumentierenden RM ein NA oder ein TNA ebenfalls alarmiert wurden.
Dienstfahrt und Pause sind organisatorische Einsatzarten, die in keinem Bezug zu einem beabsichtigten oder tatsächlichen Patientenkontakt stehen (beispielsweise Fahrt in die Kfz-Werkstatt). Ein Materialtransport, für den ein Patientenbezug hergestellt werden kann (z.B. Transport eines Inkubators durch einen RTW zu einem anderen Einsatz)
ist nicht mit Dienstfahrt zu kodieren.
Wenn ein RTW von der Leitstelle einen Krankentransportauftrag erhalten hat, ist als EinsatzArt Krankentransport auszuwählen.
Codes 09-12 nicht im DIVI Protokoll abgebildet

ID: 2.16.840.1.113883.2.6.60.9.2.5012--20260921000000"""
* RettungstechnischeDaten.Gemeindeschluessel 1..1 Identifier "Gemeindeschlüssel Einsatzort (5013)" """Amtlicher Gemeindeschlüssel des Einsatzortes
Quelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)

ID: 2.16.840.1.113883.2.6.60.9.2.5013--20260921000000"""
* RettungstechnischeDaten.Postleitzahl 1..1 string "Postleitzahl Einsatzort (5014)" """Postleitzahl des Einsatzortes
PLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.

ID: 2.16.840.1.113883.2.6.60.9.2.5014--20260921000000"""
* RettungstechnischeDaten.GeoEinsatzort 1..1 string "Geokoordinaten Einsatzort (5015)" """Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]
Die Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.
Format: 99.999999,99.999999

ID: 2.16.840.1.113883.2.6.60.9.2.5015--20260921000000"""
* RettungstechnischeDaten.EinsatzortTyp 1..1 CodeableConcept "Art des Einsatzortes (5016)" """Beschreibung des Einsatzortes.
Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5016--20260921000000"""
* RettungstechnischeDaten.RDTransport 1..1 CodeableConcept "Transportierendes Rettungsmittel (5017)" """Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)
durchgeführt?
"Transport durch NAW" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)
Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5017--20260921000000"""
* RettungstechnischeDaten.AerztlBegleit 1..* CodeableConcept "Ärztliche Transportbegleitung (5018)" """Ärztliche Begleitung
Wurde der Transport ärztlich begleitet? Wenn ja, von wem?
Pflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll

ID: 2.16.840.1.113883.2.6.60.9.2.5018--20260921000000"""
* RettungstechnischeDaten.NotarztNachgefordert 1..1 CodeableConcept "Notarzt nachgefordert (5019)" """Physisch anwesender Notarzt wurde nachgefordert
Betrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).
NA: Wurden Sie nachgefordert?
RD: Haben Sie einen Notarzt nachgefordert?
Falls unbekannt: "nein" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5019--20260921000000"""
* RettungstechnischeDaten.TNANachgefordert 1..1 CodeableConcept "Telenotarzt nachgefordert (5020)" """Tele-Notarzt wurde nachgefordert
Betrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).
NA/RD: Haben Sie einen TNA nachgefordert?
Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5020--20260921000000"""
* RettungstechnischeDaten.KeinTranspMitPat 1..1 CodeableConcept "Kein Transport trotz Patientenkontakt (5021)" """Grund für Einsatz ohne Transport trotz Patientenkontakt
Pflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)
02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)
Der Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!
Sobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.
Erfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.
Wenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.
Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).

ID: 2.16.840.1.113883.2.6.60.9.2.5021--20260921000000"""
* RettungstechnischeDaten.KeinTranspOhnePat 1..1 CodeableConcept "Kein Transport ohne Patientenkontakt (5022)" """Grund für Einsatz ohne Transport, da kein Patientenkontakt
Pflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)
Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).

ID: 2.16.840.1.113883.2.6.60.9.2.5022--20260921000000"""
* RettungstechnischeDaten.DokRM 1..1 CodeableConcept "Dokumentierendes Rettungsmittel (5023)" """Rettungsmitteltyp des dokumentierenden Rettungsmittels
Codierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5023--20260921000000"""
* RettungstechnischeDaten.BeteilRM 1..* CodeableConcept "Beteiligte Rettungsmittel (5024)" """Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s
Codierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5024--20260921000000"""
* RettungstechnischeDaten.AerztlQualifikation 1..* CodeableConcept "Ärztliche Qualifikation (5025)" """Fachrichtung/Qualifikation des Notarztes/Transportarztes
Pflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen

ID: 2.16.840.1.113883.2.6.60.9.2.5025--20260921000000"""
* RettungstechnischeDaten.StatusPersonal 1..1 CodeableConcept "Qualifikation Personal (5026)" """Status des Personals
Qualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.
Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5026--20260921000000"""
* ZeitenEinsatzablauf 1..1 BackboneElement "Zeiten Einsatzablauf (5037)" """Kapitel Zeiten Einsatzablauf

ID: 2.16.840.1.113883.2.6.60.9.2.5037--20260921000000"""
* ZeitenEinsatzablauf.Einsatzdatum 1..1 date "Einsatzdatum (5038)" """Einsatzdatum
Einsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.

ID: 2.16.840.1.113883.2.6.60.9.2.5038--20260921000000"""
* ZeitenEinsatzablauf.SymptombeginnVor24h 1..1 CodeableConcept "Symptombeginn länger als 24 h (5039)" """Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?
Pflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.
Pflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5039--20260921000000"""
* ZeitenEinsatzablauf.Symptombeginn 1..1 dateTime "Zeitpunkt Symptombeginn (5040)" """Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn
Wenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.

ID: 2.16.840.1.113883.2.6.60.9.2.5040--20260921000000"""
* ZeitenEinsatzablauf.SymptombeginnGesichert 1..1 CodeableConcept "Symptombeginn gesichert oder geschätzt (5041)" """Ist der Symptombeginn gesichert oder geschätzt?
Gibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?
Pflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.

ID: 2.16.840.1.113883.2.6.60.9.2.5041--20260921000000"""
* ZeitenEinsatzablauf.ZeitNotfallmeldung 1..1 dateTime "Eingang Notruf (5042)" """Zeitpunkt Eingang Notfallmeldung in LST
Definition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5042--20260921000000"""
* ZeitenEinsatzablauf.ZeitAlarm 1..1 dateTime "Alarmierung (5043)" """Zeitpunkt Alarm/Auftragsvergabe
Definition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5043--20260921000000"""
* ZeitenEinsatzablauf.ZeitAusruecken 1..1 dateTime "Ausrücken (Status 3) (5044)" """Zeitpunkt Abfahrt/Abflug Standort; Status 3
Definition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5044--20260921000000"""
* ZeitenEinsatzablauf.ZeitAnkunftEinsatzort 1..1 dateTime "Ankunft Einsatzort (Status 4) (5045)" """Zeitpunkt Ankunft Einsatzort; Status 4
Definition: Ankunft des dokumentierenden RM am Einsatzort.
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5045--20260921000000"""
* ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt 1..1 dateTime "Ankunft beim Patienten (5046)" """Zeitpunkt Ankunft Patient
Definition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.
Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5046--20260921000000"""
* ZeitenEinsatzablauf.ZeitTransportbeginn 1..1 dateTime "Transportbeginn (Status 7) (5047)" """Zeitpunkt Transportbeginn; Status 7
Definition: Beginn des Patiententransportes.
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5047--20260921000000"""
* ZeitenEinsatzablauf.ZeitEintreffenTransportziel 1..1 dateTime "Ankunft Transportziel (Status 8) (5048)" """Zeitpunkt Eintreffen Transportziel; Status 8
Definition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5048--20260921000000"""
* ZeitenEinsatzablauf.ZeitUebergabePatient 1..1 dateTime "Patientenübergabe (5049)" """Übergabe des Patienten an Weiterbehandler
Definition: Übergabe an Personal der Zielklinik/Praxis oder Übergabe an anderes Rettungsmittel (Übergang der Verantwortung für den Patienten).
Bei Einsätzen ohne Patiententransport optional als Abschluss der Behandlung.
Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat (Übergabezeitpunkt an Klinik bzw. an anderes transportierendes RM, wenn dokumentierender NA den Transport nicht begleitet)
Pflicht für RD-Protokolle, wenn ein Patiententransport durch das dokumentierende RM stattgefunden hat und keine notärztliche Begleitung erfolgt bzw. die Begleitung ausschließlich durch einen TNA durchgeführt wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5049--20260921000000"""
* ZeitenEinsatzablauf.ZeitEinsatzende 1..1 dateTime "Einsatzende (5050)" """Zeitpunkt Einsatzende
Definition: Einsatz ist abgeschlossen (inkl. aller mit dem Einsatz zusammenhängenden Arbeiten wie z.B.
Desinfektionstätigkeiten und Dokumentation).

ID: 2.16.840.1.113883.2.6.60.9.2.5050--20260921000000"""
* Patientendaten 1..1 BackboneElement "Patientendaten (5051)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich beim dokumentierenden Rettungsmittel um einen Krankentransport, eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5051--20260921000000"""
* Patientendaten.Alter 1..1 Quantity "Alter (5052)" """Alter des Patienten Spezifische Dokumentation für Kinder unter einem Monat (siehe Codes) Angabe in vollendeten Jahren und Lebensmonaten (Bezugspunkt ist die Eintreffzeit). Ab dem 29. Lebenstag gilt der erste Lebensmonat als vollendet. In diesem Fall ist der Wert 000:01 zu übermitteln Wenn das Alter nicht bekannt ist, soll es geschätzt werden. Auch in seltenen Fällen, wenn die Schätzung des Alters schwierig ist, soll trotzdem eine grobe Vermutung dokumentiert werden Wertebereich: 000:01 bis 125:00 (Jahre:Monate) Exportformat MIND: JJJ:MM (Jahre:Monate), Wertebereich 000:01 bis 125:00; 999:00 = Neugeboren (Geburt bis 28. Tag).

ID: 2.16.840.1.113883.2.6.60.9.2.5052--20260921000000"""
* Patientendaten.ValiditaetAlter 1..1 CodeableConcept "Alter gesichert oder geschätzt (5053)" """Ist das Alter gesichert oder geschätzt?

ID: 2.16.840.1.113883.2.6.60.9.2.5053--20260921000000"""
* Patientendaten.Geschlecht 1..1 CodeableConcept "Geschlecht (5054)" """Geschlecht des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5054--20260921000000"""
* ErsteMesswerteUndBefunde 1..1 BackboneElement "Erste Messwerte und Befunde (5074)" """Erste gemessenene Werte bzw. erste erhobene Befunde
Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5074--20260921000000"""
* ErsteMesswerteUndBefunde.Bewusstsein1 1..1 CodeableConcept "Bewusstseinslage (5075)" """Bewusstseinslage
Es ist die jeweils beste Ausprägung zu wählen

ID: 2.16.840.1.113883.2.6.60.9.2.5075--20260921000000"""
* ErsteMesswerteUndBefunde.GlasgowComaScale1 1..1 Count "GCS (5076)" """Glasgow Coma Scale Bei Seitendifferenz bessere Seite Wertebereich: 3 bis 15

ID: 2.16.840.1.113883.2.6.60.9.2.5076--20260921000000"""
* ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeiten1 1..* CodeableConcept "Neurologische Auffälligkeiten (5077)" """Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

ID: 2.16.840.1.113883.2.6.60.9.2.5077--20260921000000"""
* ErsteMesswerteUndBefunde.SystolischerBlutdruck1 1..1 Quantity "Blutdruck systolisch (5078)" """Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300

ID: 2.16.840.1.113883.2.6.60.9.2.5078--20260921000000"""
* ErsteMesswerteUndBefunde.EKGBefund1 1..* CodeableConcept "EKG-Befund (5079)" """EKG-Befund
Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).
Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

ID: 2.16.840.1.113883.2.6.60.9.2.5079--20260921000000"""
* ErsteMesswerteUndBefunde.Herzfrequenz1 1..1 Quantity "Herzfrequenz (5080)" """Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300

ID: 2.16.840.1.113883.2.6.60.9.2.5080--20260921000000"""
* ErsteMesswerteUndBefunde.Atemfrequenz1 1..1 Quantity "Atemfrequenz (5081)" """Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98

ID: 2.16.840.1.113883.2.6.60.9.2.5081--20260921000000"""
* ErsteMesswerteUndBefunde.Sauerstoffsaettigung1 1..1 Quantity "Sauerstoffsättigung (SpO₂) (5082)" """Sauerstoffsättigung; Messwert in % Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Der Erstbefund der Sauerstoffsättigung sollte möglichst vor Therapie mit Sauerstoff ermittelt werden. Wertebereich: 0 bis 100

ID: 2.16.840.1.113883.2.6.60.9.2.5082--20260921000000"""
* ErsteMesswerteUndBefunde.Rekapillarisierungszeit 1..1 Quantity "Rekapillarisierungszeit (5083)" """Rekapillarisierungszeit; Messwert in s Wertebereich: 1 bis 10

ID: 2.16.840.1.113883.2.6.60.9.2.5083--20260921000000"""
* ErsteMesswerteUndBefunde.Schmerzempfinden1 1..1 Count "Schmerz (NRS) (5084)" """Schmerzempfinden nach Numerischer Rating Scala (NRS) Erstbefund des Schmerzempfindens vor dem Einleiten von Maßnahmen. Wertebereich: 0 bis 10

ID: 2.16.840.1.113883.2.6.60.9.2.5084--20260921000000"""
* ErsteMesswerteUndBefunde.Schmerzerleben 1..1 CodeableConcept "Schmerz tolerabel (5085)" """Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.

ID: 2.16.840.1.113883.2.6.60.9.2.5085--20260921000000"""
* ErsteMesswerteUndBefunde.Blutzuckerwert1 1..1 Quantity "Blutzucker (5086)" """Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

ID: 2.16.840.1.113883.2.6.60.9.2.5086--20260921000000"""
* ErsteMesswerteUndBefunde.BlutzuckerEinheit 1..1 CodeableConcept "Einheit Blutzucker (5087)" """Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert

ID: 2.16.840.1.113883.2.6.60.9.2.5087--20260921000000"""
* ErsteMesswerteUndBefunde.Temperatur 1..1 Quantity "Körpertemperatur (5088)" """Temperatur; Messwert in Grad Celsius Bedeutet Temperatur-Messung durchgeführt, wenn Angabe im Wertebereich oder 99.9. Keine explizite Ortsangabe, wenn möglich zentral (Tympanon) Wertebereich: 20.0 bis 50.0

ID: 2.16.840.1.113883.2.6.60.9.2.5088--20260921000000"""
* ErsteMesswerteUndBefunde.Atmung1 1..* CodeableConcept "Atmung (klinisch) (5089)" """Klinische Befunde Atmung
Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

ID: 2.16.840.1.113883.2.6.60.9.2.5089--20260921000000"""
* ErsteMesswerteUndBefunde.Hautbefunde 1..* CodeableConcept "Hautbefund (5090)" """Hautbefunde

ID: 2.16.840.1.113883.2.6.60.9.2.5090--20260921000000"""
* ErsteMesswerteUndBefunde.Psyche1 1..* CodeableConcept "Psychischer Zustand (5091)" """Psychischer Zustand
Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

ID: 2.16.840.1.113883.2.6.60.9.2.5091--20260921000000"""
* ErsteMesswerteUndBefunde.Pupillenweite1 1..1 CodeableConcept "Pupillenweite (5092)" """Pupillenweite
Es ist die klinisch relevanteste Ausprägung zu dokumentieren

ID: 2.16.840.1.113883.2.6.60.9.2.5092--20260921000000"""
* ErsteMesswerteUndBefunde.Lichtreaktion1 1..1 CodeableConcept "Lichtreaktion (5093)" """Lichtreaktion

ID: 2.16.840.1.113883.2.6.60.9.2.5093--20260921000000"""
* ErsteMesswerteUndBefunde.EtCO2Wert1 1..1 Quantity "etCO₂ unter Beatmung (5094)" """erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen) Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert ist . Wertebereich: 0 bis 120

ID: 2.16.840.1.113883.2.6.60.9.2.5094--20260921000000"""
* ErstbefundeVerlegung 1..1 BackboneElement "Erstbefunde Verlegung (5116)" """Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.
(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

ID: 2.16.840.1.113883.2.6.60.9.2.5116--20260921000000"""
* ErstbefundeVerlegung.VBeatmung 1..1 CodeableConcept "Beatmung bei Verlegung (5117)" """Beatmung (außer Heimbeatmung)

ID: 2.16.840.1.113883.2.6.60.9.2.5117--20260921000000"""
* ErstbefundeVerlegung.VBeatmungDetail 1..1 CodeableConcept "Differenzierte Beatmung (FiO₂ > 0,4) (5118)" """differenzierte Beatmung
Differenzierte Beatmung bedeutet FiO2 > 0,4.
Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Beatmung dokumentiert wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5118--20260921000000"""
* ErstbefundeVerlegung.KatecholaminPflicht 1..1 CodeableConcept "Katecholaminpflichtig (5119)" """Katecholaminpflichtigkeit

ID: 2.16.840.1.113883.2.6.60.9.2.5119--20260921000000"""
* ErstbefundeVerlegung.KatecholaminTherapie 1..1 CodeableConcept "Mehr als ein Katecholamin (5120)" """differenzierte Katecholamin-Therapie
Differenzierte Katecholamin-Therapie bedeutet mehr als ein Katecholamin.
Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Katecholaminpflichtigkeit dokumentiert wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5120--20260921000000"""
* ErstbefundeVerlegung.FortlaufendSedierung 1..1 CodeableConcept "Laufende Sedierung oder Narkose (5121)" """fortlaufende Sedierung/Narkose

ID: 2.16.840.1.113883.2.6.60.9.2.5121--20260921000000"""
* ErstbefundeVerlegung.VigilanzMinderung 1..1 CodeableConcept "Vigilanzminderung (GCS < 9) (5122)" """deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen
Deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen gilt bei GCS < 9.

ID: 2.16.840.1.113883.2.6.60.9.2.5122--20260921000000"""
* ErstbefundeVerlegung.InvasivBlutdruck 1..1 CodeableConcept "Invasive Blutdruckmessung (5123)" """invasive Blutdruckmessung

ID: 2.16.840.1.113883.2.6.60.9.2.5123--20260921000000"""
* ErstbefundeVerlegung.SpezDevices 1..* CodeableConcept "Spezielle Devices (5124)" """spezielle Devices
Siehe Exporthinweise zu Option "Sonstige".

ID: 2.16.840.1.113883.2.6.60.9.2.5124--20260921000000"""
* ErstbefundeVerlegung.AnzahlPerfusor 1..1 Count "Anzahl Perfusoren (5125)" """Anzahl der Perfusoren; Einstellige numerische Angabe (0 bis 9)

ID: 2.16.840.1.113883.2.6.60.9.2.5125--20260921000000"""
* EinschaetzungVerlegungsarzt 1..1 BackboneElement "Einschätzung ärztliche Verlegungsbegleitung (5126)" """Pflicht für NA-Protokolle, wenn laut Feld EinsatzArt eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.
(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

ID: 2.16.840.1.113883.2.6.60.9.2.5126--20260921000000"""
* EinschaetzungVerlegungsarzt.IndikationArztbegleitung 1..1 CodeableConcept "Indikation Arztbegleitung (5127)" """Indikation Arztbegleitung gegeben

ID: 2.16.840.1.113883.2.6.60.9.2.5127--20260921000000"""
* EinschaetzungVerlegungsarzt.ZDringlichkeit 1..1 CodeableConcept "Zeitliche Dringlichkeit (5128)" """Einschätzung der zeitlichen Dringlichkeit durch; Transportarzt

ID: 2.16.840.1.113883.2.6.60.9.2.5128--20260921000000"""
* EinschaetzungVerlegungsarzt.IndikationIT 1..* CodeableConcept "Indikation Intensivtransport (5129)" """Indikation Intensivtransport
Siehe Exporthinweise zu Option "Sonstige".
Die Antwort NEIN ist implausibel, wenn im Kapitel "ErstbefundeVerlegung" sowohl eine Beatmung als auch eine Katecholaminpflichtigkeit dokumentiert sind.

ID: 2.16.840.1.113883.2.6.60.9.2.5129--20260921000000"""
* Diagnosen 1..1 BackboneElement "Diagnosen (5130)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.
Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.
Hinweis für BW: Wenn eine Diagnose, für die ein Indikator zur Eignung der Zielklinik oder zur leitliniengerechten Versorgung dieser Diagnose existiert, im Diagnosen-Feld dokumentiert ist, wird auch eine entsprechend geeignete Zielklinik und leitliniengerechte Versorgung erwartet. Eher unwahrscheinliche Differentialdiagnosen sollen im Freitext dokumentiert werden.

ID: 2.16.840.1.113883.2.6.60.9.2.5130--20260921000000"""
* Diagnosen.Diagnose 1..* CodeableConcept "Verdachtsdiagnosen (5131)" """Verdachtsdiagnose(n) Hier sollen nur einsatzrelevante Diagnosen und keine Vorerkrankungen dokumentiert werden. (Verdachts-)Diagnose der Notärztin/des Notarztes bzw. der Notfallsanitäterin/des Notfallsanitäters Verstorbene Patienten können mit 1220 = Herz-Kreislauf-Stillstand oder 1813 = SIDS codiert werden. Bei einer Anaphylaxie Grad 4 soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bei tödlichen Verletzungen soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden. Bitte die Differenzierung zwischen hypertensivem Notfall (mit Organschäden und Lebensgefahr, z.B. AP- Beschwerden, Lungenödem, neurologische Symptome) und hypertensiver Entgleisung (ohne Organschäden/Lebensgefahr) beachten!

ID: 2.16.840.1.113883.2.6.60.9.2.5131--20260921000000"""
* VerletzungenDetails 1..1 BackboneElement "Verletzungen im Detail (5144)" """Pflicht für NA- und RD-Protokolle, wenn mindestens eine Verletzung aus Diagnosecodeliste mit führender 2 vorhanden.

ID: 2.16.840.1.113883.2.6.60.9.2.5144--20260921000000"""
* VerletzungenDetails.Verletzungsmuster 1..1 CodeableConcept "Verletzungsmuster (5145)" """Verletzungsmuster
Polytrauma: Gleichzeitig entstandene Verletzungen mehrerer Körperregionen oder Organsysteme, wobei wenigstens eine Verletzung oder die Kombination mehrerer lebensbedrohlich ist.

ID: 2.16.840.1.113883.2.6.60.9.2.5145--20260921000000"""
* VerletzungenDetails.Unfallursache 1..1 CodeableConcept "Unfallursache (5146)" """Unfallursache

ID: 2.16.840.1.113883.2.6.60.9.2.5146--20260921000000"""
* VerletzungenDetails.Unfallmechanismus 1..* CodeableConcept "Unfallmechanismus (5147)" """Unfallmechanismus

ID: 2.16.840.1.113883.2.6.60.9.2.5147--20260921000000"""
* VerletzungenDetails.Unfallhergang 1..* CodeableConcept "Unfallhergang (5148)" """Unfallhergang

ID: 2.16.840.1.113883.2.6.60.9.2.5148--20260921000000"""
* VerletzungenDetails.HelmPat 1..1 CodeableConcept "Helm getragen (5149)" """Helm Patient
Hat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?

ID: 2.16.840.1.113883.2.6.60.9.2.5149--20260921000000"""
* Scores 1..1 BackboneElement "Scores (5157)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5157--20260921000000"""
* Scores.NACAScore 1..1 CodeableConcept "NACA-Score (5158)" """Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.

ID: 2.16.840.1.113883.2.6.60.9.2.5158--20260921000000"""
* Scores.MNACAScore 1..1 CodeableConcept "M-NACA-Score (berechnet) (5159)" """M-NACAScore
Objektivierung des NACA Scores.
Soll aus dokumentierten Feldern berechnet werden!

ID: 2.16.840.1.113883.2.6.60.9.2.5159--20260921000000"""
* RDMassnahmen 1..1 BackboneElement "Rettungsdienstliche Maßnahmen (5160)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.
Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5160--20260921000000"""
* RDMassnahmen.Airway 1..* CodeableConcept "Atemwegsmaßnahmen (5161)" """Airway Maßnahmen
bei vorbestehendem Tracheostoma ohne eigene Maßnahmen soll "keine Maßnahmen durchgeführt" codiert werden

ID: 2.16.840.1.113883.2.6.60.9.2.5161--20260921000000"""
* RDMassnahmen.Atemunterst 1..* CodeableConcept "Atemunterstützung und Beatmung (5162)" """Atemunterstützung - Beatmung

ID: 2.16.840.1.113883.2.6.60.9.2.5162--20260921000000"""
* RDMassnahmen.CirculationZugang 1..* CodeableConcept "Gefäßzugang (5163)" """Medikamentenzugang

ID: 2.16.840.1.113883.2.6.60.9.2.5163--20260921000000"""
* RDMassnahmen.SpezMassn 1..* CodeableConcept "Spezielle Maßnahmen (5164)" """Spezielle Maßnahmen

ID: 2.16.840.1.113883.2.6.60.9.2.5164--20260921000000"""
* RDMassnahmen.EKG12Kanal 1..* CodeableConcept "12-Kanal-EKG (5165)" """Dokumentation eines 12-Kanal-EKGs
Pflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese

ID: 2.16.840.1.113883.2.6.60.9.2.5165--20260921000000"""
* RDMassnahmen.Medizintechnik 1..* CodeableConcept "Medizintechnik (5166)" """Medizintechnik

ID: 2.16.840.1.113883.2.6.60.9.2.5166--20260921000000"""
* RDMassnahmen.LagTrans 1..* CodeableConcept "Lagerung und Rettungstechnik (5167)" """Lagerungs- und Rettungstechnik
Mit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.

ID: 2.16.840.1.113883.2.6.60.9.2.5167--20260921000000"""
* RDMassnahmen.DurchfHeilkundlMassn 1..* CodeableConcept "Eigenverantwortliche heilkundliche Maßnahmen (5168)" """Durchführung heilkundlicher Maßnahmen
Hiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint

ID: 2.16.840.1.113883.2.6.60.9.2.5168--20260921000000"""
* RDMassnahmen.Behandlungspfad 1..* CodeableConcept "Behandlungspfad (5169)" """Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)

ID: 2.16.840.1.113883.2.6.60.9.2.5169--20260921000000"""
* MedikamentoeseTherapie 1..1 BackboneElement "Medikamentöse Therapie (5199)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.
Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5199--20260921000000"""
* MedikamentoeseTherapie.MedikamentengabeEintrag 1..* BackboneElement "Einzelne Medikamentengabe (5281)" """Eine einzelne Medikamentengabe: das Medikament mit Applikationsweg und die zugehörige Dosis. Die Gruppe wird je Medikament wiederholt.
Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

ID: 2.16.840.1.113883.2.6.60.9.2.5281--20260921000000"""
* MedikamentoeseTherapie.MedikamentengabeEintrag.Medikamentengabe 1..1 CodeableConcept "Medikamente (5200)" """Medikamentencodes für Art des Medikaments und Applikationsweg
Nur einsatzrelevante Medikamente dokumentieren.
Auch eine Vorbehandlung durch Andere soll dokumentiert werden, da diese für verschiedene Indikatoren relevant sein kann (für jede Medikamenten-Gruppe separat dokumentierbar).
Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

ID: 2.16.840.1.113883.2.6.60.9.2.5200--20260921000000"""
* MedikamentoeseTherapie.InfusionsgabeEintrag 1..* BackboneElement "Einzelne Infusionsgabe (5282)" """Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.
Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

ID: 2.16.840.1.113883.2.6.60.9.2.5282--20260921000000"""
* MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe 1..1 CodeableConcept "Infusionen (5201)" """Medikamentencodes für Art der Infusion und Applikationsweg
Nur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

ID: 2.16.840.1.113883.2.6.60.9.2.5201--20260921000000"""
* AbschlussBefundeBT 1..1 BackboneElement "Abschlussbefunde bei Transport (5206)" """Abschlussbefunde bei Transport
Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat. Sofern der dokumentierende NA den Transport nicht begleitet, müssen die Befunde zum Zeitpunkt der Übergabe an das andere Rettungsmittel dokumentiert werden (d.h. für Feld OrtPatUeberg i.d.R. 15 = Einsatzstelle).
Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5206--20260921000000"""
* AbschlussBefundeBT.Bewusstsein2 1..1 CodeableConcept "Bewusstseinslage (5207)" """Bewusstseinslage

ID: 2.16.840.1.113883.2.6.60.9.2.5207--20260921000000"""
* AbschlussBefundeBT.GlasgowComaScale2 1..1 Count "GCS (5208)" """Glasgow Coma Scale Bei Seitendifferenz bessere Seite. Wertebereich: 3 bis 15

ID: 2.16.840.1.113883.2.6.60.9.2.5208--20260921000000"""
* AbschlussBefundeBT.NeurologischeAuffaelligkeiten2 1..* CodeableConcept "Neurologische Auffälligkeiten (5209)" """Neurologische Auffälligkeiten sNIHSS-EMS Items und BEFAST werden abgebildet. die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

ID: 2.16.840.1.113883.2.6.60.9.2.5209--20260921000000"""
* AbschlussBefundeBT.SystolischerBlutdruck2 1..1 Quantity "Blutdruck systolisch (5210)" """Systolischer Blutdruck; Messwert in mmHg Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 300

ID: 2.16.840.1.113883.2.6.60.9.2.5210--20260921000000"""
* AbschlussBefundeBT.EKGBefund2 1..* CodeableConcept "EKG-Befund (5211)" """EKG-Befund
Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).
Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

ID: 2.16.840.1.113883.2.6.60.9.2.5211--20260921000000"""
* AbschlussBefundeBT.Herzfrequenz2 1..1 Quantity "Herzfrequenz (5212)" """Herzfrequenz; Messwert in /min Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde). Wertebereich: 0 bis 300

ID: 2.16.840.1.113883.2.6.60.9.2.5212--20260921000000"""
* AbschlussBefundeBT.Atemfrequenz2 1..1 Quantity "Atemfrequenz (5213)" """Atemfrequenz; Messwert in /min Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute. Wertebereich: 0 bis 98

ID: 2.16.840.1.113883.2.6.60.9.2.5213--20260921000000"""
* AbschlussBefundeBT.Sauerstoffsaettigung2 1..1 Quantity "Sauerstoffsättigung (SpO₂) (5214)" """Sauerstoffsättigung; Messwert in % Dieser Wert wird ggf. unter Sauerstofftherapie gemessen Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999. Wertebereich: 0 bis 100

ID: 2.16.840.1.113883.2.6.60.9.2.5214--20260921000000"""
* AbschlussBefundeBT.Schmerzempfinden2 1..1 Count "Schmerz (NRS) (5215)" """Schmerzempfinden nach Numerischer Rating Scala (NRS) Wertebereich: 0 bis 10

ID: 2.16.840.1.113883.2.6.60.9.2.5215--20260921000000"""
* AbschlussBefundeBT.Atmung2 1..* CodeableConcept "Atmung (klinisch) (5216)" """Klinische Befunde Atmung
Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

ID: 2.16.840.1.113883.2.6.60.9.2.5216--20260921000000"""
* AbschlussBefundeBT.Psyche2 1..* CodeableConcept "Psychischer Zustand (5217)" """Psychischer Zustand
Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

ID: 2.16.840.1.113883.2.6.60.9.2.5217--20260921000000"""
* AbschlussBefundeBT.Pupillenweite2 1..1 CodeableConcept "Pupillenweite (5218)" """Pupillenweite

ID: 2.16.840.1.113883.2.6.60.9.2.5218--20260921000000"""
* AbschlussBefundeBT.Lichtreaktion2 1..1 CodeableConcept "Lichtreaktion (5219)" """Lichtreaktion

ID: 2.16.840.1.113883.2.6.60.9.2.5219--20260921000000"""
* AbschlussBefundeBT.SoSiTransport 1..1 CodeableConcept "Sondersignal bei Transport (5220)" """Sondersignal bei Transport:
Sondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.
Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5220--20260921000000"""
* AbschlussBefundeBT.OrtPatUeberg 1..1 CodeableConcept "Übergabeort (5221)" """Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.
15 = Einsatzstelle zutreffend.

ID: 2.16.840.1.113883.2.6.60.9.2.5221--20260921000000"""
* AbschlussBefundeBTAV 1..1 BackboneElement "Abschlussbefunde bei Transport und ambulanter Versorgung (5241)" """Abschlussbefunde bei Transport und ambulanter Versorgung
Pflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat

ID: 2.16.840.1.113883.2.6.60.9.2.5241--20260921000000"""
* AbschlussBefundeBTAV.Blutzuckerwert2 1..1 Quantity "Blutzucker (letzter Wert) (5242)" """Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

ID: 2.16.840.1.113883.2.6.60.9.2.5242--20260921000000"""
* AbschlussBefundeBTAV.EtCO2Wert2 1..1 Quantity "etCO₂ (letzter Wert) (5243)" """etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen): Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert. Wertebereich: 0 bis 120

ID: 2.16.840.1.113883.2.6.60.9.2.5243--20260921000000"""
* Zielklinik 1..1 BackboneElement "Zielklinik (5244)" """Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.
Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.
Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird

ID: 2.16.840.1.113883.2.6.60.9.2.5244--20260921000000"""
* Zielklinik.NummerZK 1..1 Identifier "Kennung Zielklinik (5245)" """Kennung der Zielklinik Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit "0" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik. Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich. Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden. 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW 770000000-779999999 = Standortnummer

ID: 2.16.840.1.113883.2.6.60.9.2.5245--20260921000000"""
* Zielklinik.AnmeldungPatient 1..1 CodeableConcept "Voranmeldung erfolgt (5246)" """Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt. Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal. Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5246--20260921000000"""
* EinsatzBesonderheiten 1..1 BackboneElement "Einsatzbesonderheiten (5250)" """Kapitel Einsatzbesonderheiten

ID: 2.16.840.1.113883.2.6.60.9.2.5250--20260921000000"""
* EinsatzBesonderheiten.Einsatzbesonderheiten 1..* CodeableConcept "Einsatzbesonderheiten (5251)" """Einsatzbesonderheiten Abweichung von medizinischen Standards, Abweichung vom Zeitablauf, erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5251--20260921000000"""
* EinsatzBesonderheiten.PreEmergencyStatus 1..1 CodeableConcept "Zustand vor dem Notfall (5252)" """Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.

ID: 2.16.840.1.113883.2.6.60.9.2.5252--20260921000000"""
* Reanimation 1..1 BackboneElement "Reanimation (5253)" """Pflicht für NA-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand, ein SIDS, eine primäre Todesfeststellung (ohne CPR) oder "Patient im Einsatzverlauf verstorben" dokumentiert wurde.
Pflicht für RD-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand dokumentiert wurde, oder bei einer Todesfeststellung bzw. einer Dokumentation des Todes im Einsatzverlauf, aber nur wenn eine Notfallrettung ohne erkennbare primäre NA-Beteiligung vorliegt.

ID: 2.16.840.1.113883.2.6.60.9.2.5253--20260921000000"""
* Reanimation.Reanimationssituation 1..1 CodeableConcept "Reanimationssituation (5254)" """Wurde eine Reanimation durchgeführt?
Eine begonnene Reanimation ist mit 01 oder 02 oder 03 zu dokumentieren.
Bei primärer Todesfeststellung (ohne CPR) ist nur "Reanimation nicht durchgeführt..." zulässig.
Ohne Patientenkontakt ist nur "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" zulässig.
Bei Diagnose Herz-Kreislauf-Stillstand oder SIDS bzw. bei Dokumentation "Patient im Einsatzverlauf verstorben" ist "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" unzulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5254--20260921000000"""
* ReanimationDetails 1..1 BackboneElement "Reanimation im Detail (5255)" """Pflicht für NA-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat.
Pflicht für RD-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

ID: 2.16.840.1.113883.2.6.60.9.2.5255--20260921000000"""
* ReanimationDetails.Reanimationstechnik 1..* CodeableConcept "Reanimationstechnik (5256)" """ID: 2.16.840.1.113883.2.6.60.9.2.5256--20260921000000"""
* ReanimationDetails.URKRSTST 1..1 CodeableConcept "Vermutete Ursache Kreislaufstillstand (5257)" """Vermutete Ursache des Kreislaufstillstandes
Die internationalen Vorgaben des Utstein-Style Protokolls unterscheiden die Ursachen eines Kreislaufstillstandes in mehreren Sektionen. Gefragt ist die aus Sicht des Notarztes vermutliche Ursache.

ID: 2.16.840.1.113883.2.6.60.9.2.5257--20260921000000"""
* ReanimationDetails.SPORT 1..1 CodeableConcept "Zusammenhang mit Sport (5258)" """Zusammenhang mit sportlicher Aktivität:
Besteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?

ID: 2.16.840.1.113883.2.6.60.9.2.5258--20260921000000"""
* ReanimationDetails.ZEOFR 1..1 dateTime "Eintreffen First Responder (5259)" """Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit
Eintreffzeit eines First Responders als "Vorausversorger" neben dem regulären Rettungsdienst am Einsatzort.

ID: 2.16.840.1.113883.2.6.60.9.2.5259--20260921000000"""
* ReanimationDetails.ZCKB 1..1 CodeableConcept "Kollaps beobachtet durch (5260)" """Person Kollaps beobachtet
Wer hat den Kollaps beobachtet? Ersthelfer entspricht dem nichtmedizinischen Personal bzw. Laien.

ID: 2.16.840.1.113883.2.6.60.9.2.5260--20260921000000"""
* ReanimationDetails.ZCHDM 1..1 CodeableConcept "Herzdruckmassage begonnen durch (5261)" """Person Herzdruckmassage begonnen
Wer hat mit der Herzdruckmassage begonnen bzw. den Beginn angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu dokumentieren)

ID: 2.16.840.1.113883.2.6.60.9.2.5261--20260921000000"""
* ReanimationDetails.ZCDEFI 1..1 CodeableConcept "Erste Defibrillation durch (5262)" """Person Defibrillation durchgeführt
Wer hat die erste Defibrillation durchgeführt bzw. angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu kodieren.)

ID: 2.16.840.1.113883.2.6.60.9.2.5262--20260921000000"""
* ReanimationDetails.ZHDM 1..1 dateTime "Beginn Herzdruckmassage (5263)" """Zeitpunkt Beginn Herzdruckmassage; Angabe von Datum und Uhrzeit
Erster Zeitpunkt, zu dem mit der Herzdruckmassage begonnen wurde, ggf. schätzen.

ID: 2.16.840.1.113883.2.6.60.9.2.5263--20260921000000"""
* ReanimationDetails.ZDEFI1 1..1 dateTime "Zeitpunkt erste Defibrillation (5264)" """Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit
Zeitpunkt der ersten Defibrillation.
Pflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

ID: 2.16.840.1.113883.2.6.60.9.2.5264--20260921000000"""
* ReanimationDetails.ZROSC1 1..1 dateTime "Zeitpunkt erster ROSC (5265)" """Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit
Bei Wiedereintritt eines Eigenkreislaufs (ROSC) ist die Zeit zu notieren. Ab diesem Zeitpunkt hat der Patient einen eigenen Kreislauf mit einem messbaren Puls. Auch wenn dieser wieder zusammenbricht.
ROSC = return of spontaneous circulation (Spontankreislauf)

ID: 2.16.840.1.113883.2.6.60.9.2.5265--20260921000000"""
* ReanimationDetails.ROSC 1..1 CodeableConcept "ROSC erreicht (5266)" """Erreichen eines Spontankreislaufs
Konnte durch die Reanimationsmaßnahmen jemals ein spontaner Kreislauf > 20 Sekunden etabliert werden?
Wenn laut Feld KHAUF "Krankenhausaufnahme mit ROSC", dann in Feld ROSC nur "jemals ROSC" zulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5266--20260921000000"""
* ReanimationDetails.KHAUF 1..1 CodeableConcept "Zustand bei Klinikaufnahme (5267)" """Patientenzustand bei Krankenhausaufnahme
Zustand bei Übergabe an die Zielklinik.

ID: 2.16.840.1.113883.2.6.60.9.2.5267--20260921000000"""
* ReanimationDetails.ZTOD 1..1 dateTime "Ende der Reanimationsmaßnahmen (5268)" """Zeitpunkt TOD; Angabe von Datum und Uhrzeit
Beendigungszeitpunkt der Reanimationsmaßnahmen.

ID: 2.16.840.1.113883.2.6.60.9.2.5268--20260921000000"""
