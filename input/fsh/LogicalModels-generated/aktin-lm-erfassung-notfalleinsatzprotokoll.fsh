// Generiert aus ART-DECOR: Transaktion Erfassung Notfalleinsatzprotokoll (2.16.840.1.113883.2.6.60.9.4.13, 2026-11-02)
// Datensatz DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2, Generator: gen_lm71.py
Logical: AKTIN_LM_Erfassung_Notfalleinsatzprotokoll
Parent:  Element
Id:      aktin-lm-erfassung-notfalleinsatzprotokoll
Title:       "Erfassung Notfalleinsatzprotokoll 7.1"
Description: """Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) und allen 262 Datenelementen in 18 Gruppen und 3 Untergruppen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Felder mit Sonderwerten im Wertebereich behalten den Datentyp des Messwerts. Die Untergruppen Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang sind eine Ergänzung der Modellierung: Sie halten zusammengehörige Angaben zusammen, die in der Spezifikation getrennte Mehrfachfelder sind."""
* insert Meta
* insert Version
* insert Publisher

* ^url = "http://aktin.org/fhir/StructureDefinition/aktin-lm-erfassung-notfalleinsatzprotokoll"

* Strukturdaten 1..1 BackboneElement "Strukturdaten (5001)" """Kapitel Strukturdaten

ID: 2.16.840.1.113883.2.6.60.9.2.5001--20260921000000"""
* Strukturdaten.Protokolltyp 1..1 CodeableConcept "Protokolltyp (NA/RD) (5002)" """Typ des verwendeten Protokolls: NA für Notarztdokumentation RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.

ID: 2.16.840.1.113883.2.6.60.9.2.5002--20260921000000"""
* Strukturdaten.Standortkennung 0..1 Identifier "Standort Rettungsmittel (AGS) (5003)" """Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)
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
* Strukturdaten.Softwarekennung 0..1 string "Dokumentationssoftware und Version (5006)" """Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version
Identifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.

ID: 2.16.840.1.113883.2.6.60.9.2.5006--20260921000000"""
* Strukturdaten.EinsatzNr 0..1 Identifier "Einsatznummer (5007)" """Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50
Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Einsatzes.

ID: 2.16.840.1.113883.2.6.60.9.2.5007--20260921000000"""
* Strukturdaten.PatNr 0..1 Identifier "Patientennummer (5008)" """Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50
Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Patienten.

ID: 2.16.840.1.113883.2.6.60.9.2.5008--20260921000000"""
* Strukturdaten.AuftrNr 0..1 Identifier "Auftragsnummer (5009)" """Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50
Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des RD-Auftrages.

ID: 2.16.840.1.113883.2.6.60.9.2.5009--20260921000000"""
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
* RettungstechnischeDaten.Gemeindeschluessel 0..1 Identifier "Gemeindeschlüssel Einsatzort (5013)" """Amtlicher Gemeindeschlüssel des Einsatzortes
Quelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)

ID: 2.16.840.1.113883.2.6.60.9.2.5013--20260921000000"""
* RettungstechnischeDaten.Postleitzahl 0..1 string "Postleitzahl Einsatzort (5014)" """Postleitzahl des Einsatzortes
PLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.

ID: 2.16.840.1.113883.2.6.60.9.2.5014--20260921000000"""
* RettungstechnischeDaten.GeoEinsatzort 0..1 string "Geokoordinaten Einsatzort (5015)" """Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]
Die Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.
Format: 99.999999,99.999999

ID: 2.16.840.1.113883.2.6.60.9.2.5015--20260921000000"""
* RettungstechnischeDaten.EinsatzortTyp 0..1 CodeableConcept "Art des Einsatzortes (5016)" """Beschreibung des Einsatzortes.
Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5016--20260921000000"""
* RettungstechnischeDaten.RDTransport 0..1 CodeableConcept "Transportierendes Rettungsmittel (5017)" """Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)
durchgeführt?
"Transport durch NAW" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)
Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5017--20260921000000"""
* RettungstechnischeDaten.AerztlBegleit 0..* CodeableConcept "Ärztliche Transportbegleitung (5018)" """Ärztliche Begleitung
Wurde der Transport ärztlich begleitet? Wenn ja, von wem?
Pflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll

ID: 2.16.840.1.113883.2.6.60.9.2.5018--20260921000000"""
* RettungstechnischeDaten.NotarztNachgefordert 0..1 CodeableConcept "Notarzt nachgefordert (5019)" """Physisch anwesender Notarzt wurde nachgefordert
Betrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).
NA: Wurden Sie nachgefordert?
RD: Haben Sie einen Notarzt nachgefordert?
Falls unbekannt: "nein" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5019--20260921000000"""
* RettungstechnischeDaten.TNANachgefordert 0..1 CodeableConcept "Telenotarzt nachgefordert (5020)" """Tele-Notarzt wurde nachgefordert
Betrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).
NA/RD: Haben Sie einen TNA nachgefordert?
Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.

ID: 2.16.840.1.113883.2.6.60.9.2.5020--20260921000000"""
* RettungstechnischeDaten.KeinTranspMitPat 0..1 CodeableConcept "Kein Transport trotz Patientenkontakt (5021)" """Grund für Einsatz ohne Transport trotz Patientenkontakt
Pflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)
02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)
Der Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!
Sobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.
Erfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.
Wenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.
Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).

ID: 2.16.840.1.113883.2.6.60.9.2.5021--20260921000000"""
* RettungstechnischeDaten.KeinTranspOhnePat 0..1 CodeableConcept "Kein Transport ohne Patientenkontakt (5022)" """Grund für Einsatz ohne Transport, da kein Patientenkontakt
Pflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)
Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).

ID: 2.16.840.1.113883.2.6.60.9.2.5022--20260921000000"""
* RettungstechnischeDaten.DokRM 1..1 CodeableConcept "Dokumentierendes Rettungsmittel (5023)" """Rettungsmitteltyp des dokumentierenden Rettungsmittels
Codierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5023--20260921000000"""
* RettungstechnischeDaten.BeteilRM 0..* CodeableConcept "Beteiligte Rettungsmittel (5024)" """Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s
Codierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5024--20260921000000"""
* RettungstechnischeDaten.AerztlQualifikation 0..* CodeableConcept "Ärztliche Qualifikation (5025)" """Fachrichtung/Qualifikation des Notarztes/Transportarztes
Pflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen

ID: 2.16.840.1.113883.2.6.60.9.2.5025--20260921000000"""
* RettungstechnischeDaten.StatusPersonal 0..1 CodeableConcept "Qualifikation Personal (5026)" """Status des Personals
Qualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.
Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5026--20260921000000"""
* RettungstechnischeDaten.EinsatzOrtName 0..1 string "Einsatzort (Ort) (5027)" """Text, Zeichenlimit 50
Bei Einsätzen in Ortschaften Ortsname, sonst Bezeichnung der Straße (7.B. BAB98, B16) oder Name der Gemarkung (z.B. Chiemsee)

ID: 2.16.840.1.113883.2.6.60.9.2.5027--20260921000000"""
* RettungstechnischeDaten.EinsatzStrasseName 0..1 string "Einsatzort (Straße) (5028)" """Text, Zeichenlimit 100
Bei Einsätzen in Ortschaften Straßenname, sonst Wegekilometer der Straße (z.B. Streckenkilometer 122) oder andere nähere Bezeichnung (z.B. Ostufer)

