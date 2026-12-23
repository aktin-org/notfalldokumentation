### Präklinische Notfalldokumentation: Hintergrund und Umsetzung

Diese Seite beschreibt, woher das DIVI-Notfalleinsatzprotokoll und der Minimale Notfalldatensatz (MIND) kommen, wie beide bisher übertragen werden und wie ihre Inhalte schrittweise in die AKTIN Akte „Notfalldokumentation“ überführt werden. Die Transaktionen und ihre Datenelemente stehen auf der Seite [Datenmodelle und Szenarien](scenarios.html#praeklinik).

Grundlage ist die Spezifikation MIND 7.1 und DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Ergänzend stützt sich die Seite auf die Publikation von Reng und Mitautoren, die die Harmonisierung zur Version 7.0 beschreibt.

{% include img.html img="Praeklinik-Rettungskette.png" caption="Zielbild: Die Einsatzdaten fließen strukturiert durch die Rettungskette und versorgen zugleich Qualitätssicherung und Register" width="80%" %}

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

**Konventionen der Spezifikation und ihre Wiedergabe in FHIR.** Die Spezifikation trägt Konventionen aus der Zeit fester Formularfelder und flacher Exportdateien weiter: Bedeutungen liegen in Zahlenwerten, mehrere Merkmale stecken in einem Code, und leere Felder sind mit Platzhaltern gefüllt. FHIR hat für jeden dieser Fälle ein eigenes Ausdrucksmittel. Die Tabelle nennt die Konventionen, die Wiedergabe in den Ressourcen der AKTIN Akte und den Stand in diesem Release.

| Konvention der Spezifikation | Beispiel | Wiedergabe in FHIR | Stand |
|---|---|---|---|
| Sonderwert im Zahlenfeld | Herzfrequenz `-1` = nicht gemessen, `999` = nicht messbar | Observation ohne Wert mit `dataAbsentReason`. Im Questionnaire bleibt der Sonderwert im Feld und steht im Hilfetext. | ConceptMaps und Profile der Priorität 1 im Entwurf |
| Wert außerhalb des Messbereichs | Blutzucker `997` = low, `998` = high | Observation ohne Wert mit `interpretation` unterhalb beziehungsweise oberhalb des Messbereichs | Profil im Entwurf |
| Technischer Default für leere Felder | `-2`, `222:00`, `1902-02-02T22:00:00.000+01:00` | Das Element fehlt. Der Default entsteht erst beim MIND-Export. | Grundsatz, gilt für alle Profile |
| Kombinierter Code | `1001iv` = Fentanyl intravenös | Wirkstoff und Applikationsweg getrennt kodiert, über ConceptMaps | ConceptMaps und Profil im Entwurf, FML-Modul liegt vor |
| „Keine“ als Code in einer Liste | Medikamente `999999` = kein Medikament, Einsatzbesonderheiten `00` = keine | Ausdrückliche Negativaussage oder keine Ressource. Im Questionnaire eine Antwort, die sich mit anderen ausschließt. | geplant |
| Vorbehandlung als Code | `1097xx` = vorbehandelt mit Analgetika | Eigene Aussage über eine Gabe vor dem Einsatz als MedicationStatement | Profil im Entwurf, FML-Modul liegt vor |
| Sammelcode mit Bereichsangabe | Zielklinik `770000000` bis `779999999` = Standortnummer | Identifier mit eigenem Namensraum statt Code | geplant |
| Kodiertes Alter | `045:03`, `999:00` = Neugeboren | Geburtsdatum an der Person. Alter als Quantity, wo kein Geburtsdatum vorliegt. | Profil im Entwurf |
| Ja und Nein als `01` und `02` | Sauerstoffsättigung bei Raumluft gemessen | Wahrheitswert oder eine Aussage, die vorhanden ist oder fehlt | für einzelne Elemente im Entwurf |
{:.grid}

Die Spezifikation bleibt für den MIND-Export maßgeblich. Die Wiedergabe in FHIR ersetzt die Codes der Spezifikation nicht, sie ist eine zweite Darstellung desselben Inhalts. Die Rückrechnung in den MIND-Export ist nicht in jedem Fall ohne Verlust möglich und in diesem Release noch nicht beschrieben. Ein Beispiel ist der Blutzucker: `997` und `998` tragen keine Messgrenze.

{% include img.html img="Praeklinik-Sonderwerte.png" caption="Sonderwerte und kombinierte Codes: Die Bedeutung steckt in der Zahl" width="80%" %}

Für die Qualitätssicherung und für Register ist diese Form eingeführt, und der MIND-Export bleibt zunächst erhalten. Für die Weitergabe an die weiterbehandelnde Einrichtung ist sie nicht geeignet, weil dort klinische Systeme die Angaben ohne Kenntnis der Sonderregeln verarbeiten müssen.

<a name="korrektur"></a>
#### Korrekturen am originalen DIVI/MIND-Datensatz und an seinen Wertelisten

Dieser Leitfaden übernimmt den Datensatz der Spezifikation an sechs Stellen nicht unverändert. Vier betreffen das Datenmodell: An drei Stellen sind Gruppen ergänzt, an einer Stelle ist ein doppeltes Feld gestrichen. Zwei betreffen die Wertelisten: Ein Schreibfehler ist berichtigt, und die Anzeigenamen der Verletzungsschwere nennen die Körperregion. Die fachliche Absicht der Spezifikation ist in allen Fällen eindeutig. Beim Datenmodell setzt die Spezifikation sie aber handwerklich falsch um: Für wiederholbare Sätze zusammengehöriger Felder fehlen die Gruppen. Das hat Folgen für die Weitergabe der Daten an die weiterbehandelnde Einrichtung: Die Zuordnung zusammengehöriger Angaben, etwa von Medikament und Dosis, kann verloren gehen.
{:.alert .alert-warning}

**Die fachliche Absicht ist richtig, ihre Umsetzung im Modell ist es nicht.** Fachlich ist gemeint, was im Einsatz geschieht: Jede Medikamentengabe hat ihr Medikament und ihre Dosis, jede Infusion ihre Menge, jeder Gefäßzugang seine Art, seinen Ort und seine Größe. An dieser Absicht ist nichts zu korrigieren. Falsch ist das Handwerk der Modellierung: Das Datenmodell kennt für solche wiederholbaren Sätze zusammengehöriger Felder keine Gruppen.

**Der handwerkliche Fehler: parallele Listen ohne Zusammenhang.** Die Spezifikation führt zusammengehörige Angaben als getrennte, mehrfach belegbare Felder. Für die Medikation gibt es das Mehrfachfeld „Medikamente“ und daneben das Mehrfachfeld „Dosis“. Welche Dosis zu welchem Medikament gehört, steht nirgends. Der Zusammenhang ergibt sich allein aus der Reihenfolge, in der die Werte in beiden Listen stehen.

Ein Beispiel: Im Einsatz werden Fentanyl, Midazolam und Adrenalin gegeben, dokumentiert sind die Dosen 0,1 mg und 5 mg.

| Feld der Spezifikation | Werte in der dokumentierten Reihenfolge |
|---|---|
| „Medikamente“ (5200), wiederholbar | 1. Fentanyl i.v. · 2. Midazolam i.v. · 3. Adrenalin i.v. |
| „Dosis“ (5202), wiederholbar | 1. 0,1 mg · 2. 5 mg |
{:.grid}

Aus den Daten selbst ist nicht zu erkennen, zu welchem der drei Medikamente die beiden Dosen gehören. Fehlt eine Dosis, rücken die folgenden auf. Sortiert ein System eine der beiden Listen, filtert es Einträge oder überträgt es die Felder getrennt, dann kann eine Dosis beim falschen Medikament stehen, ohne dass ein Empfänger das erkennt. Die Zuordnung ist damit nicht verlässlich. Für eine Auswertung im Register mag diese Form genügen. Die Übergabe an die weiterbehandelnde Einrichtung braucht die eindeutige Zuordnung.

**Betroffene Stellen.** Dasselbe Muster findet sich an drei Stellen des Datensatzes.

| Stelle | Felder der Spezifikation | Folge |
|---|---|---|
| Medikamente | Medikamente (5200), Dosis (5202) | Dosis ist keinem Medikament zugeordnet |
| Infusionen | Infusionen (5201), Infusionsmenge (5203) | Menge ist keiner Infusion zugeordnet |
| Gefäßzugang | Art (5175), Ort (5177), Seite (5179), Größe (5180), Anzahl (5182) und drei Freitextfelder (5176, 5178, 5181) | Bei mehreren Zugängen ist nicht erkennbar, welche Größe an welchem Ort und auf welcher Seite liegt |
{:.grid}

**Der Grundsatz dahinter.** Zusammengehörige Angaben bilden eine Gruppe, und die Wiederholung gehört an die Gruppe, nicht an das einzelne Feld. Gruppierung und Kardinalität zählen zu den sechs Grundkonzepten der klinischen Informationsmodellierung, die Scott und Heitmann als Schwellenkonzepte beschreiben: Datendefinitionen, Beispiele und Belege, Gruppierung, Datentypen, Wertelisten und Kardinalität. Diese Konzepte gehören zum Handwerk der Modellierung und nicht zum medizinischen Fachinhalt. Ein Datensatz kann deshalb fachlich richtig und zugleich handwerklich falsch modelliert sein. Erst die richtige Anwendung dieser Konzepte ergibt ein Modell, das einen sicheren und verlässlichen Informationsaustausch trägt. Ein flaches Formular mit nebeneinanderstehenden Mehrfachfeldern erfüllt das nicht.

**Die Korrektur.** Im ART-DECOR-Datensatz sind drei wiederholbare Gruppen ergänzt. Sie fassen die Felder zusammen, die zusammengehören. Die Wiederholung liegt an der Gruppe, die Felder darin kommen je Gruppe höchstens einmal vor.

| Neue Gruppe | Nummer | Kardinalität | Enthält |
|---|---|---|---|
| Einzelne Medikamentengabe | 5281 | 1..* | Medikamente (5200) 1..1, Dosis (5202) 0..1 |
| Einzelne Infusionsgabe | 5282 | 1..* | Infusionen (5201) 1..1, Infusionsmenge (5203) 0..1 |
| Einzelner Gefäßzugang | 5283 | 0..* | Art, Ort, Seite, Größe, Anzahl und die drei Freitextfelder (5175 bis 5182), je 0..1 |
{:.grid}

Das Beispiel von oben sieht mit Gruppen so aus, wenn die beiden Dosen zu Fentanyl und Midazolam gehören:

| Gruppe „Einzelne Medikamentengabe“ (5281) | Medikamente (5200) | Dosis (5202) |
|---|---|---|
| 1 | Fentanyl i.v. | 0,1 mg |
| 2 | Midazolam i.v. | 5 mg |
| 3 | Adrenalin i.v. | nicht dokumentiert |
{:.grid}

Jede Zeile ist eine Gruppe. Die fehlende Dosis steht jetzt erkennbar bei Adrenalin, und jede Gruppe bleibt beim Sortieren oder Filtern als Ganzes erhalten.

Die Felder selbst bleiben unverändert: Nummern, Feldnamen, Wertelisten und Beschreibungen entsprechen der Spezifikation. Geändert ist allein die Struktur. Die Korrektur stellt damit im Modell her, was fachlich gemeint ist. Die Gruppen stehen in den Transaktionen [Erfassung Notfalleinsatzprotokoll](scenarios.html#notfalleinsatz) und [MIND-Export](scenarios.html#mind-export), im Questionnaire und in den logischen Modellen. Der MIND-Export als XML kann die flachen Felder weiter liefern, indem er die Gruppen in ihrer Reihenfolge auflöst. Der umgekehrte Weg ist nicht verlässlich möglich.

Erst mit dieser Korrektur lässt sich eine Medikamentengabe als eigene Ressource mit Wirkstoff, Applikationsweg und Dosis in die AKTIN Akte überführen, wie es der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.html#fml) zeigt.

**Ein doppeltes Feld ist nicht übernommen.** Die Gruppe „Abschlussbefunde bei Transport“ (5206) führt die Glasgow Coma Scale zweimal: als Pflichtfeld „GCS“ (5208, `GlasgowComaScale2`) mit dem Wertebereich 3 bis 15 und als optionales Feld „GCS-Summe“ (5224, `GCSWert2`). Beide meinen die Summe der Glasgow Coma Scale im Abschlussbefund. Die Zugehörigkeit der Felder stützt das: Das Feld 5208 gehört zu beiden Sichten, das Feld 5224 nur zum DIVI-Notfalleinsatzprotokoll. Der MIND führt für den Abschlussbefund also einen einzigen Wert der Glasgow Coma Scale, nur das DIVI-Notfalleinsatzprotokoll führt zwei. Zwei Felder für denselben Wert können sich widersprechen, und kein Empfänger kann dann entscheiden, welcher gilt. Die Transaktion [Erfassung Notfalleinsatzprotokoll](scenarios.html#notfalleinsatz) enthält deshalb nur das Feld 5208. Das Feld 5224 ist nicht Teil der Transaktion und damit weder im Questionnaire noch in der Lesesicht enthalten. Im ART-DECOR-Datensatz bleibt es sichtbar und trägt den Status „deprecated“, also abgekündigt. Die Transaktion umfasst so 261 der 262 Datenelemente.

Die Dopplung hat eine erkennbare Ursache. In den Gruppen „Erste Messwerte und Befunde“ und „Abschlussbefunde bei Transport“ stehen zuerst die Felder, die beide Sichten oder der MIND verwenden, danach die Felder, die nur das DIVI-Notfalleinsatzprotokoll kennt. Deren Beschreibung beginnt in der Regel mit „Erste Werte:“ beziehungsweise „Abschließende Werte:“. Der Zusatz kennzeichnet also die Herkunft eines Feldes und keine eigene fachliche Einheit. Die Felder beider Teile ergänzen einander, zum Beispiel der systolische und der diastolische Blutdruck. Eine eigene Untergruppe gibt es dafür nicht. Nur bei der Glasgow Coma Scale im Abschlussbefund steht derselbe Wert in beiden Teilen.

**Ein Schreibfehler in einer Werteliste ist berichtigt.** Die Werteliste „Beste verbale Reaktion“ der Glasgow Coma Scale führt in der Spezifikation die Anzeigenamen „Koversationsfähig verwirrt“ (Code 03) und „Koversationsfähig orientiert“ (Code 04). Dieser Leitfaden schreibt „Konversationsfähig“. Die Codes und ihre Bedeutung sind unverändert. Die Berichtigung steht im Code System [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.html), in der zugehörigen ConceptMap, in der Lesesicht der Transaktion und im ART-DECOR-Projekt. Systeme, die den Anzeigenamen in der Schreibweise der Spezifikation liefern, liefern damit einen Namen, der vom Code System abweicht. Maßgeblich ist der Code.

**Die Anzeigenamen der Verletzungsschwere nennen die Körperregion.** Die Werteliste „Verdachtsdiagnosen“ (5131) enthält 44 Codes von 2001 bis 2914. Die Spezifikation führt sie in elf Gruppen unter einer Überschrift für die Körperregion, zum Beispiel „SHT“ oder „Trauma obere Extremität“. Die Anzeigenamen selbst lauten nur „leicht“, „mittel“, „schwer“ und „lebensbedrohlich oder tödlich“. In der gedruckten Liste ist das eindeutig, weil die Überschrift darübersteht. In FHIR steht ein Code dagegen allein: Ein Coding trägt System, Code und Anzeigenamen, aber keine Überschrift. Wer „2702 mittel“ empfängt, erfährt aus dem Anzeigenamen nicht, dass eine Verletzung der oberen Extremität gemeint ist. Im Code System [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.html) nennen die Anzeigenamen dieser 44 Codes deshalb die Region, zum Beispiel „SHT: leicht“ für 2001 und „Trauma obere Extremität: mittel“ für 2702. Codes und Bedeutung sind unverändert. Die Änderung steht im Code System, in den beiden ConceptMaps der Verdachtsdiagnosen, in der Lesesicht der Transaktion und im ART-DECOR-Projekt. Wie beim Schreibfehler gilt: Systeme, die den Anzeigenamen in der Form der Spezifikation liefern, liefern einen Namen, der vom Code System abweicht. Maßgeblich ist der Code.

**Weitere Kandidaten.** Zwei mildere Formen desselben handwerklichen Fehlers sind noch nicht korrigiert. Freitextfelder wie „Sonstige Diagnose“ oder „Sonstige neurologische Auffälligkeiten“ hängen an einem Code „Sonstige“ in einem anderen Mehrfachfeld. Bei den beteiligten Rettungsmitteln und den Funkrufnamen der Fahrzeuge ist der Zusammenhang zu prüfen. Die Korrekturen sind als Vorschlag für die nächste Fassung der Spezifikation gedacht.

#### Vorhaben: von der Erfassung in die AKTIN Akte

Die klinisch relevanten Angaben des Notfalleinsatzprotokolls werden schrittweise in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“ überführt. Damit stehen sie der Notaufnahme in derselben Form zur Verfügung wie die dort erhobenen Daten.

{% include img.html img="Praeklinik-Erfassung-drei-Empfaenger.png" caption="Eine Erfassung beliefert drei Empfänger: externe Qualitätssicherung, Krankenhaus und AKTIN-Register" width="80%" %}

Der Weg hat vier Schritte:

1. **Erfassung.** Das Primärsystem des Einsatzteams erfasst die Daten nach dem [Questionnaire Erfassung Notfalleinsatzprotokoll](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.html). Die Antworten liegen als QuestionnaireResponse vor und tragen die Codes und Sonderwerte der Spezifikation unverändert. Felder mit Sonderwerten nehmen wie bisher Zahlen beziehungsweise Zeichenketten auf: Im Feld Herzfrequenz sind 67 Schläge pro Minute ebenso zulässig wie der Sonderwert -1. Das Questionnaire führt die Sonderwerte eines Feldes in einem Hilfetext auf.
2. **Transformation.** Skripte in der FHIR Mapping Language (FML) überführen die Antworten in FHIR-Ressourcen. Die Zielprofile bilden eine Synthese aus ISiK und den Anforderungen der Notfalldokumentation und werden mit dem Szenario Notaufnahme gemeinsam genutzt.
3. **Übersetzung.** ConceptMaps übersetzen die Codes der Spezifikation in Standardterminologien wie SNOMED CT.
4. **Auflösung der Sonderwerte.** Das FML-Mapping fängt die Sonderwerte auf und ersetzt sie durch die dafür vorgesehenen Elemente. Aus „nicht gemessen“ wird eine Observation ohne Wert mit `dataAbsentReason`, aus einem Grenzwert wie „größer 10 Sekunden“ ein Wert mit Komparator.

Am Beispiel der Medikation: Die Antwort `1001iv` im Feld Medikamente wird zu einer MedicationAdministration. Die ConceptMap [Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.html) liefert für `medicationCodeableConcept` den SNOMED-CT-Begriff 373492002 Fentanyl, die ConceptMap [ATC](ConceptMap-aktin-cm-medikamente-atc.html) den ATC-Code N02AB03. Die ConceptMap [Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.html) liefert für `dosage.route` den SNOMED-CT-Begriff 47625008 Intravenous route. Die Dosis aus dem Freitextfeld geht nach `dosage.text`.

{% include img.html img="Praeklinik-ConceptMap-Medikation.png" caption="Aus einem Code der Spezifikation werden über ConceptMaps Wirkstoff und Applikationsweg einer MedicationAdministration" width="80%" %}

Das zugehörige FML-Skript und das Verfahren beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.html#fml).

Die Codes mit der Endung `xx` („vorbehandelt mit …, sämtliche Applikationsformen“) bezeichnen eine Vorbehandlung und keine Gabe im Einsatz. Sie haben keinen Applikationsweg und sind eher als MedicationStatement abzubilden.

#### Nutzen für Hersteller und Empfänger

Hersteller setzen ein Questionnaire um statt eines Ressourcenmodells, und Empfänger erhalten Daten in den Profilen, die sie ohnehin unterstützen.

| Beteiligte | Was sie umsetzen | Was sie erhalten oder liefern |
|---|---|---|
| Hersteller präklinischer Dokumentationssysteme | Questionnaire anzeigen oder als Vorlage für die eigene Oberfläche nutzen, QuestionnaireResponse speichern | Wertebereiche und Regeln mit dem Questionnaire geliefert, MIND-Export aus der QuestionnaireResponse ableitbar |
| Krankenhäuser und Notaufnahmen | ISiK, das ohnehin verpflichtend ist | QuestionnaireResponse für die vollständige Ansicht des Protokolls und extrahierte Ressourcen zur Übernahme in das Krankenhausinformationssystem |
| AKTIN-Notaufnahmeregister | AKTIN Notfalldokumentation | Präklinische Ressourcen für die Episodenzusammenfassung, ohne erneute Erfassung |
| Externe Qualitätssicherung | MIND-XSD wie bisher | Unveränderter MIND-Export |
{:.grid}

Die Extraktion kann beim Hersteller oder beim Empfänger laufen. Die [FML-Module](fmlmodules.html) werden mit dem Leitfaden veröffentlicht und lassen sich auf einer FHIR-Engine ausführen, die StructureMaps unterstützt. Hersteller, die nur QuestionnaireResponses liefern, müssen die Abbildung auf Ressourcen nicht selbst umsetzen. Ob Hersteller nur QuestionnaireResponses oder auch die extrahierten Ressourcen liefern, ist noch festzulegen.

#### Klinisch relevante Elemente und Prioritäten

Von den 261 Elementen der Transaktion [Erfassung Notfalleinsatzprotokoll](scenarios.html#notfalleinsatz) sind 200 als klinisch relevant gekennzeichnet. Sie tragen Angaben, die für die weitere Behandlung von Bedeutung sind und in die Akte gehören. Dazu zählen auch die Angaben zur Person und zum Kostenträger sowie die Zeitpunkte der Reanimation. Die übrigen 62 Elemente dienen der Einsatzorganisation, der Statistik und der Qualitätssicherung, zum Beispiel die Zeiten des Einsatzablaufs.

Die Umsetzung erfolgt in fünf Stufen. In ART-DECOR führt jedes klinisch relevante Element die Eigenschaft `clinical` mit der Stufe als Wert, zum Beispiel `priority-1`.

| Priorität | Kriterium | Elemente |
|---|---|---|
| 1 | Kern der Übergabe: Person, Symptombeginn, erste Messwerte und Befunde, Vitalparameter bei Übergabe, Verdachtsdiagnose, Medikation, dazu der Standort des Rettungsmittels als Autor des Dokuments | 67 |
| 2 | Weitere kodierte Kernangaben, für die ein Zielprofil neu entsteht: Anamnese, Verletzungsmuster, Kernmaßnahmen, Abschlussbefunde, Eckdaten der Reanimation, Adresse und Kostenträger | 40 |
| 3 | Detailangaben zu den Stufen 1 und 2: Details zu Gefäßzugang, Beatmung und Defibrillation, Seitenbefunde bei Übergabe | 55 |
| 4 | Freitext-Ergänzungen („sonstige“) und Kontextangaben | 26 |
| 5 | Angaben nur der MIND-Sicht (Erstbefunde Verlegung) und Todesfeststellung | 12 |
{:.grid}

Die folgende Tabelle nennt für jedes der 200 Elemente die geplante FHIR-Ressource, das Zielprofil in der AKTIN Akte, die Priorität und Bemerkungen zur Umsetzung. „neu“ bedeutet, dass ein Zielprofil noch zu erstellen ist. Die Zuordnung ist ein Planungsstand und wird mit der Umsetzung fortgeschrieben.

| Nr. | Element/Feldname (Code) | FHIR-Ressource (Plan) | Zielprofil AKTIN Akte | Priorität | Bemerkungen |
|---|---|---|---|---|---|
|  | **Strukturdaten** |  |  |  |  |
| 5004 | Projekt-ID<br/>`ProjektID` | Organization | [aktin-pr-prae-standort](StructureDefinition-aktin-pr-prae-standort.html) | 1 | FHIR-Profil neu erstellt.<br/>Standort des dokumentierenden Rettungsmittels, zum Beispiel die Rettungswache. Autor der präklinischen Episodenzusammenfassung. Kein klinischer Inhalt, in die Priorität 1 vorgezogen, weil ein FHIR-Dokument einen Autor verlangt. |
|  | **Rettungstechnische Daten** |  |  |  |  |
| 5029 | Kollaps beobachtet<br/>`KollapsBeobachtet` | Observation | neu | 2 |  |
|  | **Zeiten Einsatzablauf** |  |  |  |  |
| 5039 | Symptombeginn länger als 24 h<br/>`SymptombeginnVor24h` | Condition.onset[x] (Zusatzangabe) | [aktin-pr-prae-verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html) | 1 | FHIR-Profil neu erstellt. |
| 5040 | Zeitpunkt Symptombeginn<br/>`Symptombeginn` | Condition.onset[x] | [aktin-pr-prae-verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html) | 1 | FHIR-Profil neu erstellt. |
| 5041 | Symptombeginn gesichert oder geschätzt<br/>`SymptombeginnGesichert` | Condition.onset[x] (Zusatzangabe) | [aktin-pr-prae-verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html) | 1 | FHIR-Profil neu erstellt. |
|  | **Patientendaten** |  |  |  |  |
| 5052 | Alter<br/>`Alter` | Patient.birthDate oder Observation (Alter) | aktin-pr-patient, [aktin-pr-prae-alter](StructureDefinition-aktin-pr-prae-alter.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `424144002` Current chronological age<br/>LOINC: `30525-0` Age |
| 5053 | Alter gesichert oder geschätzt<br/>`ValiditaetAlter` | Observation (Extension am Alter) | [aktin-pr-prae-alter](StructureDefinition-aktin-pr-prae-alter.html) | 1 | FHIR-Profil neu erstellt.<br/>Extension [aktin-xt-prae-alter-sicherheit](StructureDefinition-aktin-xt-prae-alter-sicherheit.html) |
| 5054 | Geschlecht<br/>`Geschlecht` | Patient.gender | aktin-pr-patient | 1 |  |
| 5055 | Nachname<br/>`PatName` | Patient.name | aktin-pr-patient | 1 |  |
| 5056 | Pseudonym verwendet<br/>`PatPseudonym` | Patient.name (Zusatzangabe) | aktin-pr-patient | 3 |  |
| 5057 | Vorname<br/>`PatVorname` | Patient.name | aktin-pr-patient | 1 |  |
| 5058 | Geburtsdatum<br/>`PatGebDat` | Patient.birthDate | aktin-pr-patient | 1 |  |
| 5059 | Geburtsdatum geschätzt<br/>`GebDatGeschaetzt` | Patient.birthDate (Zusatzangabe) | aktin-pr-patient | 3 |  |
| 5060 | Wohnadresse Straße<br/>`Strasse` | Patient.address | aktin-pr-patient | 2 |  |
| 5061 | Wohnadresse Postleitzahl<br/>`Plz` | Patient.address | aktin-pr-patient | 2 |  |
| 5062 | Wohnadresse Ort<br/>`Ort` | Patient.address | aktin-pr-patient | 2 |  |
| 5063 | Krankenkasse<br/>`Kasse` | Coverage | aktin-pr-kostentrager | 2 |  |
| 5064 | Kassennummer<br/>`KasseNr` | Coverage | aktin-pr-kostentrager | 2 |  |
| 5065 | Versichertennummer<br/>`VersNr` | Coverage | aktin-pr-kostentrager | 2 |  |
| 5066 | Notfallgeschehen und Anamnese<br/>`Notfallgeschehen` | Composition.section (Narrativ) | neu | 2 |  |
| 5067 | BMI unter 40<br/>`BMIunter40` | Observation | neu | 4 |  |
| 5068 | Versorgungssituation vor dem Notfall<br/>`Versorgungssituation` | Observation | neu | 3 |  |
| 5069 | Antikoagulation vor dem Notfall<br/>`AntikoagulanzienVorEreignis` | MedicationStatement oder Observation | neu | 2 |  |
| 5070 | Ersthelfermaßnahmen<br/>`Ersthelfermassnahmen` | Procedure | neu | 3 |  |
| 5071 | Dialysepflicht<br/>`Dialysepflichtigkeit` | Condition oder Observation | neu | 3 |  |
| 5072 | Bekannte Infektiosität<br/>`Infektiositaet` | Flag oder Condition | neu | 2 |  |
| 5073 | Vitale Probleme (cABCDE)<br/>`VitalProblem` | Observation | neu | 2 |  |
|  | **Erste Messwerte und Befunde** |  |  |  |  |
| 5075 | Bewusstseinslage<br/>`Bewusstsein1` | Observation | [aktin-pr-prae-bewusstseinslage](StructureDefinition-aktin-pr-prae-bewusstseinslage.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `6942003` Level of consciousness<br/>LOINC: `67775-7` Level of responsiveness |
| 5076 | GCS<br/>`GlasgowComaScale1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5077 | Neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeiten1` | Observation | [aktin-pr-prae-neurologische-auffaelligkeit](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `102957003` Neurological finding |
| 5078 | Blutdruck systolisch<br/>`SystolischerBlutdruck1` | Observation | aktin-pr-vitalsigns-blutdruck | 1 | SNOMED CT: `271649006` Systolic blood pressure<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5079 | EKG-Befund<br/>`EKGBefund1` | Observation | [aktin-pr-prae-ekg-befund](StructureDefinition-aktin-pr-prae-ekg-befund.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `271921002` Electrocardiogram finding<br/>LOINC: `8601-7` EKG impression |
| 5080 | Herzfrequenz<br/>`Herzfrequenz1` | Observation | aktin-pr-vitalsigns-herzfrequenz | 1 | SNOMED CT: `364075005` Heart rate<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5081 | Atemfrequenz<br/>`Atemfrequenz1` | Observation | aktin-pr-vitalsigns-atemfrequenz | 1 | SNOMED CT: `86290005` Respiratory rate<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5082 | Sauerstoffsättigung (SpO₂)<br/>`Sauerstoffsaettigung1` | Observation | aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung | 1 | SNOMED CT: `442476006` Arterial oxygen saturation<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5083 | Rekapillarisierungszeit<br/>`Rekapillarisierungszeit` | Observation | [aktin-pr-prae-rekapillarisierungszeit](StructureDefinition-aktin-pr-prae-rekapillarisierungszeit.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `15527001` Capillary filling<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5084 | Schmerz (NRS)<br/>`Schmerzempfinden1` | Observation | aktin-pr-vitalsigns-schmerz | 1 | SNOMED CT: `225908003` Pain score<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5085 | Schmerz tolerabel<br/>`Schmerzerleben` | Observation | [aktin-pr-prae-schmerz-tolerabel](StructureDefinition-aktin-pr-prae-schmerz-tolerabel.html) | 1 | FHIR-Profil neu erstellt.<br/>Kein Standardcode, AKTIN-Code aus aktin-cs-beobachtungen. |
| 5086 | Blutzucker<br/>`Blutzuckerwert1` | Observation | [aktin-pr-prae-blutzucker](StructureDefinition-aktin-pr-prae-blutzucker.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `434912009` Blood glucose concentration<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5087 | Einheit Blutzucker<br/>`BlutzuckerEinheit` | Observation.valueQuantity (Einheit) | [aktin-pr-prae-blutzucker](StructureDefinition-aktin-pr-prae-blutzucker.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `434912009` Blood glucose concentration |
| 5088 | Körpertemperatur<br/>`Temperatur` | Observation | aktin-pr-vitalsigns-korperkerntemperatur | 1 | SNOMED CT: `276885007` Core body temperature<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5089 | Atmung (klinisch)<br/>`Atmung1` | Observation | [aktin-pr-prae-atmung](StructureDefinition-aktin-pr-prae-atmung.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `106048009` Respiratory finding<br/>LOINC: `11443-9` Physical findings of Respiratory system |
| 5090 | Hautbefund<br/>`Hautbefunde` | Observation | [aktin-pr-prae-hautbefund](StructureDefinition-aktin-pr-prae-hautbefund.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `106076001` Skin finding<br/>LOINC: `8709-8` Physical findings of Skin |
| 5091 | Psychischer Zustand<br/>`Psyche1` | Observation | [aktin-pr-prae-psychischer-zustand](StructureDefinition-aktin-pr-prae-psychischer-zustand.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `363870007` Mental state, behavior / psychosocial function observable<br/>LOINC: `8693-4` Mental status |
| 5092 | Pupillenweite<br/>`Pupillenweite1` | Observation | aktin-pr-pupillenweite | 1 | SNOMED CT: `363953003` Size of pupil<br/>Gilt je Auge nur, wenn das Feld je Seite leer ist. „Anisokorie“ wird zur Pupillensymmetrie: aktin-pr-prae-pupillensymmetrie, FHIR Profile neu erstellt, SNOMED CT: `301942005` Finding of proportion of pupil |
| 5093 | Lichtreaktion<br/>`Lichtreaktion1` | Observation | aktin-pr-pupillenreaktion | 1 | SNOMED CT: `45832002` Pupil afferent light reaction<br/>Werte als LOINC-Antwortcodes. Gilt je Auge nur, wenn das Feld je Seite leer ist. |
| 5094 | etCO₂ unter Beatmung<br/>`EtCO2Wert1` | Observation | [aktin-pr-prae-etco2](StructureDefinition-aktin-pr-prae-etco2.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `250790007` End tidal carbon dioxide partial pressure<br/>LOINC: `19891-1` Carbon dioxide [Partial pressure] in Exhaled gas --at end expiration<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5095 | Zeitpunkt Erstbefund<br/>`ZeitErsteWerte` | Observation.effective[x] | alle Befundprofile | 1 |  |
| 5096 | GCS Augenöffnen<br/>`GCSAugenOeffnen1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5097 | GCS verbale Reaktion<br/>`GCSVerbaleReaktion1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5098 | GCS Motorik Arm rechts<br/>`GCSMotorischArmRechts1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5099 | GCS Motorik Arm links<br/>`GCSMotorischArmLinks1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5100 | GCS Motorik Bein rechts<br/>`GCSMotorischBeinRechts1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5101 | GCS Motorik Bein links<br/>`GCSMotorischBeinLinks1` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score |
| 5102 | Sonstige neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeitenSonstige1` | Observation | [aktin-pr-prae-neurologische-auffaelligkeit](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `102957003` Neurological finding |
| 5103 | Kraft Arm rechts<br/>`ExtremitaetenbewegungArmRechts1` | Observation | [aktin-pr-prae-extremitaetenbewegung](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `271708004` Finding of power of skeletal muscle |
| 5104 | Kraft Arm links<br/>`ExtremitaetenbewegungArmLinks1` | Observation | [aktin-pr-prae-extremitaetenbewegung](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `271708004` Finding of power of skeletal muscle |
| 5105 | Kraft Bein rechts<br/>`ExtremitaetenbewegungBeinRechts1` | Observation | [aktin-pr-prae-extremitaetenbewegung](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `271708004` Finding of power of skeletal muscle |
| 5106 | Kraft Bein links<br/>`ExtremitaetenbewegungBeinLinks1` | Observation | [aktin-pr-prae-extremitaetenbewegung](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `271708004` Finding of power of skeletal muscle |
| 5107 | Pupillenweite rechts<br/>`PupillenweiteRechts1` | Observation | aktin-pr-pupillenweite | 1 | SNOMED CT: `363953003` Size of pupil<br/>„entrundet“ wird zur Pupillenform: aktin-pr-prae-pupillenform, FHIR Profile neu erstellt, SNOMED CT: `363954009` Pupil shape |
| 5108 | Pupillenweite links<br/>`PupillenweiteLinks1` | Observation | aktin-pr-pupillenweite | 1 | SNOMED CT: `363953003` Size of pupil<br/>„entrundet“ wird zur Pupillenform: aktin-pr-prae-pupillenform, FHIR Profile neu erstellt, SNOMED CT: `363954009` Pupil shape |
| 5109 | Lichtreaktion rechts<br/>`LichtreaktionRechts1` | Observation | aktin-pr-pupillenreaktion | 1 | SNOMED CT: `45832002` Pupil afferent light reaction<br/>Werte als LOINC-Antwortcodes |
| 5110 | Lichtreaktion links<br/>`LichtreaktionLinks1` | Observation | aktin-pr-pupillenreaktion | 1 | SNOMED CT: `45832002` Pupil afferent light reaction<br/>Werte als LOINC-Antwortcodes |
| 5111 | Blutdruck diastolisch<br/>`DiastolischerBlutdruck1` | Observation | aktin-pr-vitalsigns-blutdruck | 1 | SNOMED CT: `271650006` Diastolic blood pressure<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5112 | SpO₂ bei Raumluft gemessen<br/>`SauerstoffsaettigungRaumluft1` | Observation | [aktin-pr-prae-spo2-raumluft](StructureDefinition-aktin-pr-prae-spo2-raumluft.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `722742002` Breathing room air |
| 5113 | Herzaktion rhythmisch<br/>`HerzfrequenzRhythmisch1` | Observation | [aktin-pr-prae-herzrhythmus](StructureDefinition-aktin-pr-prae-herzrhythmus.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `364074009` Regularity of heart rhythm<br/>LOINC: `88104-5` Rhythmic or arrhythmic heart rate |
| 5114 | qSOFA-Score<br/>`qSOFA` | Observation | [aktin-pr-prae-qsofa](StructureDefinition-aktin-pr-prae-qsofa.html) | 1 | FHIR-Profil neu erstellt.<br/>LOINC: `96791-9` Quick SOFA score<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5115 | NEWS2-Score<br/>`NEWS2Score` | Observation | [aktin-pr-prae-news2](StructureDefinition-aktin-pr-prae-news2.html) | 1 | FHIR-Profil neu erstellt.<br/>Kein Standardcode, AKTIN-Code aus aktin-cs-beobachtungen.<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
|  | **Erstbefunde Verlegung** |  |  |  |  |
| 5117 | Beatmung bei Verlegung<br/>`VBeatmung` | Observation | neu | 5 |  |
| 5118 | Differenzierte Beatmung (FiO₂ > 0,4)<br/>`VBeatmungDetail` | Observation | neu | 5 |  |
| 5119 | Katecholaminpflichtig<br/>`KatecholaminPflicht` | Observation | neu | 5 |  |
| 5120 | Mehr als ein Katecholamin<br/>`KatecholaminTherapie` | Observation | neu | 5 |  |
| 5121 | Laufende Sedierung oder Narkose<br/>`FortlaufendSedierung` | Observation | neu | 5 |  |
| 5122 | Vigilanzminderung (GCS < 9)<br/>`VigilanzMinderung` | Observation | neu | 5 |  |
| 5123 | Invasive Blutdruckmessung<br/>`InvasivBlutdruck` | Observation | neu | 5 |  |
| 5124 | Spezielle Devices<br/>`SpezDevices` | Observation | neu | 5 |  |
| 5125 | Anzahl Perfusoren<br/>`AnzahlPerfusor` | Observation | neu | 5 |  |
|  | **Diagnosen** |  |  |  |  |
| 5131 | Verdachtsdiagnosen<br/>`Diagnose` | Condition | [aktin-pr-prae-verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html) | 1 | FHIR-Profil neu erstellt. |
| 5132 | Sonstige Diagnose ZNS<br/>`DiagnoseSonstige_ZNS` | Condition | neu | 4 |  |
| 5133 | Sonstige Diagnose Herz-Kreislauf<br/>`DiagnoseSonstige_HerzKreislauf` | Condition | neu | 4 |  |
| 5134 | Sonstige Diagnose Atmung<br/>`DiagnoseSonstige_Atmung` | Condition | neu | 4 |  |
| 5135 | Sonstige Diagnose Abdomen<br/>`DiagnoseSonstige_Abdomen` | Condition | neu | 4 |  |
| 5136 | Sonstige Diagnose Psychiatrie<br/>`DiagnoseSonstige_Psychiatrie` | Condition | neu | 4 |  |
| 5137 | Sonstige Diagnose Stoffwechsel<br/>`DiagnoseSonstige_Stoffwechsel` | Condition | neu | 4 |  |
| 5138 | Sonstige Diagnose Pädiatrie<br/>`DiagnoseSonstige_Paediatrie` | Condition | neu | 4 |  |
| 5139 | Sonstige Diagnose Gynäkologie<br/>`DiagnoseSonstige_Gynaekologie` | Condition | neu | 4 |  |
| 5140 | Sonstige Diagnose, übrige<br/>`DiagnoseSonstige_Sonstige` | Condition | neu | 4 |  |
| 5141 | Heimbeatmung<br/>`Heimbeatmung` | DeviceUseStatement oder Observation | neu | 3 |  |
| 5142 | Heimsauerstoff<br/>`Heimsauerstoff` | DeviceUseStatement oder Observation | neu | 3 |  |
| 5143 | Erstdiagnosen (Freitext)<br/>`Erstdiagnosen` | Condition | neu | 2 |  |
|  | **Verletzungen im Detail** |  |  |  |  |
| 5145 | Verletzungsmuster<br/>`Verletzungsmuster` | Condition | neu | 2 |  |
| 5146 | Unfallursache<br/>`Unfallursache` | Observation | aktin-pr-unfallursache | 2 | LOINC: `11375-3` Injury intent |
| 5147 | Unfallmechanismus<br/>`Unfallmechanismus` | Observation | neu | 2 |  |
| 5148 | Unfallhergang<br/>`Unfallhergang` | Observation | neu | 2 |  |
| 5149 | Helm getragen<br/>`HelmPat` | Observation | neu | 3 |  |
| 5150 | Penetrierende Verletzung<br/>`Penetrierend` | Observation | neu | 3 |  |
| 5151 | Instabile Verletzung<br/>`Instabil` | Observation | neu | 3 |  |
| 5152 | Sensomotorisches Defizit<br/>`SensomotorDefizit` | Observation | neu | 3 |  |
| 5153 | Amputation<br/>`Amputation` | Observation | neu | 3 |  |
| 5154 | Unfallart (Zusatz)<br/>`Unfallhergang2` | Observation | neu | 3 |  |
| 5155 | Sonstige Verletzung<br/>`VerletzungenSonstige` | Condition | neu | 4 |  |
| 5156 | Sonstige Gewalteinwirkung<br/>`GewaltSonstige` | Observation | neu | 4 |  |
|  | **Scores** |  |  |  |  |
| 5158 | NACA-Score<br/>`NACAScore` | Observation | neu | 2 |  |
|  | **Rettungsdienstliche Maßnahmen** |  |  |  |  |
| 5161 | Atemwegsmaßnahmen<br/>`Airway` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5162 | Atemunterstützung und Beatmung<br/>`Atemunterst` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5163 | Gefäßzugang<br/>`CirculationZugang` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5164 | Spezielle Maßnahmen<br/>`SpezMassn` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5165 | 12-Kanal-EKG<br/>`EKG12Kanal` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5166 | Medizintechnik<br/>`Medizintechnik` | DeviceUseStatement oder Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5167 | Lagerung und Rettungstechnik<br/>`LagTrans` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 2 |  |
| 5168 | Eigenverantwortliche heilkundliche Maßnahmen<br/>`DurchfHeilkundlMassn` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5170 | Atemwegsmaßnahmen (Detail)<br/>`Airway2` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5171 | Tubusgröße<br/>`EndotrachealGroesse` | Procedure (Device) | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5172 | Sauerstoff (l/min)<br/>`SauerstoffgabeLiterMin` | MedicationAdministration oder Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5173 | Anzahl Intubationsversuche<br/>`IntubationVersuchAnzahl` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5174 | Vorhandene Zugänge<br/>`CirculationZugang2` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5175 | Art Gefäßzugang<br/>`ZugangArt` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5176 | Art Gefäßzugang, sonstige<br/>`ZugangArtSonstige` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
| 5177 | Ort Gefäßzugang<br/>`ZugangOrt` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5178 | Ort Gefäßzugang, sonstiger<br/>`ZugangOrtSonstige` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
| 5179 | Seite Gefäßzugang<br/>`ZugangSeite` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5180 | Größe Gefäßzugang<br/>`ZugangGroesse` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5181 | Größe Gefäßzugang, sonstige<br/>`ZugangGroesseSonstige` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
| 5182 | Anzahl Gefäßzugänge<br/>`ZugangAnzahl` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5183 | Zugang erschwert<br/>`ZugangErschwert` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5184 | Beatmungsform<br/>`Beatmung` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5185 | FiO₂ maximal<br/>`BeatmungFiO2` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5186 | Beatmungsfrequenz maximal<br/>`BeatmungAF` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5187 | Atemminutenvolumen maximal<br/>`BeatmungAMV` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5188 | PEEP maximal<br/>`BeatmungPEEP` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5189 | Spitzendruck maximal<br/>`BeatmungPmax` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5190 | Art des Defibrillators<br/>`DefiArtGeraet` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5191 | Zeitpunkt erster Schock<br/>`DefiSchockZ1` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5192 | Anzahl Schocks<br/>`DefiSchockAnzahl` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5193 | Energie maximal<br/>`DefiSchockEnergie` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5194 | Weitere Maßnahmen<br/>`MassnahmenWeitere` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5195 | Lagerung, sonstige<br/>`MassnahmenLagerungSonstige` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
| 5196 | Anzahl Spritzenpumpen<br/>`MassnahmenSpritzenpumpenAnzahl` | Observation | neu, nach dem Vorbild von ISiKProzedur | 3 |  |
| 5197 | Sonstige Maßnahmen<br/>`MassnahmenSonstige` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
| 5198 | Heilkundliche Maßnahmen (Freitext)<br/>`DurchfHeilkundlMassnText` | Procedure | neu, nach dem Vorbild von ISiKProzedur | 4 |  |
|  | **Medikamentöse Therapie** |  |  |  |  |
| 5200 | Medikamente<br/>`Medikamentengabe` | MedicationAdministration | [aktin-pr-prae-medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html), [aktin-pr-prae-vorbehandlung](StructureDefinition-aktin-pr-prae-vorbehandlung.html) | 1 | FHIR-Profil neu erstellt.<br/>Codes mit der Endung xx („vorbehandelt mit …“) bezeichnen eine Vorbehandlung und keine Gabe im Einsatz: MedicationStatement statt MedicationAdministration, ohne Applikationsweg. |
| 5201 | Infusionen<br/>`Infusionsgabe` | MedicationAdministration | [aktin-pr-prae-medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html), [aktin-pr-prae-vorbehandlung](StructureDefinition-aktin-pr-prae-vorbehandlung.html) | 1 | FHIR-Profil neu erstellt.<br/>Die Codes 3097xx und 3197xx („vorbehandelt mit …“) bezeichnen eine Vorbehandlung: MedicationStatement, ohne Applikationsweg. „Sonstige Infusion“ (3198) ist in der ConceptMap einer Darreichungsform zugeordnet und keinem Wirkstoff, die Zuordnung ist zu prüfen. |
| 5202 | Dosis<br/>`MedikamentengabeDosis` | MedicationAdministration | [aktin-pr-prae-medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html) | 1 | FHIR-Profil neu erstellt. |
| 5203 | Infusionsmenge<br/>`InfusionsgabeMenge` | MedicationAdministration | [aktin-pr-prae-medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html) | 1 | FHIR-Profil neu erstellt. |
| 5204 | Lysetherapie<br/>`Lysetherapie` | MedicationAdministration oder Procedure | neu | 2 |  |
| 5205 | Beginn Lysetherapie<br/>`LysetherapieBeginn` | MedicationAdministration oder Procedure | neu | 2 |  |
|  | **Abschlussbefunde bei Transport** |  |  |  |  |
| 5207 | Bewusstseinslage<br/>`Bewusstsein2` | Observation | [aktin-pr-prae-bewusstseinslage](StructureDefinition-aktin-pr-prae-bewusstseinslage.html) | 1 | Dasselbe Profil wie im Erstbefund (5075), mit dem Befundzeitpunkt „Abschlussbefund“.<br/>Seit dem 16.12.2026 in der Priorität 1 |
| 5208 | GCS<br/>`GlasgowComaScale2` | Observation | aktin-pr-vitalsigns-glasgow-coma-scale | 1 | SNOMED CT: `248241002` Glasgow coma score<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5209 | Neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeiten2` | Observation | neu | 2 |  |
| 5210 | Blutdruck systolisch<br/>`SystolischerBlutdruck2` | Observation | aktin-pr-vitalsigns-blutdruck | 1 | SNOMED CT: `271649006` Systolic blood pressure<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5211 | EKG-Befund<br/>`EKGBefund2` | Observation | neu | 2 |  |
| 5212 | Herzfrequenz<br/>`Herzfrequenz2` | Observation | aktin-pr-vitalsigns-herzfrequenz | 1 | SNOMED CT: `364075005` Heart rate<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5213 | Atemfrequenz<br/>`Atemfrequenz2` | Observation | aktin-pr-vitalsigns-atemfrequenz | 1 | SNOMED CT: `86290005` Respiratory rate<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5214 | Sauerstoffsättigung (SpO₂)<br/>`Sauerstoffsaettigung2` | Observation | aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung | 1 | SNOMED CT: `442476006` Arterial oxygen saturation<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5215 | Schmerz (NRS)<br/>`Schmerzempfinden2` | Observation | aktin-pr-vitalsigns-schmerz | 1 | SNOMED CT: `225908003` Pain score<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5216 | Atmung (klinisch)<br/>`Atmung2` | Observation | neu | 2 |  |
| 5217 | Psychischer Zustand<br/>`Psyche2` | Observation | neu | 2 |  |
| 5218 | Pupillenweite<br/>`Pupillenweite2` | Observation | aktin-pr-pupillenweite | 2 | SNOMED CT: `363953003` Size of pupil |
| 5219 | Lichtreaktion<br/>`Lichtreaktion2` | Observation | aktin-pr-pupillenreaktion | 2 | SNOMED CT: `45832002` Pupil afferent light reaction |
| 5222 | Zeitpunkt Abschlussbefund<br/>`ZeitWerte2` | Observation.effective[x] | alle Befundprofile | 1 |  |
| 5223 | Neurologischer Verlauf<br/>`NeurologieVerlauf` | Observation | neu | 3 |  |
| 5225 | Sonstige neurologische Auffälligkeiten<br/>`NeurologischeAuffaelligkeitenSonstige2` | Observation | neu | 4 |  |
| 5226 | Kraft Arm rechts<br/>`ExtremitaetenbewegungArmRechts2` | Observation | neu | 3 |  |
| 5227 | Kraft Arm links<br/>`ExtremitaetenbewegungArmLinks2` | Observation | neu | 3 |  |
| 5228 | Kraft Bein rechts<br/>`ExtremitaetenbewegungBeinRechts2` | Observation | neu | 3 |  |
| 5229 | Kraft Bein links<br/>`ExtremitaetenbewegungBeinLinks2` | Observation | neu | 3 |  |
| 5230 | Pupillenweite rechts<br/>`PupillenweiteRechts2` | Observation | aktin-pr-pupillenweite | 3 | SNOMED CT: `363953003` Size of pupil |
| 5231 | Pupillenweite links<br/>`PupillenweiteLinks2` | Observation | aktin-pr-pupillenweite | 3 | SNOMED CT: `363953003` Size of pupil |
| 5232 | Lichtreaktion rechts<br/>`LichtreaktionRechts2` | Observation | aktin-pr-pupillenreaktion | 3 | SNOMED CT: `45832002` Pupil afferent light reaction |
| 5233 | Lichtreaktion links<br/>`LichtreaktionLinks2` | Observation | aktin-pr-pupillenreaktion | 3 | SNOMED CT: `45832002` Pupil afferent light reaction |
| 5234 | Blutdruck diastolisch<br/>`DiastolischerBlutdruck2` | Observation | aktin-pr-vitalsigns-blutdruck | 1 | SNOMED CT: `271650006` Diastolic blood pressure<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5235 | SpO₂ bei Raumluft gemessen<br/>`SauerstoffsaettigungRaumluft2` | Observation | [aktin-pr-prae-spo2-raumluft](StructureDefinition-aktin-pr-prae-spo2-raumluft.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `722742002` Breathing room air |
| 5236 | Herzaktion rhythmisch<br/>`HerzfrequenzRhythmisch2` | Observation | neu | 3 |  |
| 5240 | Bemerkungen<br/>`Bemerkungen` | Composition.section (Narrativ) | neu | 4 |  |
|  | **Abschlussbefunde bei Transport und ambulanter Versorgung** |  |  |  |  |
| 5242 | Blutzucker (letzter Wert)<br/>`Blutzuckerwert2` | Observation | [aktin-pr-prae-blutzucker](StructureDefinition-aktin-pr-prae-blutzucker.html) | 1 | FHIR-Profil neu erstellt.<br/>SNOMED CT: `434912009` Blood glucose concentration<br/>Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
| 5243 | etCO₂ (letzter Wert)<br/>`EtCO2Wert2` | Observation | neu | 2 | Feld mit Sonderwerten im Wertebereich, das FML-Mapping löst sie auf. |
|  | **Einsatzbesonderheiten** |  |  |  |  |
| 5252 | Zustand vor dem Notfall<br/>`PreEmergencyStatus` | Observation | neu | 3 |  |
|  | **Reanimation** |  |  |  |  |
| 5254 | Reanimationssituation<br/>`Reanimationssituation` | Procedure | neu | 2 |  |
|  | **Reanimation im Detail** |  |  |  |  |
| 5256 | Reanimationstechnik<br/>`Reanimationstechnik` | Procedure | neu | 3 |  |
| 5257 | Vermutete Ursache Kreislaufstillstand<br/>`URKRSTST` | Observation | neu | 2 |  |
| 5258 | Zusammenhang mit Sport<br/>`SPORT` | Observation | neu | 4 |  |
| 5260 | Kollaps beobachtet durch<br/>`ZCKB` | Procedure.performer oder Observation | neu | 3 |  |
| 5261 | Herzdruckmassage begonnen durch<br/>`ZCHDM` | Procedure.performer oder Observation | neu | 3 |  |
| 5262 | Erste Defibrillation durch<br/>`ZCDEFI` | Procedure.performer oder Observation | neu | 3 |  |
| 5263 | Beginn Herzdruckmassage<br/>`ZHDM` | Procedure.performed[x] | neu | 2 |  |
| 5264 | Zeitpunkt erste Defibrillation<br/>`ZDEFI1` | Procedure.performed[x] | neu | 2 |  |
| 5265 | Zeitpunkt erster ROSC<br/>`ZROSC1` | Observation | neu | 2 |  |
| 5266 | ROSC erreicht<br/>`ROSC` | Observation | neu | 2 |  |
| 5267 | Zustand bei Klinikaufnahme<br/>`KHAUF` | Observation | neu | 2 |  |
| 5268 | Ende der Reanimationsmaßnahmen<br/>`ZTOD` | Procedure.performed[x] | neu | 2 |  |
| 5269 | Reanimationsverlauf<br/>`ReanimationJa` | Observation | neu | 3 |  |
| 5272 | Grund keine Reanimation<br/>`ReanimationNein` | Procedure (status not-done, statusReason) | neu | 3 |  |
| 5273 | Grund keine Reanimation, sonstiger<br/>`ReanimationNeinSonstige` | Procedure (status not-done, statusReason) | neu | 4 |  |
| 5274 | Ursache, sonstige<br/>`UrsacheSonstige` | Observation | neu | 4 |  |
| 5275 | Kollaps beobachtet durch, sonstige<br/>`KollapsBeobachtetSonstige` | Procedure.performer oder Observation | neu | 4 |  |
| 5276 | Herzdruckmassage begonnen durch, sonstige<br/>`BeginnHDMSonstige` | Procedure.performer oder Observation | neu | 4 |  |
| 5277 | Erste Defibrillation durch, sonstige<br/>`ErsteDefiSonstige` | Procedure.performer oder Observation | neu | 4 |  |
| 5278 | Todesumstände<br/>`TodInfo` | Observation | neu | 5 |  |
| 5279 | Todesart<br/>`TodArt` | Observation | neu | 5 |  |
| 5280 | Todeszeitpunkt<br/>`TodZeit` | Patient.deceasedDateTime | neu | 5 |  |
{:.grid}

#### Profile der Priorität 1

Für die 67 Elemente der Priorität 1 liegen die Zielprofile als Entwurf vor. Die Tabelle oben nennt je Element das Profil.

* **Wiederverwendete Profile.** Blutdruck, Herzfrequenz, Atemfrequenz, Sauerstoffsättigung, Körpertemperatur, Schmerzstärke, Glasgow Coma Scale, Pupillenweite, Pupillenreaktion und die Angaben zur Person verwenden unverändert die Profile des Szenarios Notaufnahme.
* **Neue Profile.** Für Inhalte, die es im Szenario Notaufnahme nicht gibt, kommen 20 Profile mit dem Namensbestandteil `prae` hinzu: Befunde wie [Bewusstseinslage](StructureDefinition-aktin-pr-prae-bewusstseinslage.html), [EKG-Befund](StructureDefinition-aktin-pr-prae-ekg-befund.html) und [Blutzucker](StructureDefinition-aktin-pr-prae-blutzucker.html), die [Verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.html) auf Basis von ISiKDiagnose, die [Medikamenten- und Infusionsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html) auf Basis von ISiKMedikationsVerabreichung und die [Vorbehandlung](StructureDefinition-aktin-pr-prae-vorbehandlung.html) auf Basis von ISiKMedikationsInformation. Der [Notfalleinsatz](StructureDefinition-aktin-pr-prae-einsatz.html) ist als knappes Encounter-Profil der gemeinsame Bezugspunkt.
* **Erstbefund und Abschlussbefund.** Dieselben Profile kommen im Einsatz zweimal vor: beim Erstbefund und beim Abschlussbefund bei Übergabe. Jede Observation trägt deshalb neben ihrer fachlichen Kategorie eine zweite Kategorie aus dem Code System [Befundzeitpunkt](CodeSystem-aktin-cs-prae-befundzeitpunkt.html) mit dem Wert `erstbefund` oder `abschlussbefund`. Das gilt auch für die wiederverwendeten Profile. Die Unterscheidung hängt damit nicht an der Zeitangabe.
* **Kodierte Befunde.** Die neuen Befundprofile tragen als Wert SNOMED-CT-Codes. Je Werteliste der Spezifikation übersetzt eine ConceptMap die Codes, zum Beispiel [Bewusstseinslage](ConceptMap-aktin-cm-prae-bewusstseinslage.html) oder [EKG-Befund](ConceptMap-aktin-cm-prae-ekg-befund.html). Für die Glasgow Coma Scale führen drei ConceptMaps auf die LOINC-Antwortcodes der deutschen Basisprofile.
* **Sonderwerte.** Dieselben ConceptMaps bilden die Sonderwerte ab: „nicht untersucht“ und „nicht gemessen“ auf `dataAbsentReason` mit dem Wert `not-performed`, „nicht beurteilbar“ und „nicht messbar“ auf `unknown`.
* **Alter als Observation.** Das [Alter](StructureDefinition-aktin-pr-prae-alter.html) ist eine Observation und keine Extension an der Person. Dafür gibt es drei Gründe. Erstens ist das Alter im Notfalleinsatzprotokoll ein Pflichtfeld, das Geburtsdatum nicht. Im Einsatz ist das Alter oft geschätzt, und aus `Patient.birthDate` lässt es sich dann nicht berechnen. Zweitens gilt ein Alter nur zu einem Zeitpunkt. Die Observation trägt diesen Zeitpunkt, eine Angabe an der Person veraltet, sobald ein empfangendes System die Person in seinen Bestand übernimmt. Drittens gibt es für das Alter keine verbreitete Standard-Extension an der Person, wohl aber Standardcodes für die Beobachtung. Ist das Geburtsdatum bekannt, steht es zusätzlich in `Patient.birthDate`. Im Szenario Notaufnahme wird das Alter nicht übermittelt, weil es sich dort aus Geburtsdatum und Aufnahmezeitpunkt berechnen lässt.
* **Mehrfachangaben.** Felder mit mehreren Ausprägungen, zum Beispiel EKG-Befund oder Hautbefund, ergeben je Ausprägung eine eigene Observation.

<a name="snomed-zuordnungen"></a>
Die Zuordnungen nach SNOMED CT sind fachlich vorgeprüft, und die Codes sind gegen die internationale Ausgabe von SNOMED CT geprüft. Im Kommentierungsverfahren stehen die Zuordnungen zum Peer-Review. Wo kein passender Code gefunden wurde, ist das in der ConceptMap als `unmatched` ausgewiesen.

<a name="episodenzusammenfassung"></a>
#### Präklinische Episodenzusammenfassung

Die Ressourcen aus einem Notfalleinsatz bilden ein FHIR-Dokument, die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.html) im [Dokument-Bundle](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.html). Sie ist das Gegenstück zur Episodenzusammenfassung der Notaufnahme und umfasst vorerst die Profile der Priorität 1. Dokumenttyp ist LOINC 67796-3 (EMS patient care report).

| Abschnitt | LOINC | Inhalt |
|---|---|---|
| Vitalparameter und Scores | 8716-3 | Messwerte, qSOFA, NEWS2, Schmerz und Alter |
| Befunde | 29545-1 | Bewusstseinslage, neurologische Auffälligkeiten, Pupillen, EKG, Atmung, Haut, psychischer Zustand |
| Verdachtsdiagnosen | 67666-8 | Verdachtsdiagnosen |
| Medikation | 87232-5 | Gaben im Einsatz und Vorbehandlung |
| Hinweise | 48767-8 | Nur wenn kein anderer Abschnitt entsteht: der Hinweis, dass keine Angaben vorliegen. Ohne Einträge |
{:.grid}

Für die Abschnittscodes gilt eine Regel: ein generischer LOINC-Code, wo der Inhalt auch in der Episodenzusammenfassung der Notaufnahme oder im Hospital Discharge Report vorkommt. Ein Code der NEMSIS-Familie in LOINC, wo der Inhalt nur im Rettungsdienst vorkommt. Erstbefund und Abschlussbefund stehen in denselben Abschnitten. Die Kategorie Befundzeitpunkt an der Observation unterscheidet sie. Die Anzeigenamen der Abschnittscodes bleiben englisch, wie bei allen Codes, die zur Infrastruktur des Dokuments gehören. Der Titel des Abschnitts ist deutsch.

Die Notaufnahme verweist auf dieses Dokument, siehe [Präklinische Daten in der Episodenzusammenfassung](emergencydepartment.html#praeklinik-verweis). Der Einsatz und der Aufenthalt in der Notaufnahme verweisen auf dieselbe [Notfallepisode](StructureDefinition-aktin-pr-notfallepisode.html).

Ein [Beispiel zum Storyboard 2](Bundle-aktin-beispiel-prae-storyboard2.html) zeigt das Dokument mit angenommenen Werten, die zugehörige [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.html) die Erfassung, aus der es entstehen soll.

Autor des Dokuments ist die dokumentierende Person oder der [Standort des Rettungsmittels](StructureDefinition-aktin-pr-prae-standort.html). Den Standort bezeichnet die Projekt-ID, ein Pflichtfeld des Protokolls. Eine Organisation des Rettungsdienstes oder ihren Träger nennt der Datensatz nicht.

Ein Punkt ist offen. Ob die Vorbehandlung einen eigenen Abschnitt bekommt, hängt davon ab, was „vorbehandelt mit“ fachlich umfasst.

#### ConceptMaps zur Medikation

Für die Medikation enthält der Leitfaden zwei ConceptMaps. Beide gehen von den Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation aus.

* [Medikamente und Infusionen nach Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.html): 466 Codes nach SNOMED CT. Ziel ist `Medication.code` beziehungsweise `medicationCodeableConcept`.
* [Medikamente und Infusionen nach ATC](ConceptMap-aktin-cm-medikamente-atc.html): dieselben Codes nach der ATC-Klassifikation, mit demselben Ziel. Die Trennung von der ConceptMap Wirkstoff ist nötig, weil die Funktion `translate()` im FML-Skript je ConceptMap ein Ziel liefert.
* [Medikamente und Infusionen nach Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.html): 466 Codes nach SNOMED CT. Ziel ist `dosage.route`.

Da jeder Code der Spezifikation Wirkstoff und Applikationsweg verbindet, ist der Wirkstoff als Ziel weiter gefasst als die Quelle. Die Zuordnungen sind entsprechend gekennzeichnet. Sammelcodes wie „sonstige Analgetika“ sind einer Stoffklasse zugeordnet.

#### Vorschlag: Rückmeldung der Notaufnahme an den Rettungsdienst

Der Leitfaden beschreibt den Weg vom Rettungsdienst in die Notaufnahme. Den umgekehrten Weg beschreibt er bisher nicht. Ohne ihn erfährt das Einsatzteam nicht, ob die Verdachtsdiagnose zutraf. Für die Qualitätssicherung im Rettungsdienst liefert eine solche Rückmeldung die Grundlage, präklinische Verdachtsdiagnosen mit den Diagnosen der Notaufnahme zu vergleichen.

Die niederländische Spezifikation „Acute Zorg“ von Nictiz zeigt, dass diese Rückmeldung schlank bleiben kann. Ihre Transaktion für die Rückmeldung der Notaufnahme an den Rettungsdienst enthält:

1. Angaben zur Person und zum Einsatz, darunter Rettungsmittel und Einsatznummer,
2. die Bestätigung der Arbeitsdiagnose des Rettungsdienstes als Ja oder Nein,
3. die Entlassdiagnosen der Notaufnahme, keine bis mehrere, kodiert nach SNOMED CT, ICD-10 oder einer anderen Klassifikation,
4. Freitext zu medizinischen Hinweisen und zur Zusammenarbeit.

Für diesen Leitfaden bietet sich ein Dokument an, das die Notaufnahme aus Angaben erzeugt, die sie ohnehin führt: die Einsatznummer aus dem Einsatzprotokoll zur Zuordnung, die Diagnosen der Notaufnahme, den Verbleib nach der Notaufnahme und die Bestätigung der Verdachtsdiagnose. Zwei Voraussetzungen sind offen. Erstens braucht die Zuordnung über die Einsatznummer einen Namensraum, den die Spezifikation bisher nicht kennt. Zweitens ist die rechtliche Grundlage für die Weitergabe dieser Angaben an den Rettungsdienst zu klären.

Der Vorschlag liegt der Sektion Notfalldokumentation der DIVI zur Entscheidung vor. Profile gibt es dafür noch nicht.

#### Dank und Vorarbeiten

Till Koch hat in seiner Masterarbeit an der Technischen Hochschule Mittelhessen den Datensatz MIND 7.1 in FHIR-Profile, Terminologien und ConceptMaps überführt und den Stand für jedes der 262 Datenfelder dokumentiert ([Leitfaden](https://till-ko.github.io/de-ems/en/artifacts.html), [Repository](https://github.com/till-ko/de-ems/tree/develop)). Diese Arbeit war für die Planung auf dieser Seite eine wichtige Quelle und Anregung, dafür danken wir ihm. Die Profile dieses Leitfadens entstehen eigenständig auf der Grundlage von ISiK und der bestehenden AKTIN-Profile. Die beiden ConceptMaps zur Medikation gehen auf seine ConceptMap zurück und wurden aufgeteilt, an die Codes der Version 7.1.2 angepasst und geprüft.

#### Offene Punkte

1. **Zielprofile.** Für die Mehrzahl der Elemente ab Priorität 2 sind die Zielprofile neu zu erstellen.
2. **Zusammenführung der Datensätze.** Der Datensatz Notfalldokumentation deckt bisher die Notaufnahme ab. Die Notfalldokumentation 2025 enthält den präklinischen Bereich noch nicht. Die Zusammenführung mit dem präklinischen Datensatz ist für die Fortschreibung zur Notfalldokumentation 2030 vorgesehen. Dieser Leitfaden behandelt beide Bereiche schon jetzt so, als stammten sie aus einem einzigen Datensatz. Bis 2030 sind weitere fachinhaltliche Konsolidierungen geplant.

#### Quellen

* Spezifikation MIND 7.1 und DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026
* Scott PJ, Heitmann KU: Team Competencies and Educational Threshold Concepts for Clinical Information Modelling. In: Decision Support Systems and Education. Stud Health Technol Inform 2018:252-256. [doi:10.3233/978-1-61499-921-8-252](https://doi.org/10.3233/978-1-61499-921-8-252), [Volltext](https://pure.port.ac.uk/ws/portalfiles/portal/11936801/Team_competencies_and_educational_threshold_concepts.pdf)
* [Reng M, Koster J, Schunk D, Fabrizio M, Bonigut M, Dittmar MS, Prückner S, Bax SN, Walcher F, Blaschke S: Einheitliche Präklinische Notfalldokumentation in Deutschland und Herstellung der Interoperabilität zum Datensatz Notaufnahme. DIVI Notfalleinsatzprotokoll und MIND Version 7.0. Notfall + Rettungsmedizin 2026, Open Access unter CC BY 4.0](https://doi.org/10.1007/s10049-026-01792-9)[^r5]
* [Messelken, Schlechtriemen et al.: Der Minimale Notfalldatensatz MIND3. Anästh Intensivmed 2011](https://www.ai-online.info/images/ai-ausgabe/2011/11-2011/supplement-11-2011/2011_11_S738-S743_Supplement%20Nr.%2011%20-%202011%20-%20%20Der%20Minimale%20Notfalldatensatz%20MIND3.pdf)
* [Moecke et al.: DIVI-Notarzteinsatzprotokoll Version 4.2. Notfall + Rettungsmedizin 2004](https://link.springer.com/article/10.1007/s10049-004-0661-y)
* [SQR-BW: Datenerhebung und Dokumentation](https://www.sqrbw.de/datenaustausch/datenerhebung-und-dokumentation)
* [Koch T: DE EMS (R4), Implementation Guide for the DIVI Emergency Medical Service Report](https://till-ko.github.io/de-ems/en/artifacts.html)
* [Nictiz: Acute Zorg, Release 2.5.0-beta.2, Ambulanceoverdracht en Spoedeisendehulpterugkoppeling (ART-DECOR)](https://decor.nictiz.nl/pub/acutezorg/acutezorg-html-20251203T131710/index.html)

[^r5]: Reng und Mitautoren nennen als Zielformat HL7 FHIR Release 5. In Deutschland kommt R5 für diese Zwecke nicht zum Einsatz. Der FHIR-R5-Roundtable des Interop Council, an dem unter anderem mio42, HL7 Deutschland, gematik, die Medizininformatik-Initiative, das RKI und der GKV-Spitzenverband teilnahmen, hielt am 13.10.2023 als Konsens fest, dass niemand eine Migration plant und bis auf Weiteres die Version 4.0.1 gilt. Das Technische Komitee FHIR von HL7 Deutschland empfiehlt entsprechend, R5 zu lesen, aber R4 zu nutzen ([Heckmann, Jahrestagung HL7 Deutschland, 19.10.2023](https://hl7.de/wp-content/uploads/heckmann_r5_migration.pdf)). Inzwischen gilt R6 als Kandidat für spätere Migrationen und für das heutige Vorauslernen, R5 wird übersprungen. ISiK und dieser Leitfaden bauen auf R4 auf, und darauf bezieht sich auch die hier beschriebene Überführung.
