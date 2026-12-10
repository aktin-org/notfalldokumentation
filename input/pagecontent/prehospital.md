### Präklinische Notfalldokumentation: Hintergrund und Umsetzung

Diese Seite beschreibt, woher das DIVI-Notfalleinsatzprotokoll und der Minimale Notfalldatensatz (MIND) kommen, wie beide bisher übertragen werden und wie ihre Inhalte schrittweise in die AKTIN Akte „Notfalldokumentation“ überführt werden. Die Transaktionen und ihre Datenelemente stehen auf der Seite [Datenmodelle und Szenarien](scenarios.html#praeklinik).

Grundlage ist die Spezifikation MIND 7.1 und DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Ergänzend stützt sich die Seite auf die Publikation von Reng und Mitautoren, die die Harmonisierung zur Version 7.0 beschreibt.

#### Zwei Sichten mit unterschiedlicher Zielsetzung

Das DIVI-Notfalleinsatzprotokoll ist ein Formular für die patientenbezogene Primärdokumentation, der MIND eine Datensatzdefinition für die pseudonymisierte, vergleichende Auswertung. Die Spezifikation formuliert diesen Unterschied im Vorwort: Beim MIND steht der standortübergreifende Datenvergleich durch einen einheitlichen, pseudonymisierten Export im Vordergrund, beim DIVI-Notfalleinsatzprotokoll eine vollständige, patientenbezogene, rechtssichere Dokumentation.

| Merkmal | DIVI-Notfalleinsatzprotokoll | MIND |
|---|---|---|
| Art | Formular mit hinterlegtem Datensatz, auf Papier, elektronisch oder hybrid | Datensatzdefinition ohne eigenes Formular |
| Personenbezug | Personenbezogen: Name, Geburtsdatum, Wohnadresse, Versicherung | Pseudonymisiert, personenidentifizierende Felder im Export ausgeschlossen |
| Umfang | Vollständige Einsatzdokumentation | Minimaldatensatz, seit MIND3 modular aus Basismodul und Zusatzmodulen |
| Primärer Zweck | Arbeitsdokument, Übergabe, forensische Absicherung | Externe Qualitätssicherung, Kennzahlen, Register |
| Herausgeber | DIVI, heute über die Sektion Notfalldokumentation | DIVI, heute über die Sektion Notfalldokumentation. In Baden-Württemberg von der SQR-BW als Exportspezifikation verbindlich gemacht |
{:.grid}

Aus dieser Aufgabenteilung folgen die abweichenden Felder. Personalien und Freitexte gibt es nur im DIVI-Notfalleinsatzprotokoll. Leitstellenzeiten, Projekt-ID, Softwarekennung und die Module für arztbegleitete Verlegungen in Baden-Württemberg gibt es nur im MIND.

#### Entwicklungsgeschichte

Das DIVI-Notarzteinsatzprotokoll wurde 1991 als bundeseinheitliches Protokoll eingeführt, 1994 folgte das DIVI-Rettungsdienstprotokoll. Der MIND entstand 1996 als „Minimaler Notarztdatensatz“ für die einheitliche Auswertung dieser Dokumentation. Seitdem wurden beide Linien mehrfach aufeinander abgestimmt, aber getrennt versioniert.

Zwischen 2003 und 2013 folgten die Versionen beider Linien kurz aufeinander: MIND2 (2003) und DIVI 4.2 (2004), MIND3 (2011) und DIVI 5.0 (2013). Mit MIND3 wurde der Datensatz in „Minimaler Notfalldatensatz“ umbenannt, weil er seitdem auch Einsätze ohne Notärztin oder Notarzt sowie Interhospitaltransporte abdeckt. Danach entwickelte die SQR-BW den MIND in Baden-Württemberg als Exportspezifikation weiter, während die DIVI 2021 die Version 6.0 als Notfalleinsatzprotokoll für Notarzt und Rettungsdienst herausgab. Die Harmonisierung beider Linien zur Version 7.0 ging von der Version 6.1 des Protokolls und MIND 4.0 aus. Die Version 7.0 entstand 2025/2026. Der Sprung auf die Versionsnummer 7 ist bewusst gewählt: Er soll nach außen sichtbar machen, dass mit dieser Version der harmonisierte Datensatz entstanden ist. Zwischenversionen gibt es nicht, weder ein DIVI-Protokoll oberhalb von 6.1 noch einen MIND 5 oder 6. Maßgeblich ist heute die Version 7.1.2 (7.1 R2) vom 21.09.2026.

#### Der harmonisierte Datensatz

Seit der Version 7.0 führen beide Datensätze eine gemeinsame Versionsnummer und einen Gesamtdatensatz mit 262 Feldern. Laut Vorwort der Spezifikation existiert kein eigenständiger Datensatz nur für das DIVI-Notfalleinsatzprotokoll mehr.

**Die Harmonisierung erarbeitete eine nationale Expertengruppe.** Unter Leitung der DIVI-Sektion Notfalldokumentation haben Vertreterinnen und Vertreter von Universitätsklinika, universitären Instituten und der SQR-BW seit März 2024 den Kerndatensatz „Präklinische Notfalldokumentation“ konsentiert. Urheber des Datensatzes sind die Autorinnen und Autoren, die Rechte liegen bei der DIVI-Sektion Notfalldokumentation.

**Die Spezifikation kennzeichnet jedes Feld nach seiner Zugehörigkeit.** Von den 262 Feldern gehören 96 zu beiden Sichten (DM), 139 nur zum DIVI-Notfalleinsatzprotokoll (D) und 27 nur zum MIND (M). Das DIVI-Notfalleinsatzprotokoll umfasst damit 235 Felder, der MIND 123. Keine der beiden Sichten enthält die andere.

**Die Harmonisierung hat widersprüchliche Codes aufgelöst.** Reng und Mitautoren nennen als Beispiel das Geschlecht: Der MIND kodierte 00 bis 03, das DIVI-Protokoll 1 und 2 ohne „divers“. Abgeglichen wurde der Datensatz mit dem Deutschen Reanimationsregister, dem Standardbogen des TraumaRegister DGU und dem Notfallregister Bayern.

#### Bisherige Übertragung und ihre Grenzen

Beide Datensätze werden bisher als XML übertragen. Das DIVI-Protokoll 6.0 nutzt ein generisches Metamodell, der MIND eine flache XSD mit sprechenden Feldnamen für den Export in eine Auswertung. Für die Version 7.0 beschreiben Reng und Mitautoren eine einheitliche XSD für den Kerndatensatz.

**Der Export arbeitet mit Sonderwerten im Wertebereich.** Jedes MIND-Feld ist im Export befüllt. Leere optionale Felder erhalten einen technischen Default, etwa `-2`, `222:00` oder `1902-02-02T22:00:00.000+01:00`. Fachliche Sonderwerte stehen im selben Feld wie die Messwerte, zum Beispiel `-1` für „nicht gemessen“ oder `99` für „nicht beurteilbar“. Ein Feld für den systolischen Blutdruck trägt damit entweder einen Messwert oder einen Kode, den jedes empfangende System gesondert auswerten muss. Dieses Verfahren stammt aus der statistischen Datenverarbeitung und ist dort bis heute verbreitet.

**Kombinierte Codes verbinden mehrere Aussagen.** In der Werteliste der Medikamente steht `1001iv` für die Gabe von Fentanyl auf intravenösem Weg. Wirkstoff und Applikationsweg lassen sich erst nach einer Zerlegung des Codes getrennt auswerten.

Für die Qualitätssicherung und für Register ist diese Form eingeführt, und der MIND-Export bleibt zunächst erhalten. Für die Weitergabe an die weiterbehandelnde Einrichtung ist sie nicht geeignet, weil dort klinische Systeme die Angaben ohne Kenntnis der Sonderregeln verarbeiten müssen.

#### Vorhaben: von der Erfassung in die AKTIN Akte

Die klinisch relevanten Angaben des Notfalleinsatzprotokolls werden schrittweise in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“ überführt. Damit stehen sie der Notaufnahme in derselben Form zur Verfügung wie die dort erhobenen Daten.

Der Weg hat vier Schritte:

1. **Erfassung.** Das Primärsystem des Einsatzteams erfasst die Daten nach dem [Questionnaire Erfassung Notfalleinsatzprotokoll](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.html). Die Antworten liegen als QuestionnaireResponse vor und tragen die Codes und Sonderwerte der Spezifikation unverändert. Felder mit Sonderwerten nehmen wie bisher Zahlen beziehungsweise Zeichenketten auf: Im Feld Herzfrequenz sind 67 Schläge pro Minute ebenso zulässig wie der Sonderwert -1. Das Questionnaire führt die Sonderwerte eines Feldes in einem Hilfetext auf.
2. **Transformation.** Skripte in der FHIR Mapping Language (FML) überführen die Antworten in FHIR-Ressourcen. Die Zielprofile bilden eine Synthese aus ISiK und den Anforderungen der Notfalldokumentation und werden mit dem Szenario Notaufnahme gemeinsam genutzt.
3. **Übersetzung.** ConceptMaps übersetzen die Codes der Spezifikation in Standardterminologien wie SNOMED CT.
4. **Auflösung der Sonderwerte.** Das FML-Mapping fängt die Sonderwerte auf und ersetzt sie durch die dafür vorgesehenen Elemente. Aus „nicht gemessen“ wird eine Observation ohne Wert mit `dataAbsentReason`, aus einem Grenzwert wie „größer 10 Sekunden“ ein Wert mit Komparator.

Am Beispiel der Medikation: Die Antwort `1001iv` im Feld Medikamente wird zu einer MedicationAdministration. Die ConceptMap [Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.html) liefert für `medicationCodeableConcept` den SNOMED-CT-Begriff 373492002 Fentanyl und den ATC-Code N02AB03. Die ConceptMap [Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.html) liefert für `dosage.route` den SNOMED-CT-Begriff 47625008 Intravenous route. Die Dosis aus dem Freitextfeld geht nach `dosage.text`.

Die Codes mit der Endung `xx` („vorbehandelt mit …, sämtliche Applikationsformen“) bezeichnen eine Vorbehandlung und keine Gabe im Einsatz. Sie haben keinen Applikationsweg und sind eher als MedicationStatement abzubilden.

#### Klinisch relevante Elemente und Prioritäten

Von den 262 Elementen der Transaktion [Erfassung Notfalleinsatzprotokoll](scenarios.html#notfalleinsatz) sind 200 als klinisch relevant gekennzeichnet. Sie tragen Angaben, die für die weitere Behandlung von Bedeutung sind und in die Akte gehören. Dazu zählen auch die Angaben zur Person und zum Kostenträger sowie die Zeitpunkte der Reanimation. Die übrigen 62 Elemente dienen der Einsatzorganisation, der Statistik und der Qualitätssicherung, zum Beispiel die Zeiten des Einsatzablaufs.

Die Umsetzung erfolgt in fünf Stufen. In ART-DECOR führt jedes klinisch relevante Element die Eigenschaft `clinical` mit der Stufe als Wert, zum Beispiel `priority-1`.

| Priorität | Kriterium | Elemente |
|---|---|---|
| 1 | Kern der Übergabe: Person, Symptombeginn, erste Messwerte und Befunde, Vitalparameter bei Übergabe, Verdachtsdiagnose, Medikation | 63 |
| 2 | Weitere kodierte Kernangaben, für die ein Zielprofil neu entsteht: Anamnese, Verletzungsmuster, Kernmaßnahmen, Abschlussbefunde, Eckdaten der Reanimation, Adresse und Kostenträger | 42 |
| 3 | Detailangaben zu den Stufen 1 und 2: Details zu Gefäßzugang, Beatmung und Defibrillation, Seitenbefunde bei Übergabe | 57 |
| 4 | Freitext-Ergänzungen („sonstige“) und Kontextangaben | 26 |
| 5 | Angaben nur der MIND-Sicht (Erstbefunde Verlegung) und Todesfeststellung | 12 |
{:.grid}

Die folgende Tabelle nennt für jedes der 200 Elemente die geplante FHIR-Ressource, das Zielprofil in der AKTIN Akte, die Priorität und Bemerkungen zur Umsetzung. „neu“ bedeutet, dass ein Zielprofil noch zu erstellen ist. Die Zuordnung ist ein Planungsstand und wird mit der Umsetzung fortgeschrieben.

| Nr. | Element/Feldname (Code) | Gruppe | FHIR-Ressource (Plan) | Zielprofil AKTIN Akte | Priorität | Bemerkungen |
|---|---|---|---|---|---|---|
| 5029 | Kollaps beobachtet<br/>`KollapsBeobachtet` | Rettungstechnische Daten | Observation | neu | 2 |  |
| 5039 | Symptombeginn länger als 24 h<br/>`SymptombeginnVor24h` | Zeiten Einsatzablauf | Condition.onset[x] (Zusatzangabe) | neu | 1 |  |
| 5040 | Zeitpunkt Symptombeginn<br/>`Symptombeginn` | Zeiten Einsatzablauf | Condition.onset[x] | neu | 1 |  |
| 5041 | Symptombeginn gesichert oder geschätzt<br/>`SymptombeginnGesichert` | Zeiten Einsatzablauf | Condition.onset[x] (Zusatzangabe) | neu | 1 |  |
| 5052 | Alter<br/>`Alter` | Patientendaten | Patient.birthDate oder Observation (Alter) | aktin-pr-patient | 1 |  |
| 5053 | Alter gesichert oder geschätzt<br/>`ValiditaetAlter` | Patientendaten | Patient.birthDate (Zusatzangabe) | aktin-pr-patient | 3 |  |
| 5054 | Geschlecht<br/>`Geschlecht` | Patientendaten | Patient.gender | aktin-pr-patient | 1 |  |
| 5055 | Nachname<br/>`PatName` | Patientendaten | Patient.name | aktin-pr-patient | 1 |  |
| 5056 | Pseudonym verwendet<br/>`PatPseudonym` | Patientendaten | Patient.name (Zusatzangabe) | aktin-pr-patient | 3 |  |
| 5057 | Vorname<br/>`PatVorname` | Patientendaten | Patient.name | aktin-pr-patient | 1 |  |
| 5058 | Geburtsdatum<br/>`PatGebDat` | Patientendaten | Patient.birthDate | aktin-pr-patient | 1 |  |
| 5059 | Geburtsdatum geschätzt<br/>`GebDatGeschaetzt` | Patientendaten | Patient.birthDate (Zusatzangabe) | aktin-pr-patient | 3 |  |
| 5060 | Wohnadresse Straße<br/>`Strasse` | Patientendaten | Patient.address | aktin-pr-patient | 2 |  |
| 5061 | Wohnadresse Postleitzahl<br/>`Plz` | Patientendaten | Patient.address | aktin-pr-patient | 2 |  |
| 5062 | Wohnadresse Ort<br/>`Ort` | Patientendaten | Patient.address | aktin-pr-patient | 2 |  |
| 5063 | Krankenkasse<br/>`Kasse` | Patientendaten | Coverage | aktin-pr-kostentrager | 2 |  |
| 5064 | Kassennummer<br/>`KasseNr` | Patientendaten | Coverage | aktin-pr-kostentrager | 2 |  |
| 5065 | Versichertennummer<br/>`VersNr` | Patientendaten | Coverage | aktin-pr-kostentrager | 2 |  |
| 5066 | Notfallgeschehen und Anamnese<br/>`Notfallgeschehen` | Patientendaten | Composition.section (Narrativ) | neu | 2 |  |
| 5067 | BMI unter 40<br/>`BMIunter40` | Patientendaten | Observation | neu | 4 |  |
| 5068 | Versorgungssituation vor dem Notfall<br/>`Versorgungssituation` | Patientendaten | Observation | neu | 3 |  |
| 5069 | Antikoagulation vor dem Notfall<br/>`AntikoagulanzienVorEreignis` | Patientendaten | MedicationStatement oder Observation | neu | 2 |  |
| 5070 | Ersthelfermaßnahmen<br/>`Ersthelfermassnahmen` | Patientendaten | Procedure | neu | 3 |  |
| 5071 | Dialysepflicht<br/>`Dialysepflichtigkeit` | Patientendaten | Condition oder Observation | neu | 3 |  |
| 5072 | Bekannte Infektiosität<br/>`Infektiositaet` | Patientendaten | Flag oder Condition | neu | 2 |  |
| 5073 | Vitale Probleme (cABCDE)<br/>`VitalProblem` | Patientendaten | Observation | neu | 2 |  |
| 5075 | Bewusstseinslage<br/>`Bewusstsein1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5076 | GCS<br/>`GlasgowComaScale1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5077 | Neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeiten1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5078 | Blutdruck systolisch<br/>`SystolischerBlutdruck1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-blutdruck | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5079 | EKG-Befund<br/>`EKGBefund1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5080 | Herzfrequenz<br/>`Herzfrequenz1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-herzfrequenz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5081 | Atemfrequenz<br/>`Atemfrequenz1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-atemfrequenz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5082 | Sauerstoffsättigung (SpO₂)<br/>`Sauerstoffsaettigung1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5083 | Rekapillarisierungszeit<br/>`Rekapillarisierungszeit` | Erste Messwerte und Befunde | Observation | neu | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5084 | Schmerz (NRS)<br/>`Schmerzempfinden1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-schmerz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5085 | Schmerz tolerabel<br/>`Schmerzerleben` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5086 | Blutzucker<br/>`Blutzuckerwert1` | Erste Messwerte und Befunde | Observation | neu | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5087 | Einheit Blutzucker<br/>`BlutzuckerEinheit` | Erste Messwerte und Befunde | Observation.valueQuantity (Einheit) | neu | 1 |  |
| 5088 | Körpertemperatur<br/>`Temperatur` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-korperkerntemperatur | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5089 | Atmung (klinisch)<br/>`Atmung1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5090 | Hautbefund<br/>`Hautbefunde` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5091 | Psychischer Zustand<br/>`Psyche1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5092 | Pupillenweite<br/>`Pupillenweite1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenweite | 1 |  |
| 5093 | Lichtreaktion<br/>`Lichtreaktion1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenreaktion | 1 |  |
| 5094 | etCO₂ unter Beatmung<br/>`EtCO2Wert1` | Erste Messwerte und Befunde | Observation | neu | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5095 | Zeitpunkt Erstbefund<br/>`ZeitErsteWerte` | Erste Messwerte und Befunde | Observation.effective[x] | neu | 1 |  |
| 5096 | GCS Augenöffnen<br/>`GCSAugenOeffnen1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5097 | GCS verbale Reaktion<br/>`GCSVerbaleReaktion1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5098 | GCS Motorik Arm rechts<br/>`GCSMotorischArmRechts1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5099 | GCS Motorik Arm links<br/>`GCSMotorischArmLinks1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5100 | GCS Motorik Bein rechts<br/>`GCSMotorischBeinRechts1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5101 | GCS Motorik Bein links<br/>`GCSMotorischBeinLinks1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5102 | Sonstige neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeitenSonstige1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5103 | Kraft Arm rechts<br/>`ExtremitaetenbewegungArmRechts1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5104 | Kraft Arm links<br/>`ExtremitaetenbewegungArmLinks1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5105 | Kraft Bein rechts<br/>`ExtremitaetenbewegungBeinRechts1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5106 | Kraft Bein links<br/>`ExtremitaetenbewegungBeinLinks1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5107 | Pupillenweite rechts<br/>`PupillenweiteRechts1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenweite | 1 |  |
| 5108 | Pupillenweite links<br/>`PupillenweiteLinks1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenweite | 1 |  |
| 5109 | Lichtreaktion rechts<br/>`LichtreaktionRechts1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenreaktion | 1 |  |
| 5110 | Lichtreaktion links<br/>`LichtreaktionLinks1` | Erste Messwerte und Befunde | Observation | aktin-pr-pupillenreaktion | 1 |  |
| 5111 | Blutdruck diastolisch<br/>`DiastolischerBlutdruck1` | Erste Messwerte und Befunde | Observation | aktin-pr-vitalsigns-blutdruck | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5112 | SpO₂ bei Raumluft gemessen<br/>`SauerstoffsaettigungRaumluft1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5113 | Herzaktion rhythmisch<br/>`HerzfrequenzRhythmisch1` | Erste Messwerte und Befunde | Observation | neu | 1 |  |
| 5114 | qSOFA-Score<br/>`qSOFA` | Erste Messwerte und Befunde | Observation | neu | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5115 | NEWS2-Score<br/>`NEWS2Score` | Erste Messwerte und Befunde | Observation | neu | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5117 | Beatmung bei Verlegung<br/>`VBeatmung` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5118 | Differenzierte Beatmung (FiO₂ > 0,4)<br/>`VBeatmungDetail` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5119 | Katecholaminpflichtig<br/>`KatecholaminPflicht` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5120 | Mehr als ein Katecholamin<br/>`KatecholaminTherapie` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5121 | Laufende Sedierung oder Narkose<br/>`FortlaufendSedierung` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5122 | Vigilanzminderung (GCS < 9)<br/>`VigilanzMinderung` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5123 | Invasive Blutdruckmessung<br/>`InvasivBlutdruck` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5124 | Spezielle Devices<br/>`SpezDevices` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5125 | Anzahl Perfusoren<br/>`AnzahlPerfusor` | Erstbefunde Verlegung | Observation | neu | 5 |  |
| 5131 | Verdachtsdiagnosen<br/>`Diagnose` | Diagnosen | Condition | neu, auf Basis ISiKDiagnose (vgl. aktin-pr-abschlussdiagnose) | 1 |  |
| 5132 | Sonstige Diagnose ZNS<br/>`DiagnoseSonstige_ZNS` | Diagnosen | Condition | neu | 4 |  |
| 5133 | Sonstige Diagnose Herz-Kreislauf<br/>`DiagnoseSonstige_HerzKreislauf` | Diagnosen | Condition | neu | 4 |  |
| 5134 | Sonstige Diagnose Atmung<br/>`DiagnoseSonstige_Atmung` | Diagnosen | Condition | neu | 4 |  |
| 5135 | Sonstige Diagnose Abdomen<br/>`DiagnoseSonstige_Abdomen` | Diagnosen | Condition | neu | 4 |  |
| 5136 | Sonstige Diagnose Psychiatrie<br/>`DiagnoseSonstige_Psychiatrie` | Diagnosen | Condition | neu | 4 |  |
| 5137 | Sonstige Diagnose Stoffwechsel<br/>`DiagnoseSonstige_Stoffwechsel` | Diagnosen | Condition | neu | 4 |  |
| 5138 | Sonstige Diagnose Pädiatrie<br/>`DiagnoseSonstige_Paediatrie` | Diagnosen | Condition | neu | 4 |  |
| 5139 | Sonstige Diagnose Gynäkologie<br/>`DiagnoseSonstige_Gynaekologie` | Diagnosen | Condition | neu | 4 |  |
| 5140 | Sonstige Diagnose, übrige<br/>`DiagnoseSonstige_Sonstige` | Diagnosen | Condition | neu | 4 |  |
| 5141 | Heimbeatmung<br/>`Heimbeatmung` | Diagnosen | DeviceUseStatement oder Observation | neu | 3 |  |
| 5142 | Heimsauerstoff<br/>`Heimsauerstoff` | Diagnosen | DeviceUseStatement oder Observation | neu | 3 |  |
| 5143 | Erstdiagnosen (Freitext)<br/>`Erstdiagnosen` | Diagnosen | Condition | neu | 2 |  |
| 5145 | Verletzungsmuster<br/>`Verletzungsmuster` | Verletzungen im Detail | Condition | neu | 2 |  |
| 5146 | Unfallursache<br/>`Unfallursache` | Verletzungen im Detail | Observation | aktin-pr-unfallursache | 2 |  |
| 5147 | Unfallmechanismus<br/>`Unfallmechanismus` | Verletzungen im Detail | Observation | neu | 2 |  |
| 5148 | Unfallhergang<br/>`Unfallhergang` | Verletzungen im Detail | Observation | neu | 2 |  |
| 5149 | Helm getragen<br/>`HelmPat` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5150 | Penetrierende Verletzung<br/>`Penetrierend` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5151 | Instabile Verletzung<br/>`Instabil` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5152 | Sensomotorisches Defizit<br/>`SensomotorDefizit` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5153 | Amputation<br/>`Amputation` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5154 | Unfallart (Zusatz)<br/>`Unfallhergang2` | Verletzungen im Detail | Observation | neu | 3 |  |
| 5155 | Sonstige Verletzung<br/>`VerletzungenSonstige` | Verletzungen im Detail | Condition | neu | 4 |  |
| 5156 | Sonstige Gewalteinwirkung<br/>`GewaltSonstige` | Verletzungen im Detail | Observation | neu | 4 |  |
| 5158 | NACA-Score<br/>`NACAScore` | Scores | Observation | neu | 2 |  |
| 5161 | Atemwegsmaßnahmen<br/>`Airway` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5162 | Atemunterstützung und Beatmung<br/>`Atemunterst` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5163 | Gefäßzugang<br/>`CirculationZugang` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5164 | Spezielle Maßnahmen<br/>`SpezMassn` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5165 | 12-Kanal-EKG<br/>`EKG12Kanal` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5166 | Medizintechnik<br/>`Medizintechnik` | Rettungsdienstliche Maßnahmen | DeviceUseStatement oder Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5167 | Lagerung und Rettungstechnik<br/>`LagTrans` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 2 |  |
| 5168 | Eigenverantwortliche heilkundliche Maßnahmen<br/>`DurchfHeilkundlMassn` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5170 | Atemwegsmaßnahmen (Detail)<br/>`Airway2` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5171 | Tubusgröße<br/>`EndotrachealGroesse` | Rettungsdienstliche Maßnahmen | Procedure (Device) | neu, auf Basis ISiKProzedur | 3 |  |
| 5172 | Sauerstoff (l/min)<br/>`SauerstoffgabeLiterMin` | Rettungsdienstliche Maßnahmen | MedicationAdministration oder Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5173 | Anzahl Intubationsversuche<br/>`IntubationVersuchAnzahl` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5174 | Vorhandene Zugänge<br/>`CirculationZugang2` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5175 | Art Gefäßzugang<br/>`ZugangArt` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5176 | Art Gefäßzugang, sonstige<br/>`ZugangArtSonstige` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5177 | Ort Gefäßzugang<br/>`ZugangOrt` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5178 | Ort Gefäßzugang, sonstiger<br/>`ZugangOrtSonstige` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5179 | Seite Gefäßzugang<br/>`ZugangSeite` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5180 | Größe Gefäßzugang<br/>`ZugangGroesse` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5181 | Größe Gefäßzugang, sonstige<br/>`ZugangGroesseSonstige` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5182 | Anzahl Gefäßzugänge<br/>`ZugangAnzahl` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5183 | Zugang erschwert<br/>`ZugangErschwert` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5184 | Beatmungsform<br/>`Beatmung` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5185 | FiO₂ maximal<br/>`BeatmungFiO2` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5186 | Beatmungsfrequenz maximal<br/>`BeatmungAF` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5187 | Atemminutenvolumen maximal<br/>`BeatmungAMV` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5188 | PEEP maximal<br/>`BeatmungPEEP` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5189 | Spitzendruck maximal<br/>`BeatmungPmax` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5190 | Art des Defibrillators<br/>`DefiArtGeraet` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5191 | Zeitpunkt erster Schock<br/>`DefiSchockZ1` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5192 | Anzahl Schocks<br/>`DefiSchockAnzahl` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5193 | Energie maximal<br/>`DefiSchockEnergie` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5194 | Weitere Maßnahmen<br/>`MassnahmenWeitere` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 3 |  |
| 5195 | Lagerung, sonstige<br/>`MassnahmenLagerungSonstige` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5196 | Anzahl Spritzenpumpen<br/>`MassnahmenSpritzenpumpenAnzahl` | Rettungsdienstliche Maßnahmen | Observation | neu, auf Basis ISiKProzedur | 3 |  |
| 5197 | Sonstige Maßnahmen<br/>`MassnahmenSonstige` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5198 | Heilkundliche Maßnahmen (Freitext)<br/>`DurchfHeilkundlMassnText` | Rettungsdienstliche Maßnahmen | Procedure | neu, auf Basis ISiKProzedur | 4 |  |
| 5200 | Medikamente<br/>`Medikamentengabe` | Medikamentöse Therapie | MedicationAdministration | neu, auf Basis ISiKMedikationsVerabreichung | 1 | Codes mit der Endung xx („vorbehandelt mit …“) bezeichnen eine Vorbehandlung und keine Gabe im Einsatz: MedicationStatement statt MedicationAdministration, ohne Applikationsweg. |
| 5201 | Infusionen<br/>`Infusionsgabe` | Medikamentöse Therapie | MedicationAdministration | neu, auf Basis ISiKMedikationsVerabreichung | 1 | Die Codes 3097xx und 3197xx („vorbehandelt mit …“) bezeichnen eine Vorbehandlung: MedicationStatement, ohne Applikationsweg. „Sonstige Infusion“ (3198) ist in der ConceptMap einer Darreichungsform zugeordnet und keinem Wirkstoff, die Zuordnung ist zu prüfen. |
| 5202 | Dosis<br/>`MedikamentengabeDosis` | Medikamentöse Therapie | MedicationAdministration | neu, auf Basis ISiKMedikationsVerabreichung | 1 |  |
| 5203 | Infusionsmenge<br/>`InfusionsgabeMenge` | Medikamentöse Therapie | MedicationAdministration | neu, auf Basis ISiKMedikationsVerabreichung | 1 |  |
| 5204 | Lysetherapie<br/>`Lysetherapie` | Medikamentöse Therapie | MedicationAdministration oder Procedure | neu | 2 |  |
| 5205 | Beginn Lysetherapie<br/>`LysetherapieBeginn` | Medikamentöse Therapie | MedicationAdministration oder Procedure | neu | 2 |  |
| 5207 | Bewusstseinslage<br/>`Bewusstsein2` | Abschlussbefunde bei Transport | Observation | neu | 2 |  |
| 5208 | GCS<br/>`GlasgowComaScale2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5209 | Neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeiten2` | Abschlussbefunde bei Transport | Observation | neu | 2 |  |
| 5210 | Blutdruck systolisch<br/>`SystolischerBlutdruck2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-blutdruck | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5211 | EKG-Befund<br/>`EKGBefund2` | Abschlussbefunde bei Transport | Observation | neu | 2 |  |
| 5212 | Herzfrequenz<br/>`Herzfrequenz2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-herzfrequenz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5213 | Atemfrequenz<br/>`Atemfrequenz2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-atemfrequenz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5214 | Sauerstoffsättigung (SpO₂)<br/>`Sauerstoffsaettigung2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5215 | Schmerz (NRS)<br/>`Schmerzempfinden2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-schmerz | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5216 | Atmung (klinisch)<br/>`Atmung2` | Abschlussbefunde bei Transport | Observation | neu | 2 |  |
| 5217 | Psychischer Zustand<br/>`Psyche2` | Abschlussbefunde bei Transport | Observation | neu | 2 |  |
| 5218 | Pupillenweite<br/>`Pupillenweite2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenweite | 2 |  |
| 5219 | Lichtreaktion<br/>`Lichtreaktion2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenreaktion | 2 |  |
| 5222 | Zeitpunkt Abschlussbefund<br/>`ZeitWerte2` | Abschlussbefunde bei Transport | Observation.effective[x] | neu | 1 |  |
| 5223 | Neurologischer Verlauf<br/>`NeurologieVerlauf` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5224 | GCS-Summe<br/>`GCSWert2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 |  |
| 5225 | Sonstige neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeitenSonstige2` | Abschlussbefunde bei Transport | Observation | neu | 4 |  |
| 5226 | Kraft Arm rechts<br/>`ExtremitaetenbewegungArmRechts2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5227 | Kraft Arm links<br/>`ExtremitaetenbewegungArmLinks2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5228 | Kraft Bein rechts<br/>`ExtremitaetenbewegungBeinRechts2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5229 | Kraft Bein links<br/>`ExtremitaetenbewegungBeinLinks2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5230 | Pupillenweite rechts<br/>`PupillenweiteRechts2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenweite | 3 |  |
| 5231 | Pupillenweite links<br/>`PupillenweiteLinks2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenweite | 3 |  |
| 5232 | Lichtreaktion rechts<br/>`LichtreaktionRechts2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenreaktion | 3 |  |
| 5233 | Lichtreaktion links<br/>`LichtreaktionLinks2` | Abschlussbefunde bei Transport | Observation | aktin-pr-pupillenreaktion | 3 |  |
| 5234 | Blutdruck diastolisch<br/>`DiastolischerBlutdruck2` | Abschlussbefunde bei Transport | Observation | aktin-pr-vitalsigns-blutdruck | 1 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5235 | SpO₂ bei Raumluft gemessen<br/>`SauerstoffsaettigungRaumluft2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5236 | Herzaktion rhythmisch<br/>`HerzfrequenzRhythmisch2` | Abschlussbefunde bei Transport | Observation | neu | 3 |  |
| 5240 | Bemerkungen<br/>`Bemerkungen` | Abschlussbefunde bei Transport | Composition.section (Narrativ) | neu | 4 |  |
| 5242 | Blutzucker (letzter Wert)<br/>`Blutzuckerwert2` | Abschlussbefunde bei Transport und ambulanter Versorgung | Observation | neu | 2 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5243 | etCO₂ (letzter Wert)<br/>`EtCO2Wert2` | Abschlussbefunde bei Transport und ambulanter Versorgung | Observation | neu | 2 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5252 | Zustand vor dem Notfall<br/>`PreEmergencyStatus` | Einsatzbesonderheiten | Observation | neu | 3 |  |
| 5254 | Reanimationssituation<br/>`Reanimationssituation` | Reanimation | Procedure | neu | 2 |  |
| 5256 | Reanimationstechnik<br/>`Reanimationstechnik` | Reanimation im Detail | Procedure | neu | 3 |  |
| 5257 | Vermutete Ursache Kreislaufstillstand<br/>`URKRSTST` | Reanimation im Detail | Observation | neu | 2 |  |
| 5258 | Zusammenhang mit Sport<br/>`SPORT` | Reanimation im Detail | Observation | neu | 4 |  |
| 5260 | Kollaps beobachtet durch<br/>`ZCKB` | Reanimation im Detail | Procedure.performer oder Observation | neu | 3 |  |
| 5261 | Herzdruckmassage begonnen durch<br/>`ZCHDM` | Reanimation im Detail | Procedure.performer oder Observation | neu | 3 |  |
| 5262 | Erste Defibrillation durch<br/>`ZCDEFI` | Reanimation im Detail | Procedure.performer oder Observation | neu | 3 |  |
| 5263 | Beginn Herzdruckmassage<br/>`ZHDM` | Reanimation im Detail | Procedure.performed[x] | neu | 2 |  |
| 5264 | Zeitpunkt erste Defibrillation<br/>`ZDEFI1` | Reanimation im Detail | Procedure.performed[x] | neu | 2 |  |
| 5265 | Zeitpunkt erster ROSC<br/>`ZROSC1` | Reanimation im Detail | Observation | neu | 2 |  |
| 5266 | ROSC erreicht<br/>`ROSC` | Reanimation im Detail | Observation | neu | 2 |  |
| 5267 | Zustand bei Klinikaufnahme<br/>`KHAUF` | Reanimation im Detail | Observation | neu | 2 |  |
| 5268 | Ende der Reanimationsmaßnahmen<br/>`ZTOD` | Reanimation im Detail | Procedure.performed[x] | neu | 2 |  |
| 5269 | Reanimationsverlauf<br/>`ReanimationJa` | Reanimation im Detail | Observation | neu | 3 |  |
| 5272 | Grund keine Reanimation<br/>`ReanimationNein` | Reanimation im Detail | Procedure (status not-done, statusReason) | neu | 3 |  |
| 5273 | Grund keine Reanimation, sonstiger<br/>`ReanimationNeinSonstige` | Reanimation im Detail | Procedure (status not-done, statusReason) | neu | 4 |  |
| 5274 | Ursache, sonstige<br/>`UrsacheSonstige` | Reanimation im Detail | Observation | neu | 4 |  |
| 5275 | Kollaps beobachtet durch, sonstige<br/>`KollapsBeobachtetSonstige` | Reanimation im Detail | Procedure.performer oder Observation | neu | 4 |  |
| 5276 | Herzdruckmassage begonnen durch, sonstige<br/>`BeginnHDMSonstige` | Reanimation im Detail | Procedure.performer oder Observation | neu | 4 |  |
| 5277 | Erste Defibrillation durch, sonstige<br/>`ErsteDefiSonstige` | Reanimation im Detail | Procedure.performer oder Observation | neu | 4 |  |
| 5278 | Todesumstände<br/>`TodInfo` | Reanimation im Detail | Observation | neu | 5 |  |
| 5279 | Todesart<br/>`TodArt` | Reanimation im Detail | Observation | neu | 5 |  |
| 5280 | Todeszeitpunkt<br/>`TodZeit` | Reanimation im Detail | Patient.deceasedDateTime | neu | 5 |  |
{:.grid}

#### ConceptMaps zur Medikation

Für die Medikation enthält der Leitfaden zwei ConceptMaps. Beide gehen von den Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation aus.

* [Medikamente und Infusionen nach Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.html): 466 Codes nach SNOMED CT und ATC. Ziel ist `Medication.code` beziehungsweise `medicationCodeableConcept`.
* [Medikamente und Infusionen nach Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.html): 466 Codes nach SNOMED CT. Ziel ist `dosage.route`.

Da jeder Code der Spezifikation Wirkstoff und Applikationsweg verbindet, ist der Wirkstoff als Ziel weiter gefasst als die Quelle. Die Zuordnungen sind entsprechend gekennzeichnet. Sammelcodes wie „sonstige Analgetika“ sind einer Stoffklasse zugeordnet.

#### Dank und Vorarbeiten

Till Koch hat in seiner Masterarbeit an der Technischen Hochschule Mittelhessen den Datensatz MIND 7.1 in FHIR-Profile, Terminologien und ConceptMaps überführt und den Stand für jedes der 262 Datenfelder dokumentiert ([Leitfaden](https://till-ko.github.io/de-ems/en/artifacts.html), [Repository](https://github.com/till-ko/de-ems/tree/develop)). Diese Arbeit war für die Planung auf dieser Seite eine wichtige Quelle und Anregung, dafür danken wir ihm. Die Profile dieses Leitfadens entstehen eigenständig auf der Grundlage von ISiK und der bestehenden AKTIN-Profile. Die beiden ConceptMaps zur Medikation gehen auf seine ConceptMap zurück und wurden aufgeteilt, an die Codes der Version 7.1.2 angepasst und geprüft.

#### Offene Punkte

1. **Zielprofile.** Für die Mehrzahl der Elemente ab Priorität 2 sind die Zielprofile neu zu erstellen.
2. **Zusammenführung der Datensätze.** Der Datensatz Notfalldokumentation deckt bisher die Notaufnahme ab. Die Notfalldokumentation 2025 enthält den präklinischen Bereich noch nicht. Die Zusammenführung mit dem präklinischen Datensatz ist für die Fortschreibung zur Notfalldokumentation 2030 vorgesehen. Dieser Leitfaden behandelt beide Bereiche schon jetzt so, als stammten sie aus einem einzigen Datensatz. Bis 2030 sind weitere fachinhaltliche Konsolidierungen geplant.

#### Quellen

* Spezifikation MIND 7.1 und DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026
* [Reng M, Koster J, Schunk D, Fabrizio M, Bonigut M, Dittmar MS, Prückner S, Bax SN, Walcher F, Blaschke S: Einheitliche Präklinische Notfalldokumentation in Deutschland und Herstellung der Interoperabilität zum Datensatz Notaufnahme. DIVI Notfalleinsatzprotokoll und MIND Version 7.0. Notfall + Rettungsmedizin 2026, Open Access unter CC BY 4.0](https://doi.org/10.1007/s10049-026-01792-9)[^r5]
* [Messelken, Schlechtriemen et al.: Der Minimale Notfalldatensatz MIND3. Anästh Intensivmed 2011](https://www.ai-online.info/images/ai-ausgabe/2011/11-2011/supplement-11-2011/2011_11_S738-S743_Supplement%20Nr.%2011%20-%202011%20-%20%20Der%20Minimale%20Notfalldatensatz%20MIND3.pdf)
* [Moecke et al.: DIVI-Notarzteinsatzprotokoll Version 4.2. Notfall + Rettungsmedizin 2004](https://link.springer.com/article/10.1007/s10049-004-0661-y)
* [SQR-BW: Datenerhebung und Dokumentation](https://www.sqrbw.de/datenaustausch/datenerhebung-und-dokumentation)
* [Koch T: DE EMS (R4), Implementation Guide for the DIVI Emergency Medical Service Report](https://till-ko.github.io/de-ems/en/artifacts.html)

[^r5]: Reng und Mitautoren nennen als Zielformat HL7 FHIR Release 5. In Deutschland kommt R5 für diese Zwecke nicht zum Einsatz. Der FHIR-R5-Roundtable des Interop Council, an dem unter anderem mio42, HL7 Deutschland, gematik, die Medizininformatik-Initiative, das RKI und der GKV-Spitzenverband teilnahmen, hielt am 13.10.2023 als Konsens fest, dass niemand eine Migration plant und bis auf Weiteres die Version 4.0.1 gilt. Das Technische Komitee FHIR von HL7 Deutschland empfiehlt entsprechend, R5 zu lesen, aber R4 zu nutzen ([Heckmann, Jahrestagung HL7 Deutschland, 19.10.2023](https://hl7.de/wp-content/uploads/heckmann_r5_migration.pdf)). Inzwischen gilt R6 als Kandidat für spätere Migrationen und für das heutige Vorauslernen, R5 wird übersprungen. ISiK und dieser Leitfaden bauen auf R4 auf, und darauf bezieht sich auch die hier beschriebene Überführung.