ID: 2.16.840.1.113883.2.6.60.9.2.5028--20260921000000"""
* RettungstechnischeDaten.KollapsBeobachtet 0..1 CodeableConcept "Kollaps beobachtet (5029)" """Ja, wenn der Moment des Kollapses / der Synkope / des akuten Ereignisses von Umstehnden beobachtet wurde. Nicht ausgefüllt wird wie nein behandelt

ID: 2.16.840.1.113883.2.6.60.9.2.5029--20260921000000"""
* RettungstechnischeDaten.AnkunftVorRettungsdienst 0..1 CodeableConcept "Notarzt vor Rettungsdienst eingetroffen (5030)" """J/N, wenn Notarzt und Rettungsdienst zu getrennten Zeitpunkten am Einsatzort angekommen sind. Nicht ausgefüllt wird gewertet, wie unbekannt gewertet.

ID: 2.16.840.1.113883.2.6.60.9.2.5030--20260921000000"""
* RettungstechnischeDaten.NotarztName 0..1 string "Name Notärztin oder Notarzt (5031)" """Text, Zeichenlimit 100
Klartext Name des Notarztes, ggf. mit Vornamen und Titel

ID: 2.16.840.1.113883.2.6.60.9.2.5031--20260921000000"""
* RettungstechnischeDaten.AssistenzName 0..1 string "Name Assistenz (5032)" """Text, Zeichenlimit 100
Klartext Name des höchstqualifizierten Assistenten, ggf. mit Vornamen und Berufsbezeichnung

ID: 2.16.840.1.113883.2.6.60.9.2.5032--20260921000000"""
* RettungstechnischeDaten.TeamName 0..* string "Weitere Teammitglieder (5033)" """Text, Zeichenlimit 100
Ggf. weitere Teammitglieder erfassen, durch Kommata getrennt

ID: 2.16.840.1.113883.2.6.60.9.2.5033--20260921000000"""
* RettungstechnischeDaten.RufnameFahrzeug 0..* string "Funkrufname Fahrzeug (5034)" """Text, Zeichenlimit 50
Rufname des Fahrzeugs, dessen Einsatz hier dokumentiert wird. Steigt der dokumentierende Notarzt um, so werden hier beide Rufnamen angegeben.

ID: 2.16.840.1.113883.2.6.60.9.2.5034--20260921000000"""
* RettungstechnischeDaten.FehleinsatzGrund 0..1 CodeableConcept "Grund Fehleinsatz (5035)" """Gründe, warum im gegebenen Fall kein Patient behandelt werden konnte bzw. warum ein anders gearteter Einsatz (Geräte-Zubringer etc.) nicht erfolgreich abgeschlossen werden konnte

ID: 2.16.840.1.113883.2.6.60.9.2.5035--20260921000000"""
* RettungstechnischeDaten.Dokumentierend 0..1 string "Dokumentierende Person (5036)" """Text, Zeichenlimit 100
Vorname, Name + ggf. Titel und Funktion des Dokumentierenden/Dokumentationsverantwortlichen, ggf. auch siehe NotarztName oder siehe AssistenzName

ID: 2.16.840.1.113883.2.6.60.9.2.5036--20260921000000"""
* ZeitenEinsatzablauf 1..1 BackboneElement "Zeiten Einsatzablauf (5037)" """Kapitel Zeiten Einsatzablauf

ID: 2.16.840.1.113883.2.6.60.9.2.5037--20260921000000"""
* ZeitenEinsatzablauf.Einsatzdatum 1..1 date "Einsatzdatum (5038)" """Einsatzdatum
Einsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.

ID: 2.16.840.1.113883.2.6.60.9.2.5038--20260921000000"""
* ZeitenEinsatzablauf.SymptombeginnVor24h 0..1 CodeableConcept "Symptombeginn länger als 24 h (5039)" """Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?
Pflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.
Pflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5039--20260921000000"""
* ZeitenEinsatzablauf.Symptombeginn 0..1 dateTime "Zeitpunkt Symptombeginn (5040)" """Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn
Wenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.

ID: 2.16.840.1.113883.2.6.60.9.2.5040--20260921000000"""
* ZeitenEinsatzablauf.SymptombeginnGesichert 0..1 CodeableConcept "Symptombeginn gesichert oder geschätzt (5041)" """Ist der Symptombeginn gesichert oder geschätzt?
Gibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?
Pflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.

ID: 2.16.840.1.113883.2.6.60.9.2.5041--20260921000000"""
* ZeitenEinsatzablauf.ZeitNotfallmeldung 0..1 dateTime "Eingang Notruf (5042)" """Zeitpunkt Eingang Notfallmeldung in LST
Definition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5042--20260921000000"""
* ZeitenEinsatzablauf.ZeitAlarm 0..1 dateTime "Alarmierung (5043)" """Zeitpunkt Alarm/Auftragsvergabe
Definition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5043--20260921000000"""
* ZeitenEinsatzablauf.ZeitAusruecken 0..1 dateTime "Ausrücken (Status 3) (5044)" """Zeitpunkt Abfahrt/Abflug Standort; Status 3
Definition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5044--20260921000000"""
* ZeitenEinsatzablauf.ZeitAnkunftEinsatzort 0..1 dateTime "Ankunft Einsatzort (Status 4) (5045)" """Zeitpunkt Ankunft Einsatzort; Status 4
Definition: Ankunft des dokumentierenden RM am Einsatzort.
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5045--20260921000000"""
* ZeitenEinsatzablauf.ZeitAnkunftPatientPatientenkontakt 0..1 dateTime "Ankunft beim Patienten (5046)" """Zeitpunkt Ankunft Patient
Definition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.
Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5046--20260921000000"""
* ZeitenEinsatzablauf.ZeitTransportbeginn 0..1 dateTime "Transportbeginn (Status 7) (5047)" """Zeitpunkt Transportbeginn; Status 7
Definition: Beginn des Patiententransportes.
Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5047--20260921000000"""
* ZeitenEinsatzablauf.ZeitEintreffenTransportziel 0..1 dateTime "Ankunft Transportziel (Status 8) (5048)" """Zeitpunkt Eintreffen Transportziel; Status 8
Definition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.

