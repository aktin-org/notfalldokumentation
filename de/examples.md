# Beispiele - AKTIN Notfalldokumentation v2.0.0

## Beispiele

Die Beispiele dieses Leitfadens folgen Storyboards. Ein Storyboard erzählt einen Behandlungsfall von Anfang bis Ende. Zu jedem Storyboard zeigt diese Seite erstens die Erzählung, zweitens die Angaben, die für das Beispiel angenommen wurden, und drittens die Beispiel-Instanzen, die daraus entstanden sind.

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| [Storyboard 1: Distorsion Sprunggelenk](#storyboard1) | Notaufnahme | [Episodenzusammenfassung](Bundle-aktin-beispiel-transitionsversion-storyboard1.md) | 34 | 20 |
| [Storyboard 2: Urosepsis](#storyboard2) | Notaufnahme | [Episodenzusammenfassung](Bundle-aktin-beispiel-transitionsversion-storyboard2.md) | 42 | 31 |
| [Storyboard 2, Urosepsis (Rettungsdiensteinsatz)](#storyboard2-praeklinik) | Präklinik | [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md),[präklinische Episodenzusammenfassung](Bundle-aktin-beispiel-prae-storyboard2.md) | 46, davon 40 Priorität 1 | 29 |
| [Storyboard 3, Fahrradsturz (Rettungsdiensteinsatz)](#storyboard3-praeklinik), Entwurf ohne klinische Prüfung | Präklinik | [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.md) | 48, davon 43 Priorität 1 | 30 |
| [Storyboard 3, Fahrradsturz (Notaufnahme)](#storyboard3-notaufnahme), Entwurf ohne klinische Prüfung | Notaufnahme | [Episodenzusammenfassung](Bundle-aktin-beispiel-transitionsversion-storyboard3.md) | 46 | 29 |
| [Analgesie im Einsatz](#testfall-minimal) | Präklinik | Testfall im Repository | 13, davon 12 Priorität 1 | 10 |

**Zu den Zahlen.** „Datenelemente mit Angabe“ zählt die Datenelemente des jeweiligen Datensatzes, zu denen das Beispiel eine Angabe enthält. Ein mehrfach dokumentiertes Element zählt je Vorkommen, zum Beispiel jede der beiden Abschlussdiagnosen im Storyboard 2. In der Notaufnahme sind es die Datenelemente der Transaktion Notaufnahmeregister Transitionsversion, die im Dokument einen Wert tragen. Die Zuordnung folgt der [ConceptMap vom Datensatz zu den Profilen](ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.md). Gruppen ohne eigenen Wert zählen nicht. Die Einsatznummer und der Verweis auf das Notfalleinsatzprotokoll im Storyboard 2 gehören nicht zum Datensatz der Transitionsversion und sind nicht mitgezählt. In der Präklinik sind es die Felder der QuestionnaireResponse mit einer Antwort. Die Spalte nennt dort auch, wie viele dieser Felder zur ersten Umsetzungsstufe (Priorität 1) gehören. Die übrigen sind Angaben zum Einsatz und zur Person, die das Dokument für Einsatz, Notfallepisode und Person braucht, zum Beispiel Einsatznummer, Alarmierung, Patientenübergabe und Postleitzahl.

„FHIR-Ressourcen im Dokument“ zählt alle Einträge des Dokument-Bundles einschließlich der Composition. Es entstehen weniger Ressourcen als Datenelemente, weil mehrere Elemente in eine Ressource eingehen: in der Präklinik Name, Geschlecht und Geburtsdatum in die Person, in beiden Szenarien systolischer und diastolischer Wert in den Blutdruck, Summe und Einzelwerte in die Glasgow Coma Scale.

Die Storyboards 1 und 2 beschreiben typische Verläufe in der Notaufnahme. Die präklinischen Verläufe und der Verlauf von Storyboard 3 in der Notaufnahme sind für diesen Leitfaden entworfen. Storyboard 3 erzählt einen Fall durchgehend vom Rettungsdiensteinsatz bis zur Entlassung aus der Notaufnahme. Alle Personen und Kennungen sind fiktiv.

### Storyboard 1: Einfache Distorsionsverletzung Sprunggelenk (Grad II), unfallchirurgisch

Timo Kicker, geboren am 31.05.1996 in Dankbor, wohnhaft München, (demografische Angaben sind in der Episodenzusammenfassung teilweise maskiert) stellt sich am 17. Januar 2024 um 16:03 Uhr in der Notaufnahme des Krankenhauses selbst vor.

Er hat beim Training des Fußballvereins mit dem linken Fuß ein Distorsionstrauma erlitten und wird von seinem Vereinskollegen humpelnd in die Notaufnahme gebracht. In der Notaufnahme wird MTS als Ersteinschätzungssystem eingesetzt, Timo wird als "grün" eingestuft. Als Leitsymptom wird die Verletzung der unteren Extremität mit CEDIS-Code 557 erhoben.

Die vom Unfallchirurgen um 16:32 Uhr erhobene Anamnese ergibt keine weiteren Vorerkrankungen und keine regelmäßigen Medikamenteneinnahmen. Es werden in Anbetracht der Verletzungsschwere nur wenige Vitalparameter wie Atemfrequenz, Herzfrequenz oder Blutdruck erhoben. An Diagnostik wird um 16:50 Uhr eine CT-Untersuchung des Sprunggelenks durchgeführt. Nach erfolgtem Ausschluss einer Fraktur wird um 17:14 Uhr als Therapie eine Sprunggelenkorthese angelegt. Er erhält Diclofenac und Ibuprofen. Der Patient wird um 17:35 Uhr in die hausärztliche Versorgung entlassen.

Als Entlassungsdiagnose wird die ICD-10 S93.48 L „Distorsion oberes Sprunggelenk Ligamentum fibulotalare anterius inkomplett“ gestellt (SNOMED CT 52781000087103 Sprain of anterior talofibular ligament of left ankle).

#### Für das Beispiel angenommene Angaben

Das Storyboard lässt folgende Angaben offen:

* Postleitzahl 80636, Patienten-ID, Versichertennummer, Fall- und Episodennummer sind fiktiv
* Beginn der Beschwerden um 15:45 Uhr
* Ersteinschätzung um 16:23 Uhr, MTS-Präsentationsdiagramm „Extremitätenprobleme“
* Vitalparameter um 16:21 Uhr: Atemfrequenz 12/min, Herzfrequenz 80/min, Blutdruck 130/89 mmHg
* Gabe von Diclofenac und Ibuprofen um 17:14 Uhr
* Unfallursache „Unfall“, Unfallkinetik „Andere: Umknicken beim Fußballtraining“. Die Unfallart Traumaregister „Sonstige – andere Unfallarten“ ist daraus abgeleitet, nach dem Vorschlag der Zuordnungsvorschrift, der der Sektion vorliegt (kein Fahrzeug, Unfallkinetik „Andere“)

#### Beispiel-Instanzen

* [Beispiel Storyboard 1: Distorsion Sprunggelenk](Bundle-aktin-beispiel-transitionsversion-storyboard1.md): Dokument-Bundle nach der Transaktion Notaufnahmeregister Transitionsversion mit Selbstvorstellung, Ersteinschätzung nach MTS (grün), Leitsymptom nach CEDIS, Unfallursache, Unfallkinetik und Unfallart Traumaregister, Atemfrequenz, Herzfrequenz und Blutdruck, CT des Sprunggelenks und Orthese als Wildcard „Maßnahme / Prozedur (SNOMED)“, Diclofenac und Ibuprofen, Entlassung in die hausärztliche Versorgung und Abschlussdiagnose nach ICD-10-GM.

### Storyboard 2: Urosepsis

Am 16.01.2024 um 19:16 wird Frau Erna Meier, geboren am 12.09.1943, wohnhaft Gebaldwalde, (demografische Angaben sind in der Episodenzusammenfassung teilweise maskiert) durch einen RTW mit medizinischer Begleitung in die Notaufnahme gebracht. Bei einem Hausbesuch im Pflegeheim hat der KV-Notdienst eine AZ-Verschlechterung festgestellt und die Patientin zur Versorgung in die Klinik eingewiesen. Anamnestisch schlechter seit etwa 2 Tagen.

Die Ersteinschätzung wird um 19:21 nach Manchester Triage System durchgeführt und ergibt eine orange Einschätzung unter dem Präsentationsdiagramm „Generelle Indikatoren“. Die Ersteinschätzungskraft erhebt folgende Vitalwerte:

* Atemfrequenz 22/min
* SpO2 91%
* RRsys 93mmHg
* HF 111/min
* GCS von 3/4/5 = 12
* Pupillen beidseits mittelweit, prompte Lichtreaktion
* Körperkerntemperatur 39,2°C

Als Leitsymptom wird die AZ-Verschlechterung mit dem CEDIS-Code 007 festgestellt.

Um 19:30 wird die Patientin dem diensthabenden Internisten vorgestellt. Dieser erhebt folgende Anamnese: Die Patientin ist Bewohnerin eines Pflegeheims wegen eines schweren Schlaganfalles. An weiteren Vorerkrankungen ist ein Diabetes mellitus Typ 2, ein arterieller Hypertonus, eine chronische Niereninsuffizienz Stadium 2 bekannt. An Vormedikationen nimmt die Patientin Beloc zok mite, Ramipril, Furosemid, ASS und Metformin. Wegen Harnwegsinkontinenz erfolgt die Urinableitung über einen Blasendauerkatheter. Der Katheterurin ist trübe, dunkel eingefärbt und flockig. Die Patientin riecht nach Urin. Die Patientin ist somnolent und reagiert nur verzögert auf Fragen, eine zielgerichtete Kommunikation ist nicht möglich. Allergien sind keine bekannt, eine Isolation wird nicht durchgeführt, da kein Verdacht auf einen multiresistenten Keim besteht.

Der Internist veranlasst eine Laboruntersuchung des Blutes 19:40, eine kapilläre BGA 19:45, einen Urinschnelltest 19:50, eine Urinkultur 19:50 und ein 12-Kanal-EKG 19:42. Bei der Untersuchung werden folgende Befunde erhoben:

* Exsikkierte Patientin, tachykard mit Fieber und Zeichen der Sepsis.

Beginn der antibiotischen Therapie und Wechsel des Blasenkatheters.

An Therapie erfolgt nach Urinkultur die Anlage von zwei Venenverweilkanülen,

* die Infusion von Imipenem 1gr iv.,
* weiterhin werden 2l kristalloide Vollelektrolytlösung E153 infundiert.

Unter der Diagnose einer nosokomialen Urosepsis A41.58 mit septischem Schock R57.2 wird die Patientin um 21:04 auf der Intensivstation des Krankenhauses aufgenommen.

#### Für das Beispiel angenommene Angaben

Das Storyboard lässt folgende Angaben offen:

* Postleitzahl 01999, Patienten-ID, Versichertennummer, Fall- und Episodennummer sind fiktiv
* Beginn der Beschwerden am 14.01.2024
* Der diastolische Blutdruck ist nicht erhoben
* Gabe von Imipenem um 20:00 Uhr, Infusion der Vollelektrolytlösung von 20:00 bis 21:04 Uhr
* Einsatznummer, Verweis auf das Notfalleinsatzprotokoll und Herkunftsangabe, siehe [Präklinische Daten in der Episodenzusammenfassung](emergencydepartment.md#praeklinik-verweis)

#### Beispiel-Instanzen

* [Beispiel Storyboard 2: Urosepsis](Bundle-aktin-beispiel-transitionsversion-storyboard2.md): Dokument-Bundle nach der Transaktion Notaufnahmeregister Transitionsversion mit Einweisung durch den KV-Notdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (orange), Vitalparametern mit GCS, Pupillenweite und Pupillenreaktion, Anforderung von BGA, EKG und Mikrobiologie, nicht durchgeführter Isolation mit `status = not-done`, Imipenem und Vollelektrolytlösung, Verlegung auf die Intensivstation und zwei Abschlussdiagnosen. Dazu kommen die Notfallepisode mit Einsatznummer, der Verweis auf das Notfalleinsatzprotokoll und die Herkunftsangabe.

### Storyboard 2, Urosepsis (Rettungsdiensteinsatz)

Dieses Storyboard erzählt denselben Fall aus der Sicht des Rettungsdienstes. Das Storyboard 2 nennt nur die Einweisung durch den KV-Notdienst und die Ankunft mit dem Rettungswagen. Der Verlauf des Einsatzes ist für diesen Leitfaden entworfen.

Am 16.01.2024 um 18:38 Uhr wird ein Rettungswagen in ein Pflegeheim in Gebaldwalde alarmiert. Der KV-Notdienst hat bei der Bewohnerin Erna Meier, 80 Jahre alt, eine Verschlechterung des Allgemeinzustands festgestellt und sie in die Klinik eingewiesen.

Um 18:49 Uhr erhebt die Besatzung am Pflegebett den Erstbefund. Die Patientin reagiert auf Ansprache, sie ist verwirrt und öffnet die Augen auf Aufforderung. Die Besatzung dokumentiert:

* Bewusstseinslage „reagiert auf Ansprache“, GCS 3/4/5 = 12
* Pupillen beidseits mittelweit, Lichtreaktion beidseits prompt
* Atemfrequenz 24/min
* SpO₂ 89 % bei Raumluft
* Blutdruck 90/55 mmHg
* Herzfrequenz 112/min
* Körperkerntemperatur 38,9 °C
* Blutzucker 148 mg/dl
* qSOFA 3 Punkte

Als Verdachtsdiagnose hält die Besatzung „Sepsis/sept. Schock“ fest. Die Patientin erhält Sauerstoff und über einen venösen Zugang 500 ml Vollelektrolytlösung.

Um 19:16 Uhr übergibt die Besatzung die Patientin in der Notaufnahme. Der Abschlussbefund bei Übergabe lautet:

* Bewusstseinslage unverändert „reagiert auf Ansprache“, GCS 12
* Atemfrequenz 22/min
* SpO₂ 93 % unter Sauerstoff
* Blutdruck 95/58 mmHg
* Herzfrequenz 106/min

Die Notaufnahme erhebt fünf Minuten später ihre eigenen Werte, siehe [Storyboard 2](#storyboard2).

#### Für das Beispiel angenommene Angaben

* Projekt-ID des Standorts und Einsatznummer sind fiktiv
* Postleitzahl, Geburtsdatum und Versichertennummer entsprechen dem Beispiel der Notaufnahme
* Die QuestionnaireResponse ist ein Auszug. Sie trägt den Status `in-progress`, weil sie nicht alle Pflichtfelder des Notfalleinsatzprotokolls enthält

#### Beispiel-Instanzen

* [QuestionnaireResponse zum Beispiel Präklinik](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md): die Erfassung im Notfalleinsatzprotokoll als Antwort auf das Questionnaire [Erfassung Notfalleinsatzprotokoll](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md).
* [Beispiel Präklinik zum Storyboard 2](Bundle-aktin-beispiel-prae-storyboard2.md): die präklinische Episodenzusammenfassung als Dokument-Bundle mit Einsatz, Notfallepisode, Standort, Erstbefund und Abschlussbefund, Verdachtsdiagnose und Infusion.

Beide Instanzen bilden ein Paar. Die [FHIR Mapping Language Module](fmlmodules.md) erzeugen aus der QuestionnaireResponse das Dokument. Das Paar dient zugleich als Testfall der Transformation.

### Storyboard 3, Fahrradsturz mit Verdacht auf Unterarmfraktur (Rettungsdiensteinsatz und Notaufnahme)

#### Rettungsdiensteinsatz

**Entwurf ohne klinische Prüfung.** Dieser Verlauf ist für den Leitfaden entworfen. Messwerte, Medikation und Dosis sind angenommen und klinisch nicht geprüft.

Am 08.06.2024 um 14:12 Uhr wird ein Rettungswagen zu einem Radweg alarmiert. Paula Radtke, 35 Jahre alt, ist mit dem Fahrrad gestürzt und hat sich mit dem rechten Arm abgefangen. Das Handgelenk ist geschwollen und steht in Fehlstellung, andere Verletzungen gibt sie nicht an.

Um 14:24 Uhr erhebt die Besatzung den Erstbefund. Die Patientin ist wach, orientiert und ängstlich. Die Besatzung dokumentiert:

* Bewusstseinslage „wach“, GCS 4/5/6 = 15
* Atmung unauffällig, Atemfrequenz 18/min, SpO₂ 98 % bei Raumluft
* Blutdruck 138/86 mmHg, Herzfrequenz 98/min, rhythmisch
* Hautbefund unauffällig
* Psychischer Zustand „ängstlich“
* Schmerz 7 auf der numerischen Skala, nicht tolerabel

Als Verdachtsdiagnose hält die Besatzung eine mittelschwere Verletzung der oberen Extremität fest. Die Patientin erhält über einen venösen Zugang 7,5 mg Piritramid und 500 ml Vollelektrolytlösung. Der Arm wird geschient.

Um 14:58 Uhr übergibt die Besatzung die Patientin in der Notaufnahme. Der Abschlussbefund bei Übergabe lautet:

* Bewusstseinslage „wach“, GCS 15
* Atemfrequenz 16/min, SpO₂ 98 % bei Raumluft
* Blutdruck 128/80 mmHg, Herzfrequenz 84/min
* Schmerz 3 auf der numerischen Skala

##### Für das Beispiel angenommene Angaben

* Alle Angaben zur Person, die Projekt-ID des Standorts und die Einsatznummer sind fiktiv
* Eine Versichertennummer ist nicht erfasst
* Die Schienung steht nur in der Erzählung. Maßnahmen gehören nicht zur ersten Umsetzungsstufe und fehlen in der QuestionnaireResponse
* Die QuestionnaireResponse ist ein Auszug und trägt den Status `in-progress`

##### Beispiel-Instanzen

* [QuestionnaireResponse zum Beispiel Präklinik Trauma](QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.md): die Erfassung im Notfalleinsatzprotokoll.

Die Transformation erzeugt aus dieser QuestionnaireResponse ein Dokument mit 30 Ressourcen: 16 Einträge im Abschnitt Vitalparameter und Scores, sechs im Abschnitt Befunde, eine Verdachtsdiagnose und zwei Gaben im Abschnitt Medikation. Das Dokument ist noch nicht als Beispiel-Instanz veröffentlicht.

**Was der Fall zeigt.** Die Verdachtsdiagnose trägt den Code 2702 der Spezifikation. In der Spezifikation lautet sein Anzeigename nur „mittel“, die Region steht in der Überschrift der Werteliste. Das Code System dieses Leitfadens nennt die Region im Anzeigenamen: „Trauma obere Extremität: mittel“ (siehe [Korrekturen am originalen DIVI/MIND-Datensatz und an seinen Wertelisten](prehospital.md#korrektur)). Den Schweregrad überträgt die Transformation zusätzlich in `Condition.severity`, als 6736007 „Moderate severity“.

#### Notaufnahme

Nach der Übergabe um 14:58 Uhr schätzt die Pflege die Patientin um 15:03 Uhr nach dem Manchester Triage System als „gelb“ ein, Präsentationsdiagramm „Extremitätenprobleme“. Das Leitsymptom ist die Verletzung der oberen Extremität (CEDIS 556). Die Vitalparameter sind stabil: Atemfrequenz 16/min, SpO₂ 98 %, Blutdruck 126/78 mmHg, Herzfrequenz 82/min, GCS 15. Der Schmerz liegt bei 4 auf der numerischen Skala. Die Patientin erhält um 15:10 Uhr 1 g Metamizol intravenös.

In der Anamnese gibt Frau Radtke an, gegen 14:05 Uhr auf ebener Strecke mit dem Fahrrad gestürzt zu sein und sich mit der ausgestreckten rechten Hand abgestützt zu haben. Sie trug einen Helm, ein Kopfanprall wird verneint. Vorerkrankungen und Dauermedikation bestehen nicht. Die Notaufnahme dokumentiert Unfallursache „Unfall“, Unfallkinetik „ebenerdiger Sturz“ und als Fahrzeug der Verunfallten „Fahrrad“.

Das Röntgenbild des rechten Handgelenks in zwei Ebenen zeigt um 15:25 Uhr eine dislozierte distale Radiusfraktur vom Extensionstyp ohne Gelenkbeteiligung. Um 16:20 Uhr wird die Fraktur in Bruchspaltanästhesie geschlossen reponiert, um 16:35 Uhr eine dorsale Unterarmgipsschiene angelegt. Die Retentionskontrolle im Gips um 16:55 Uhr zeigt eine achsgerechte Stellung.

Um 17:40 Uhr wird Frau Radtke mit der Abschlussdiagnose S52.51 R „Distale Fraktur des Radius: Extensionsfraktur“, Seitenlokalisation rechts, nach Hause entlassen (SNOMED CT 18310001000004100 Fracture of distal end of right radius). Sie stellt sich zur Röntgenkontrolle und zur Entscheidung über das weitere Vorgehen in der unfallchirurgischen Sprechstunde wieder vor.

##### Für das Beispiel angenommene Angaben

* Patienten-ID, Versichertennummer, Fall- und Episodennummer sind fiktiv. Die Versichertennummer liegt erst in der Notaufnahme vor
* Unfallzeitpunkt 14:05 Uhr
* Alle Zeiten, Befunde und Maßnahmen in der Notaufnahme
* Die Unfallart Traumaregister „Verkehr – Fahrrad“ (V19) ist abgeleitet, nach dem Vorschlag der Zuordnungsvorschrift, der der Sektion vorliegt: Ist ein Straßenfahrzeug dokumentiert, entscheidet das Fahrzeug, nicht die Unfallkinetik
* Der Verweis auf das präklinische Dokument trägt eine fiktive Adresse

##### Beispiel-Instanzen

* [Episodenzusammenfassung Notaufnahmeregister zu Storyboard 3](Bundle-aktin-beispiel-transitionsversion-storyboard3.md): das Dokument der Notaufnahme mit Verweis auf das präklinische Dokument über dieselbe Einsatznummer 2024-0608-R-0212.

**Was der Fall zeigt.** Erstens ist es das einzige Beispiel mit einem Fahrzeug des Verunfallten. Daraus folgt nach dem Vorschlag der Zuordnungsvorschrift die Unfallart Traumaregister, obwohl die Unfallkinetik „ebenerdiger Sturz“ in der Werteliste der Unfallart ebenfalls vorkommt. Zweitens zeigt der Fall die Verbindung beider Szenarien: Die Notfallepisode trägt die Einsatznummer des Rettungsdienstes, der Dokumentverweis zeigt auf die präklinische Episodenzusammenfassung, und die Herkunftsangabe nennt die Ressourcen, die die Notaufnahme aus der Präklinik übernommen hat (Transportmittel und Begleitung). Die Angaben zum Unfall erhebt die Notaufnahme selbst, weil sie im präklinischen Beispiel nicht erfasst sind. Drittens trägt die Abschlussdiagnose die Seite zweifach: als Seitenlokalisation am ICD-10-GM-Code, wie ISiK es vorsieht, und im SNOMED-CT-Konzept selbst. Ein eigener Eintrag in `bodySite` entfällt deshalb, weil die Körperstelle bereits im Code steht.

### Analgesie im Einsatz: Testfall mit Medikation und Bewusstseinslage

Dieser Verlauf ist kein klinisch vollständiges Storyboard. Er wurde entworfen, um die Transformation an zwei Abschnitten zu prüfen, und zeigt drei Besonderheiten der Dokumentation.

Eine Patientin, geboren am 12.09.1943, wird am 16.01.2024 vom Rettungsdienst versorgt. Im Erstbefund um 18:49 Uhr reagiert sie auf Ansprache. Sie ist mit Analgetika vorbehandelt. Die Besatzung gibt 0,1 mg Fentanyl intravenös und 500 ml Vollelektrolytlösung. Im Abschlussbefund um 19:16 Uhr ist die Bewusstseinslage nicht beurteilbar.

Was der Fall zeigt:

* **Vorbehandlung ohne Dosis.** „Vorbehandelt mit Analgetika“ ist im Protokoll eine Medikamentengabe ohne Wirkstoff und ohne Dosis.
* **Dosis als Freitext.** „0,1 mg“ und „500 ml“ sind im Protokoll Text. Die Transformation übernimmt den Text und erzeugt daraus zusätzlich eine Menge mit Einheit.
* **Sonderwert statt Befund.** „Nicht beurteilbar“ wird zu einer Observation ohne Wert mit `dataAbsentReason`.

Der Fall ist nicht als Beispiel-Instanz veröffentlicht. Die QuestionnaireResponse und das erwartete Dokument liegen im Repository im Ordner `translationstests/minimal`. Wie die Medikamentengabe im Datensatz gruppiert ist, erläutert der Abschnitt [Korrekturen am originalen DIVI/MIND-Datensatz](prehospital.md#korrektur) an einem weiteren Beispiel mit Fentanyl, Midazolam und Adrenalin.

### Hinweise zu den Beispielen

Die Transitionsversion enthält nicht für jede Angabe der Storyboards ein Datenelement. Solche Angaben stehen im Text der Abschnitte, zum Beispiel Vorerkrankungen und Vormedikation. Diagnostik und Maßnahmen ohne eigenes Profil, im Storyboard 1 das CT des Sprunggelenks und die Orthese, sind mit dem Profil [Wildcard: Therapie](StructureDefinition-aktin-pr-wildcard-therapie.md) abgebildet. Beide nutzen die Wildcard „Maßnahme / Prozedur (SNOMED)“ aus dem Verzeichnis der Wildcards im ART-DECOR-Datensatz „Wildcard Elemente“ und tragen einen SNOMED-CT-Code der durchgeführten Prozedur. Angaben, die die Storyboards nicht nennen, etwa einzelne Messwerte und Zeitpunkte, sind in den Beispielen angenommen.

Die separate Instanz [Kopf-CT nicht durchgeführt](Procedure-BeispielCTKopfNichtDurchgefuehrt.md) zeigt eine nicht durchgeführte Prozedur mit `status = not-done`.

**Klinische Prüfung.** Die angenommenen Werte sind auf Stimmigkeit zwischen Rettungsdienst und Notaufnahme geprüft. Eine klinische Zweitprüfung der Beispiele steht aus.

### Alle Beispiel-Instanzen

| | | |
| :--- | :--- | :--- |
| **Beispiel-Instanz (Ressourcentyp-Name)** | **Beschreibung** | **Instanz von** |
| [Questionnaire-aktin-qq-nokeda.html](Questionnaire-aktin-qq-nokeda.md) | **** |  |
| [QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.html](QuestionnaireResponse-aktin-beispiel-prae-trauma-qr.md) | **** |  |
| [QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.html](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md) | **** |  |
| [Bundle-aktin-beispiel-prae-storyboard2.html](Bundle-aktin-beispiel-prae-storyboard2.md) | **** | Bundle (Präklinische Episodenzusammenfassung) |
| [Bundle-aktin-beispiel-transitionsversion-storyboard1.html](Bundle-aktin-beispiel-transitionsversion-storyboard1.md) | **** | Bundle (Episodenzusammenfassung Notaufnahmeregister) |
| [Bundle-aktin-beispiel-transitionsversion-storyboard2.html](Bundle-aktin-beispiel-transitionsversion-storyboard2.md) | **** | Bundle (Episodenzusammenfassung Notaufnahmeregister) |
| [Bundle-aktin-beispiel-transitionsversion-storyboard3.html](Bundle-aktin-beispiel-transitionsversion-storyboard3.md) | **** | Bundle (Episodenzusammenfassung Notaufnahmeregister) |
| [Procedure-BeispielCTKopfNichtDurchgefuehrt.html](Procedure-BeispielCTKopfNichtDurchgefuehrt.md) | **** | CT Kopf durchgeführt (AKTIN) |