ID: 2.16.840.1.113883.2.6.60.9.2.5048--20260921000000"""
* ZeitenEinsatzablauf.ZeitUebergabePatient 0..1 dateTime "Patientenübergabe (5049)" """Übergabe des Patienten an Weiterbehandler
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
* Patientendaten.PatName 0..1 string "Nachname (5055)" """Text, Zeichenlimit 50
Name des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5055--20260921000000"""
* Patientendaten.PatPseudonym 0..1 CodeableConcept "Pseudonym verwendet (5056)" """Ja, wenn Patientenname nicht bekannt und ein Pseudonym (ggf. Zählnummer bei MANV) gewählt wurde.
Keine Angabe wird wie Nein gewertet, sofern ein Name eingetragen ist

ID: 2.16.840.1.113883.2.6.60.9.2.5056--20260921000000"""
* Patientendaten.PatVorname 0..1 string "Vorname (5057)" """Text, Zeichenlimit 50
Vorname des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5057--20260921000000"""
* Patientendaten.PatGebDat 0..1 date "Geburtsdatum (5058)" """Datum, Format: TT/MM/JJJJ (10 Zeichen)
Geburtsdatum des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5058--20260921000000"""
* Patientendaten.GebDatGeschaetzt 0..1 CodeableConcept "Geburtsdatum geschätzt (5059)" """Ja, wenn Geburtsdatum geschätzt wurde. Keine Angabe wird wie Nein gewertet, sofern ein Geburtsdatum eingetragen ist

ID: 2.16.840.1.113883.2.6.60.9.2.5059--20260921000000"""
* Patientendaten.Strasse 0..1 string "Wohnadresse Straße (5060)" """Text, Zeichenlimit 100
Strasse des Wohnorts des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5060--20260921000000"""
* Patientendaten.Plz 0..1 string "Wohnadresse Postleitzahl (5061)" """Text, Zeichenlimit 10
Postleitzahl des Wohnorts des Patienten Text weil Zahl die Länderkennung (z.B. D-) bei länderübergreifenden Einsätzen nicht erlauben würde

ID: 2.16.840.1.113883.2.6.60.9.2.5061--20260921000000"""
* Patientendaten.Ort 0..1 string "Wohnadresse Ort (5062)" """Text, Zeichenlimit 50
Ort des Wohnorts des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5062--20260921000000"""
* Patientendaten.Kasse 0..1 string "Krankenkasse (5063)" """Text, Zeichenlimit 50
Krankenkasse des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5063--20260921000000"""
* Patientendaten.KasseNr 0..1 Identifier "Kassennummer (5064)" """Text, Zeichenlimit 50
Krankenkassen-Nummer der Krankenkasse des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5064--20260921000000"""
* Patientendaten.VersNr 0..1 Identifier "Versichertennummer (5065)" """Text, Zeichenlimit 50
Versicherungs-Nummer des Patienten

ID: 2.16.840.1.113883.2.6.60.9.2.5065--20260921000000"""
* Patientendaten.Notfallgeschehen 0..1 string "Notfallgeschehen und Anamnese (5066)" """Text, Zeichenlimit 2000
Anamnese, klinische Untersuchung und weitere relevante Angaben zum Einsatz, sofern diese im Protokoll nicht an anderer Stelle erfasst werden können (Beispiel: Anwesenheit von aggressiven Angehörigen, Behinderung durch Schaulustige etc.)

ID: 2.16.840.1.113883.2.6.60.9.2.5066--20260921000000"""
* Patientendaten.BMIunter40 0..1 CodeableConcept "BMI unter 40 (5067)" """Ja, wenn geschätzter Body-Mass-Index kleiner als 40 ist. Nein, wenn geschätzter Body-Mass-Index gleich oder größer als 40 ist.
Keine Angabe wird nicht gewertet

ID: 2.16.840.1.113883.2.6.60.9.2.5067--20260921000000"""
* Patientendaten.Versorgungssituation 0..1 CodeableConcept "Versorgungssituation vor dem Notfall (5068)" """Angaben zur Versorgungssituation des Patienten vor dem Einsatzereignis

ID: 2.16.840.1.113883.2.6.60.9.2.5068--20260921000000"""
* Patientendaten.AntikoagulanzienVorEreignis 0..1 CodeableConcept "Antikoagulation vor dem Notfall (5069)" """Angaben zur Einnahme von Antikoagulantien durch den Patienten vor dem Einsatzereignis

ID: 2.16.840.1.113883.2.6.60.9.2.5069--20260921000000"""
* Patientendaten.Ersthelfermassnahmen 0..1 CodeableConcept "Ersthelfermaßnahmen (5070)" """Angaben zum Einsatz von Ersthelfermaßnahmen vor dem Eintreffen professioneller Hilfe

ID: 2.16.840.1.113883.2.6.60.9.2.5070--20260921000000"""
* Patientendaten.Dialysepflichtigkeit 0..1 CodeableConcept "Dialysepflicht (5071)" """Ja, wenn beim Patienten vor dem Einsatzereignis Dialysepflichtigkeit bestand. Keine Angabe wird wie Nein gewertet

ID: 2.16.840.1.113883.2.6.60.9.2.5071--20260921000000"""
* Patientendaten.Infektiositaet 0..1 CodeableConcept "Bekannte Infektiosität (5072)" """Ja, wenn beim Patienten vor dem Einsatzereignis gesundheits- bzw. hygienisch relevante, chronische Infektionen bekannt waren. Keine Angabe wird wie Nein gewertet

ID: 2.16.840.1.113883.2.6.60.9.2.5072--20260921000000"""
* Patientendaten.VitalProblem 0..* CodeableConcept "Vitale Probleme (cABCDE) (5073)" """Auflistung der vital bedrohlichen Probleme des Patienten nach dem cABCDE-Schema

ID: 2.16.840.1.113883.2.6.60.9.2.5073--20260921000000"""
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
* ErsteMesswerteUndBefunde.Schmerzerleben 0..1 CodeableConcept "Schmerz tolerabel (5085)" """Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.

ID: 2.16.840.1.113883.2.6.60.9.2.5085--20260921000000"""
* ErsteMesswerteUndBefunde.Blutzuckerwert1 1..1 Quantity "Blutzucker (5086)" """Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

ID: 2.16.840.1.113883.2.6.60.9.2.5086--20260921000000"""
* ErsteMesswerteUndBefunde.BlutzuckerEinheit 0..1 CodeableConcept "Einheit Blutzucker (5087)" """Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert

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
* ErsteMesswerteUndBefunde.EtCO2Wert1 0..1 Quantity "etCO₂ unter Beatmung (5094)" """erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen) Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert ist . Wertebereich: 0 bis 120

ID: 2.16.840.1.113883.2.6.60.9.2.5094--20260921000000"""
* ErsteMesswerteUndBefunde.ZeitErsteWerte 0..1 dateTime "Zeitpunkt Erstbefund (5095)" """Angabe von Datum und Uhrzeit
Zeit zu der begonnen wurde, die die ersten Werte des Kapitels ErsteMesswerteNeuro erfasst wurden

ID: 2.16.840.1.113883.2.6.60.9.2.5095--20260921000000"""
* ErsteMesswerteUndBefunde.GCSAugenOeffnen1 0..1 CodeableConcept "GCS Augenöffnen (5096)" """Erste Werte: GCS-Stadium für Augen öffnen

ID: 2.16.840.1.113883.2.6.60.9.2.5096--20260921000000"""
* ErsteMesswerteUndBefunde.GCSVerbaleReaktion1 0..1 CodeableConcept "GCS verbale Reaktion (5097)" """Erste Werte: GCS-Stadium für Beste verbale Reaktion

ID: 2.16.840.1.113883.2.6.60.9.2.5097--20260921000000"""
* ErsteMesswerteUndBefunde.GCSMotorischArmRechts1 0..1 CodeableConcept "GCS Motorik Arm rechts (5098)" """Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm

ID: 2.16.840.1.113883.2.6.60.9.2.5098--20260921000000"""
* ErsteMesswerteUndBefunde.GCSMotorischArmLinks1 0..1 CodeableConcept "GCS Motorik Arm links (5099)" """Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm

ID: 2.16.840.1.113883.2.6.60.9.2.5099--20260921000000"""
* ErsteMesswerteUndBefunde.GCSMotorischBeinRechts1 0..1 CodeableConcept "GCS Motorik Bein rechts (5100)" """Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein

ID: 2.16.840.1.113883.2.6.60.9.2.5100--20260921000000"""
* ErsteMesswerteUndBefunde.GCSMotorischBeinLinks1 0..1 CodeableConcept "GCS Motorik Bein links (5101)" """Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein

ID: 2.16.840.1.113883.2.6.60.9.2.5101--20260921000000"""
* ErsteMesswerteUndBefunde.NeurologischeAuffaelligkeitenSonstige1 0..* string "Sonstige neurologische Auffälligkeiten (5102)" """Text, Zeichenlimit 200
Erste Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.

ID: 2.16.840.1.113883.2.6.60.9.2.5102--20260921000000"""
* ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmRechts1 0..1 CodeableConcept "Kraft Arm rechts (5103)" """Erste Werte: Kraft der Extremitätenbewegung des rechten Armes

ID: 2.16.840.1.113883.2.6.60.9.2.5103--20260921000000"""
* ErsteMesswerteUndBefunde.ExtremitaetenbewegungArmLinks1 0..1 CodeableConcept "Kraft Arm links (5104)" """Erste Werte: Kraft der Extremitätenbewegung des linken Armes

ID: 2.16.840.1.113883.2.6.60.9.2.5104--20260921000000"""
* ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinRechts1 0..1 CodeableConcept "Kraft Bein rechts (5105)" """Erste Werte: Kraft der Extremitätenbewegung des rechten Beines

ID: 2.16.840.1.113883.2.6.60.9.2.5105--20260921000000"""
* ErsteMesswerteUndBefunde.ExtremitaetenbewegungBeinLinks1 0..1 CodeableConcept "Kraft Bein links (5106)" """Erste Werte: Kraft der Extremitätenbewegung des linken Beines

ID: 2.16.840.1.113883.2.6.60.9.2.5106--20260921000000"""
* ErsteMesswerteUndBefunde.PupillenweiteRechts1 0..1 CodeableConcept "Pupillenweite rechts (5107)" """Erste Werte: Beurteilung der Pupillenweite rechts

ID: 2.16.840.1.113883.2.6.60.9.2.5107--20260921000000"""
* ErsteMesswerteUndBefunde.PupillenweiteLinks1 0..1 CodeableConcept "Pupillenweite links (5108)" """Erste Werte: Beurteilung der Pupillenweite links

ID: 2.16.840.1.113883.2.6.60.9.2.5108--20260921000000"""
* ErsteMesswerteUndBefunde.LichtreaktionRechts1 0..1 CodeableConcept "Lichtreaktion rechts (5109)" """Erste Werte: Beurteilung der Pupillenreaktion rechts

ID: 2.16.840.1.113883.2.6.60.9.2.5109--20260921000000"""
* ErsteMesswerteUndBefunde.LichtreaktionLinks1 0..1 CodeableConcept "Lichtreaktion links (5110)" """Erste Werte: Beurteilung der Pupillenreaktion links

ID: 2.16.840.1.113883.2.6.60.9.2.5110--20260921000000"""
* ErsteMesswerteUndBefunde.DiastolischerBlutdruck1 0..1 Quantity "Blutdruck diastolisch (5111)" """Zahl Erste Werte: Diastolischer Blutdruck Wertebereich: 0 bis 250

ID: 2.16.840.1.113883.2.6.60.9.2.5111--20260921000000"""
* ErsteMesswerteUndBefunde.SauerstoffsaettigungRaumluft1 0..1 CodeableConcept "SpO₂ bei Raumluft gemessen (5112)" """Erste Werte: Ja = Sauerstoffsättigung bei Raumluft gemessen, Nein = Sauerstoffsättigung unter O2-Gabe gemessen, leer = Wertung wie bei Raumluft-Messung

ID: 2.16.840.1.113883.2.6.60.9.2.5112--20260921000000"""
* ErsteMesswerteUndBefunde.HerzfrequenzRhythmisch1 0..1 CodeableConcept "Herzaktion rhythmisch (5113)" """Erste Werte: Ja = Herzaktion rhythmisch, Nein = Herzaktion arrhythmisch, leer = unbekannt

ID: 2.16.840.1.113883.2.6.60.9.2.5113--20260921000000"""
* ErsteMesswerteUndBefunde.qSOFA 0..1 Count "qSOFA-Score (5114)" """Wert des qSOFA bei Beginn des Einsatzes Wertebereich: 00 bis 03

ID: 2.16.840.1.113883.2.6.60.9.2.5114--20260921000000"""
* ErsteMesswerteUndBefunde.NEWS2Score 0..1 Count "NEWS2-Score (5115)" """NEWS2 Score-Wert für Sepsisverdacht zu Beginn des Einsatzes Wertebereich: 00 bis 20

ID: 2.16.840.1.113883.2.6.60.9.2.5115--20260921000000"""
* ErstbefundeVerlegung 1..1 BackboneElement "Erstbefunde Verlegung (5116)" """Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.
(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

ID: 2.16.840.1.113883.2.6.60.9.2.5116--20260921000000"""
* ErstbefundeVerlegung.VBeatmung 1..1 CodeableConcept "Beatmung bei Verlegung (5117)" """Beatmung (außer Heimbeatmung)

ID: 2.16.840.1.113883.2.6.60.9.2.5117--20260921000000"""
* ErstbefundeVerlegung.VBeatmungDetail 0..1 CodeableConcept "Differenzierte Beatmung (FiO₂ > 0,4) (5118)" """differenzierte Beatmung
Differenzierte Beatmung bedeutet FiO2 > 0,4.
Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Beatmung dokumentiert wurde.

ID: 2.16.840.1.113883.2.6.60.9.2.5118--20260921000000"""
* ErstbefundeVerlegung.KatecholaminPflicht 1..1 CodeableConcept "Katecholaminpflichtig (5119)" """Katecholaminpflichtigkeit

ID: 2.16.840.1.113883.2.6.60.9.2.5119--20260921000000"""
* ErstbefundeVerlegung.KatecholaminTherapie 0..1 CodeableConcept "Mehr als ein Katecholamin (5120)" """differenzierte Katecholamin-Therapie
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
* Diagnosen.DiagnoseSonstigeZNS 0..* string "Sonstige Diagnose ZNS (5132)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich ZNS- Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5132--20260921000000"""
* Diagnosen.DiagnoseSonstigeHerzKreislauf 0..* string "Sonstige Diagnose Herz-Kreislauf (5133)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Herz/Kreislauf-Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5133--20260921000000"""
* Diagnosen.DiagnoseSonstigeAtmung 0..* string "Sonstige Diagnose Atmung (5134)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Erkrankungen der Atmungsorgane

ID: 2.16.840.1.113883.2.6.60.9.2.5134--20260921000000"""
* Diagnosen.DiagnoseSonstigeAbdomen 0..* string "Sonstige Diagnose Abdomen (5135)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich abdominelle Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5135--20260921000000"""
* Diagnosen.DiagnoseSonstigePsychiatrie 0..* string "Sonstige Diagnose Psychiatrie (5136)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich psychiatrische Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5136--20260921000000"""
* Diagnosen.DiagnoseSonstigeStoffwechsel 0..* string "Sonstige Diagnose Stoffwechsel (5137)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Stoffwechsel- Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5137--20260921000000"""
* Diagnosen.DiagnoseSonstigePaediatrie 0..* string "Sonstige Diagnose Pädiatrie (5138)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich pädiatrische Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5138--20260921000000"""
* Diagnosen.DiagnoseSonstigeGynaekologie 0..* string "Sonstige Diagnose Gynäkologie (5139)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich gynäkologische Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5139--20260921000000"""
* Diagnosen.DiagnoseSonstigeSonstige 0..* string "Sonstige Diagnose, übrige (5140)" """Text, Zeichenlimit 200
Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich sonstiger Erkrankungen

ID: 2.16.840.1.113883.2.6.60.9.2.5140--20260921000000"""
* Diagnosen.Heimbeatmung 0..1 CodeableConcept "Heimbeatmung (5141)" """Ja = Heimbeatmung verfügbar bzw. genutzt, Nein = keine Heimbeatmung verfügbar bzw. genutzt, leer = unbekannt

ID: 2.16.840.1.113883.2.6.60.9.2.5141--20260921000000"""
* Diagnosen.Heimsauerstoff 0..1 CodeableConcept "Heimsauerstoff (5142)" """Ja = Heimsauerstoff verfügbar bzw. genutzt, Nein = kein Heimsauerstoff verfügbar bzw. genutzt, leer = unbekannt

ID: 2.16.840.1.113883.2.6.60.9.2.5142--20260921000000"""
* Diagnosen.Erstdiagnosen 0..1 string "Erstdiagnosen (Freitext) (5143)" """Text, Zeichenlimit 500
Raum für frei formulierbare Diagnosen und Symptome

ID: 2.16.840.1.113883.2.6.60.9.2.5143--20260921000000"""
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
* VerletzungenDetails.HelmPat 0..1 CodeableConcept "Helm getragen (5149)" """Helm Patient
Hat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?

ID: 2.16.840.1.113883.2.6.60.9.2.5149--20260921000000"""
* VerletzungenDetails.Penetrierend 0..* CodeableConcept "Penetrierende Verletzung (5150)" """Werteliste, ob und ggf. wo penetrierende Verletzungen vorliegen

ID: 2.16.840.1.113883.2.6.60.9.2.5150--20260921000000"""
* VerletzungenDetails.Instabil 0..* CodeableConcept "Instabile Verletzung (5151)" """Werteliste, ob und ggf. wo instabile Verletzungen vorliegen

ID: 2.16.840.1.113883.2.6.60.9.2.5151--20260921000000"""
* VerletzungenDetails.SensomotorDefizit 0..* CodeableConcept "Sensomotorisches Defizit (5152)" """Werteliste, ob und ggf. wo sensomotorische Defizite vorliegen

ID: 2.16.840.1.113883.2.6.60.9.2.5152--20260921000000"""
* VerletzungenDetails.Amputation 0..* CodeableConcept "Amputation (5153)" """Werteliste, ob und ggf. wo Amputationsverletzungen vorliegen

ID: 2.16.840.1.113883.2.6.60.9.2.5153--20260921000000"""
* VerletzungenDetails.Unfallhergang2 0..1 CodeableConcept "Unfallart (Zusatz) (5154)" """Werteliste zum Unfallhergang

ID: 2.16.840.1.113883.2.6.60.9.2.5154--20260921000000"""
* VerletzungenDetails.VerletzungenSonstige 0..1 string "Sonstige Verletzung (5155)" """Text, Zeichenlimit 200
Raum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren "sonstigen" Verletzung

ID: 2.16.840.1.113883.2.6.60.9.2.5155--20260921000000"""
* VerletzungenDetails.GewaltSonstige 0..1 string "Sonstige Gewalteinwirkung (5156)" """Text, Zeichenlimit 200
Raum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren "sonstigen" Gewalteinwirkung

ID: 2.16.840.1.113883.2.6.60.9.2.5156--20260921000000"""
* Scores 1..1 BackboneElement "Scores (5157)" """Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..
Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5157--20260921000000"""
* Scores.NACAScore 1..1 CodeableConcept "NACA-Score (5158)" """Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.

ID: 2.16.840.1.113883.2.6.60.9.2.5158--20260921000000"""
* Scores.MNACAScore 0..1 CodeableConcept "M-NACA-Score (berechnet) (5159)" """M-NACAScore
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
* RDMassnahmen.EKG12Kanal 0..* CodeableConcept "12-Kanal-EKG (5165)" """Dokumentation eines 12-Kanal-EKGs
Pflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese

ID: 2.16.840.1.113883.2.6.60.9.2.5165--20260921000000"""
* RDMassnahmen.Medizintechnik 1..* CodeableConcept "Medizintechnik (5166)" """Medizintechnik

ID: 2.16.840.1.113883.2.6.60.9.2.5166--20260921000000"""
* RDMassnahmen.LagTrans 1..* CodeableConcept "Lagerung und Rettungstechnik (5167)" """Lagerungs- und Rettungstechnik
Mit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.

ID: 2.16.840.1.113883.2.6.60.9.2.5167--20260921000000"""
* RDMassnahmen.DurchfHeilkundlMassn 0..* CodeableConcept "Eigenverantwortliche heilkundliche Maßnahmen (5168)" """Durchführung heilkundlicher Maßnahmen
Hiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint

ID: 2.16.840.1.113883.2.6.60.9.2.5168--20260921000000"""
* RDMassnahmen.Behandlungspfad 0..* CodeableConcept "Behandlungspfad (5169)" """Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)

ID: 2.16.840.1.113883.2.6.60.9.2.5169--20260921000000"""
* RDMassnahmen.Airway2 0..* CodeableConcept "Atemwegsmaßnahmen (Detail) (5170)" """Werteliste zu erweiterten Airway-Massnahmen (in Ergänzung zu Feld Airway)

ID: 2.16.840.1.113883.2.6.60.9.2.5170--20260921000000"""
* RDMassnahmen.EndotrachealGroesse 0..1 Quantity "Tubusgröße (5171)" """Zahl, in mm, Format nn.n
Größe des Endotrachealtubus, falls dieser zur Anwendung kam (bei mehreren Intubationsversuchen wird der Tubus, der zur Beatmung endotracheal verblieb, genommen)

ID: 2.16.840.1.113883.2.6.60.9.2.5171--20260921000000"""
* RDMassnahmen.SauerstoffgabeLiterMin 0..1 Quantity "Sauerstoff (l/min) (5172)" """Zahl, in Liter, Format nn.n
Applizierte Menge Sauerstoff in Litern/Minute, falls dieser zur Anwendung kam

ID: 2.16.840.1.113883.2.6.60.9.2.5172--20260921000000"""
* RDMassnahmen.IntubationVersuchAnzahl 0..1 Count "Anzahl Intubationsversuche (5173)" """Zahl, Format nn
Anzahl Intubationsversuche, falls intubiert wurde

ID: 2.16.840.1.113883.2.6.60.9.2.5173--20260921000000"""
* RDMassnahmen.CirculationZugang2 0..* CodeableConcept "Vorhandene Zugänge (5174)" """Werteliste der bereits liegenden Zugänge

ID: 2.16.840.1.113883.2.6.60.9.2.5174--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag 0..* BackboneElement "Einzelner Gefäßzugang (5283)" """Ein einzelner Gefäßzugang mit Art, Ort, Seite, Größe und Anzahl. Die Gruppe wird je Zugang wiederholt.
Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt die Angaben zum Gefäßzugang als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt.

ID: 2.16.840.1.113883.2.6.60.9.2.5283--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangArt 0..1 CodeableConcept "Art Gefäßzugang (5175)" """Werteliste der vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge

ID: 2.16.840.1.113883.2.6.60.9.2.5175--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangArtSonstige 0..1 string "Art Gefäßzugang, sonstige (5176)" """Text, Zeichenlimit 50
Name eines in der Werteliste nicht aufgeführten, vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß- Zuganges

ID: 2.16.840.1.113883.2.6.60.9.2.5176--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangOrt 0..1 CodeableConcept "Ort Gefäßzugang (5177)" """Werteliste der Orte, an denen die vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge in den Patienten eingebracht wurden

ID: 2.16.840.1.113883.2.6.60.9.2.5177--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangOrtSonstige 0..1 string "Ort Gefäßzugang, sonstiger (5178)" """Text, Zeichenlimit 50
Name eines Ortes, der in der Liste der Gefäß-Zugangs-Lokalisation nicht aufgeführt wird, an dem vom Dokumentierenden bzw. in seiner Verantwortung ein Gefäß-Zugänge gelegt wurde

ID: 2.16.840.1.113883.2.6.60.9.2.5178--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangSeite 0..1 CodeableConcept "Seite Gefäßzugang (5179)" """Körperseite an der der Zugang eingebracht wurde bei unpaariger Zugangsoption (z.B. Kopf) wird 03 gewählt

ID: 2.16.840.1.113883.2.6.60.9.2.5179--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangGroesse 0..1 CodeableConcept "Größe Gefäßzugang (5180)" """Größe des dokumentierten Zuganges

ID: 2.16.840.1.113883.2.6.60.9.2.5180--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangGroesseSonstige 0..1 string "Größe Gefäßzugang, sonstige (5181)" """Text, Zeichenlimit: 50, Einheit: G (Durchmesser)
Größe des dokumentierten Zuganges falls in der Liste ZugangGröße nicht aufgeführt

ID: 2.16.840.1.113883.2.6.60.9.2.5181--20260921000000"""
* RDMassnahmen.GefaesszugangEintrag.ZugangAnzahl 0..1 Count "Anzahl Gefäßzugänge (5182)" """Zahl, Format nn
Anzahl vom Dokumentierenden gelegte Zugänge insgesamt

ID: 2.16.840.1.113883.2.6.60.9.2.5182--20260921000000"""
* RDMassnahmen.ZugangErschwert 0..1 CodeableConcept "Zugang erschwert (5183)" """Werteliste zum erschwerten endotrachealzugang

ID: 2.16.840.1.113883.2.6.60.9.2.5183--20260921000000"""
* RDMassnahmen.Beatmung 0..1 CodeableConcept "Beatmungsform (5184)" """Werteliste zur Art der Beatmung

ID: 2.16.840.1.113883.2.6.60.9.2.5184--20260921000000"""
* RDMassnahmen.BeatmungFiO2 0..1 decimal "FiO₂ maximal (5185)" """Zahl
maximale O2-Konzentration bei Beatmung während des Einsatzes

ID: 2.16.840.1.113883.2.6.60.9.2.5185--20260921000000"""
* RDMassnahmen.BeatmungAF 0..1 Quantity "Beatmungsfrequenz maximal (5186)" """Zahl
Maximale Atemfrequenz bei Beatmung (assistiert oder kontrolliert) während des Einsatzes

ID: 2.16.840.1.113883.2.6.60.9.2.5186--20260921000000"""
* RDMassnahmen.BeatmungAMV 0..1 Quantity "Atemminutenvolumen maximal (5187)" """Zahl, L/Min
Maximales Atemminutenvolumen bei Beatmung während des Einsatzes

ID: 2.16.840.1.113883.2.6.60.9.2.5187--20260921000000"""
* RDMassnahmen.BeatmungPEEP 0..1 Quantity "PEEP maximal (5188)" """Zahl, mBar
Maximaler PEEP bei Beatmung während des Einsatzes

ID: 2.16.840.1.113883.2.6.60.9.2.5188--20260921000000"""
* RDMassnahmen.BeatmungPmax 0..1 Quantity "Spitzendruck maximal (5189)" """Zahl, mBar
Maximaler Spitzendruck bei Beatmung während des Einsatzes

ID: 2.16.840.1.113883.2.6.60.9.2.5189--20260921000000"""
* RDMassnahmen.DefiArtGeraet 0..* CodeableConcept "Art des Defibrillators (5190)" """Werteliste für die Art der eingesetzten Defibrillatoren

ID: 2.16.840.1.113883.2.6.60.9.2.5190--20260921000000"""
* RDMassnahmen.DefiSchockZ1 0..1 dateTime "Zeitpunkt erster Schock (5191)" """Angabe von Datum und Uhrzeit
Zeitpunkt der ersten Schockapplikation

ID: 2.16.840.1.113883.2.6.60.9.2.5191--20260921000000"""
* RDMassnahmen.DefiSchockAnzahl 0..1 Count "Anzahl Schocks (5192)" """Zahl, Format nn
Anzahl der abgegebenen Schocks (Kardioversion plus Defibrillation)

ID: 2.16.840.1.113883.2.6.60.9.2.5192--20260921000000"""
* RDMassnahmen.DefiSchockEnergie 0..1 Quantity "Energie maximal (5193)" """Zahl, Format nnn
Maximale Energie der abgegebenen Schocks

ID: 2.16.840.1.113883.2.6.60.9.2.5193--20260921000000"""
* RDMassnahmen.MassnahmenWeitere 0..* CodeableConcept "Weitere Maßnahmen (5194)" """Weitere durchgeführte Maßnahmen

ID: 2.16.840.1.113883.2.6.60.9.2.5194--20260921000000"""
* RDMassnahmen.MassnahmenLagerungSonstige 0..1 string "Lagerung, sonstige (5195)" """Text, Zeichenlimit 200
Lagerungsmethoden bzw. eingesetzte Lagerungshilfsmitteln

ID: 2.16.840.1.113883.2.6.60.9.2.5195--20260921000000"""
* RDMassnahmen.MassnahmenSpritzenpumpenAnzahl 0..1 Count "Anzahl Spritzenpumpen (5196)" """Zahl, Format nn
Anzahl eingesetzter Spritzenpumpen

ID: 2.16.840.1.113883.2.6.60.9.2.5196--20260921000000"""
* RDMassnahmen.MassnahmenSonstige 0..1 string "Sonstige Maßnahmen (5197)" """Text, Zeichenlimit 200
Weitere eingesetzte Massnahmen, die in den Wertelsiten und Feldern im Massnahmen-Kapitel nicht vorgesehen sind.

ID: 2.16.840.1.113883.2.6.60.9.2.5197--20260921000000"""
* RDMassnahmen.DurchfHeilkundlMassnText 0..1 string "Heilkundliche Maßnahmen (Freitext) (5198)" """Text, Zeichenlimit 200
Medikation, die im Rahmen der Durchführung heilkundlicher Maßnahmen vom Rettungsdienst ohne Arzt gegeben wurde

ID: 2.16.840.1.113883.2.6.60.9.2.5198--20260921000000"""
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
* MedikamentoeseTherapie.MedikamentengabeEintrag.MedikamentengabeDosis 0..1 string "Dosis (5202)" """Text, Zeichenlimit 20
Dosis der Medikamentengabe inklusive Einheit

ID: 2.16.840.1.113883.2.6.60.9.2.5202--20260921000000"""
* MedikamentoeseTherapie.InfusionsgabeEintrag 1..* BackboneElement "Einzelne Infusionsgabe (5282)" """Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.
Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

ID: 2.16.840.1.113883.2.6.60.9.2.5282--20260921000000"""
* MedikamentoeseTherapie.InfusionsgabeEintrag.Infusionsgabe 1..1 CodeableConcept "Infusionen (5201)" """Medikamentencodes für Art der Infusion und Applikationsweg
Nur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

ID: 2.16.840.1.113883.2.6.60.9.2.5201--20260921000000"""
* MedikamentoeseTherapie.InfusionsgabeEintrag.InfusionsgabeMenge 0..1 string "Infusionsmenge (5203)" """Text, Zeichenlimit 20
Menge der Infusionsgabe in ml

ID: 2.16.840.1.113883.2.6.60.9.2.5203--20260921000000"""
* MedikamentoeseTherapie.Lysetherapie 0..1 CodeableConcept "Lysetherapie (5204)" """Werteliste

ID: 2.16.840.1.113883.2.6.60.9.2.5204--20260921000000"""
* MedikamentoeseTherapie.LysetherapieBeginn 0..1 dateTime "Beginn Lysetherapie (5205)" """Angabe von Datum und Uhrzeit
Datum und Uhrzeit - wenn Lysetherapiebeginn nicht bekannt leer

ID: 2.16.840.1.113883.2.6.60.9.2.5205--20260921000000"""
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
* AbschlussBefundeBT.SoSiTransport 0..1 CodeableConcept "Sondersignal bei Transport (5220)" """Sondersignal bei Transport:
Sondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.
Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5220--20260921000000"""
* AbschlussBefundeBT.OrtPatUeberg 1..1 CodeableConcept "Übergabeort (5221)" """Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.
15 = Einsatzstelle zutreffend.

ID: 2.16.840.1.113883.2.6.60.9.2.5221--20260921000000"""
* AbschlussBefundeBT.ZeitWerte2 0..1 dateTime "Zeitpunkt Abschlussbefund (5222)" """Angabe von Datum und Uhrzeit
Zeit zu der begonnen wurde, die die abschließenden Werte des Kapitels AbschließendeMesswerteNeuro erfasst wurden

ID: 2.16.840.1.113883.2.6.60.9.2.5222--20260921000000"""
* AbschlussBefundeBT.NeurologieVerlauf 0..* CodeableConcept "Neurologischer Verlauf (5223)" """Abschließende Werte: Werteliste zum Neurologischen Verlauf

ID: 2.16.840.1.113883.2.6.60.9.2.5223--20260921000000"""
* AbschlussBefundeBT.GCSWert2 0..1 Count "GCS-Summe (5224)" """Zahl
Abschließende Werte: GCS-Summe

ID: 2.16.840.1.113883.2.6.60.9.2.5224--20260921000000"""
* AbschlussBefundeBT.NeurologischeAuffaelligkeitenSonstige2 0..1 string "Sonstige neurologische Auffälligkeiten (5225)" """Text, Zeichenlimit 200
Abschließende Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.

ID: 2.16.840.1.113883.2.6.60.9.2.5225--20260921000000"""
* AbschlussBefundeBT.ExtremitaetenbewegungArmRechts2 0..1 CodeableConcept "Kraft Arm rechts (5226)" """Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm

ID: 2.16.840.1.113883.2.6.60.9.2.5226--20260921000000"""
* AbschlussBefundeBT.ExtremitaetenbewegungArmLinks2 0..1 CodeableConcept "Kraft Arm links (5227)" """Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm

ID: 2.16.840.1.113883.2.6.60.9.2.5227--20260921000000"""
* AbschlussBefundeBT.ExtremitaetenbewegungBeinRechts2 0..1 CodeableConcept "Kraft Bein rechts (5228)" """Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein

ID: 2.16.840.1.113883.2.6.60.9.2.5228--20260921000000"""
* AbschlussBefundeBT.ExtremitaetenbewegungBeinLinks2 0..1 CodeableConcept "Kraft Bein links (5229)" """Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein

ID: 2.16.840.1.113883.2.6.60.9.2.5229--20260921000000"""
* AbschlussBefundeBT.PupillenweiteRechts2 0..1 CodeableConcept "Pupillenweite rechts (5230)" """Abschließende Werte: Beurteilung der Pupillenweite rechts

ID: 2.16.840.1.113883.2.6.60.9.2.5230--20260921000000"""
* AbschlussBefundeBT.PupillenweiteLinks2 0..1 CodeableConcept "Pupillenweite links (5231)" """Abschließende Werte: Beurteilung der Pupillenweite links

ID: 2.16.840.1.113883.2.6.60.9.2.5231--20260921000000"""
* AbschlussBefundeBT.LichtreaktionRechts2 0..1 CodeableConcept "Lichtreaktion rechts (5232)" """Abschließende Werte: Beurteilung der Lichtreaktion rechts

ID: 2.16.840.1.113883.2.6.60.9.2.5232--20260921000000"""
* AbschlussBefundeBT.LichtreaktionLinks2 0..1 CodeableConcept "Lichtreaktion links (5233)" """Abschließende Werte: Beurteilung der Lichtreaktion links

ID: 2.16.840.1.113883.2.6.60.9.2.5233--20260921000000"""
* AbschlussBefundeBT.DiastolischerBlutdruck2 0..1 Quantity "Blutdruck diastolisch (5234)" """Zahl Abschließende Werte: Diastolischer Blutdruck Wertebereich: 0 bis 250

ID: 2.16.840.1.113883.2.6.60.9.2.5234--20260921000000"""
* AbschlussBefundeBT.SauerstoffsaettigungRaumluft2 0..1 CodeableConcept "SpO₂ bei Raumluft gemessen (5235)" """Abschließende Werte: wurde die Sättigung unter Raumluft gemessen?

ID: 2.16.840.1.113883.2.6.60.9.2.5235--20260921000000"""
* AbschlussBefundeBT.HerzfrequenzRhythmisch2 0..1 CodeableConcept "Herzaktion rhythmisch (5236)" """Abschließende Werte: waren die Herzraktionen rhythmisch?

ID: 2.16.840.1.113883.2.6.60.9.2.5236--20260921000000"""
* AbschlussBefundeBT.OrtPatUebergSonstige 0..1 string "Übergabeort, sonstiger (5237)" """Text, Zeichenlimit 200
Abschließende Werte: wo fand die Patientenübergabe statt?

ID: 2.16.840.1.113883.2.6.60.9.2.5237--20260921000000"""
* AbschlussBefundeBT.UebergVerzoegert 0..1 CodeableConcept "Übergabe verzögert (5238)" """Abschließende Werte: wurde die Patientenübergabe verzögert?

ID: 2.16.840.1.113883.2.6.60.9.2.5238--20260921000000"""
* AbschlussBefundeBT.UebergName 0..1 string "Übernehmende Person (5239)" """Text, Zeichenlimit 75
Abschließende Werte: Klarname der Person, an die die Patientin/der Patient übergeben wurde

ID: 2.16.840.1.113883.2.6.60.9.2.5239--20260921000000"""
* AbschlussBefundeBT.Bemerkungen 0..1 markdown "Bemerkungen (5240)" """Langtext, Zeichenlimit 2000
Abschließende Werte: Bemerkungen

ID: 2.16.840.1.113883.2.6.60.9.2.5240--20260921000000"""
* AbschlussBefundeBTAV 0..1 BackboneElement "Abschlussbefunde bei Transport und ambulanter Versorgung (5241)" """Abschlussbefunde bei Transport und ambulanter Versorgung
Pflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat

ID: 2.16.840.1.113883.2.6.60.9.2.5241--20260921000000"""
* AbschlussBefundeBTAV.Blutzuckerwert2 0..1 Quantity "Blutzucker (letzter Wert) (5242)" """Blutzucker; Messwert in mg/dl bzw. mmol/l Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999 Wertebereich: 0 bis 900 bei Einheit mg/dl Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

ID: 2.16.840.1.113883.2.6.60.9.2.5242--20260921000000"""
* AbschlussBefundeBTAV.EtCO2Wert2 0..1 Quantity "etCO₂ (letzter Wert) (5243)" """etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen): Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999. Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert. Wertebereich: 0 bis 120

ID: 2.16.840.1.113883.2.6.60.9.2.5243--20260921000000"""
* Zielklinik 1..1 BackboneElement "Zielklinik (5244)" """Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.
Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.
Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird

ID: 2.16.840.1.113883.2.6.60.9.2.5244--20260921000000"""
* Zielklinik.NummerZK 1..1 Identifier "Kennung Zielklinik (5245)" """Kennung der Zielklinik Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit "0" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik. Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich. Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden. 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW 770000000-779999999 = Standortnummer

ID: 2.16.840.1.113883.2.6.60.9.2.5245--20260921000000"""
* Zielklinik.AnmeldungPatient 0..1 CodeableConcept "Voranmeldung erfolgt (5246)" """Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt. Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal. Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

ID: 2.16.840.1.113883.2.6.60.9.2.5246--20260921000000"""
* Zielklinik.AnmeldungWo 0..1 CodeableConcept "Voranmeldung bei Ressource (5247)" """Werteliste zur speziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert

ID: 2.16.840.1.113883.2.6.60.9.2.5247--20260921000000"""
* Zielklinik.AnmeldungWoSonstige 0..1 string "Voranmeldung, sonstige Ressource (5248)" """Text, Zeichenlimit 200
Speziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert aber in der zugehörigen Liste nicht aufgeführt ist

ID: 2.16.840.1.113883.2.6.60.9.2.5248--20260921000000"""
* Zielklinik.Transportziel 0..1 string "Transportziel (Freitext) (5249)" """Text, Zeichenlimit 200
Name des Transportziels, ggf. mit Adresse

ID: 2.16.840.1.113883.2.6.60.9.2.5249--20260921000000"""
* EinsatzBesonderheiten 1..1 BackboneElement "Einsatzbesonderheiten (5250)" """Kapitel Einsatzbesonderheiten

ID: 2.16.840.1.113883.2.6.60.9.2.5250--20260921000000"""
* EinsatzBesonderheiten.Einsatzbesonderheiten 1..* CodeableConcept "Einsatzbesonderheiten (5251)" """Einsatzbesonderheiten Abweichung von medizinischen Standards, Abweichung vom Zeitablauf, erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze

ID: 2.16.840.1.113883.2.6.60.9.2.5251--20260921000000"""
* EinsatzBesonderheiten.PreEmergencyStatus 0..1 CodeableConcept "Zustand vor dem Notfall (5252)" """Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.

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
* ReanimationDetails.SPORT 0..1 CodeableConcept "Zusammenhang mit Sport (5258)" """Zusammenhang mit sportlicher Aktivität:
Besteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?

ID: 2.16.840.1.113883.2.6.60.9.2.5258--20260921000000"""
* ReanimationDetails.ZEOFR 0..1 dateTime "Eintreffen First Responder (5259)" """Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit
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
* ReanimationDetails.ZDEFI1 0..1 dateTime "Zeitpunkt erste Defibrillation (5264)" """Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit
Zeitpunkt der ersten Defibrillation.
Pflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

ID: 2.16.840.1.113883.2.6.60.9.2.5264--20260921000000"""
* ReanimationDetails.ZROSC1 0..1 dateTime "Zeitpunkt erster ROSC (5265)" """Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit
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
* ReanimationDetails.ZTOD 0..1 dateTime "Ende der Reanimationsmaßnahmen (5268)" """Zeitpunkt TOD; Angabe von Datum und Uhrzeit
Beendigungszeitpunkt der Reanimationsmaßnahmen.

ID: 2.16.840.1.113883.2.6.60.9.2.5268--20260921000000"""
* ReanimationDetails.ReanimationJa 0..1 CodeableConcept "Reanimationsverlauf (5269)" """Werteliste ob und mit welchem Erfolg eine Reanimation erfolgte

ID: 2.16.840.1.113883.2.6.60.9.2.5269--20260921000000"""
* ReanimationDetails.ReanimationFeedback 0..1 CodeableConcept "Feedbacksystem eingesetzt (5270)" """Ja = Ein Feedbacksystem wurde eingesetzt, Nein = Es wurde kein Feedbacksystem eingesetzt, Leer = wie Nein

ID: 2.16.840.1.113883.2.6.60.9.2.5270--20260921000000"""
* ReanimationDetails.ReanimationTelefon 0..1 CodeableConcept "Telefonreanimation (5271)" """Ja = Telefonreanimation wurde eingesetzt, Nein = Telefonreanimation wurde nicht eingesetzt, Leer = wie Nein

ID: 2.16.840.1.113883.2.6.60.9.2.5271--20260921000000"""
* ReanimationDetails.ReanimationNein 0..1 CodeableConcept "Grund keine Reanimation (5272)" """Werteliste, warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde

ID: 2.16.840.1.113883.2.6.60.9.2.5272--20260921000000"""
* ReanimationDetails.ReanimationNeinSonstige 0..1 string "Grund keine Reanimation, sonstiger (5273)" """Text, Zeichenlimit 200
Text warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde, wenn Wert in zugehöriger Werteliste nicht enthalten ist

ID: 2.16.840.1.113883.2.6.60.9.2.5273--20260921000000"""
* ReanimationDetails.UrsacheSonstige 0..1 string "Ursache, sonstige (5274)" """Text, Zeichenlimit 200
Vermutete Ursache des Kreislaufstillstands, wenn in der zugehörigen Werteliste nicht angegeben

ID: 2.16.840.1.113883.2.6.60.9.2.5274--20260921000000"""
* ReanimationDetails.KollapsBeobachtetSonstige 0..1 string "Kollaps beobachtet durch, sonstige (5275)" """Text, Zeichenlimit 200
Angabe zur Person, die den Kollaps beobachtet hat, wenn in den zugehörigen Feldern nicht aufgelistet

ID: 2.16.840.1.113883.2.6.60.9.2.5275--20260921000000"""
* ReanimationDetails.BeginnHDMSonstige 0..1 string "Herzdruckmassage begonnen durch, sonstige (5276)" """Text, Zeichenlimit 200
Angabe zur Person, die mit der Reanimation begonnen hat, wenn in den zugehörigen Feldern nicht aufgelistet

ID: 2.16.840.1.113883.2.6.60.9.2.5276--20260921000000"""
* ReanimationDetails.ErsteDefiSonstige 0..1 string "Erste Defibrillation durch, sonstige (5277)" """Text, Zeichenlimit 200
Angabe zur Person, die die erste Defibrillation durchgeführt hat, wenn in den zugehörigen Feldern nicht aufgelistet

ID: 2.16.840.1.113883.2.6.60.9.2.5277--20260921000000"""
* ReanimationDetails.TodInfo 0..* CodeableConcept "Todesumstände (5278)" """Werteliste zu Todeszeitpunkt und Ort des Todes

ID: 2.16.840.1.113883.2.6.60.9.2.5278--20260921000000"""
* ReanimationDetails.TodArt 0..1 CodeableConcept "Todesart (5279)" """Werteliste zur Todesart

ID: 2.16.840.1.113883.2.6.60.9.2.5279--20260921000000"""
* ReanimationDetails.TodZeit 0..1 dateTime "Todeszeitpunkt (5280)" """Angabe von Datum und Uhrzeit
Zeitpunkt des Todes (Festlegung durch Arzt der die ggf. vorläufige oder endgültige Leichenschau macht)

ID: 2.16.840.1.113883.2.6.60.9.2.5280--20260921000000"""
