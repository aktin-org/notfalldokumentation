# Zur Entscheidung durch die Sektion: Befunde am Datensatz DIVI-Notfalleinsatzprotokoll / MIND 7.1 und an der Notaufnahme (Transitionsversion)

Stand: 18.12.2026. Grundlage ist die Spezifikation in der Version 7.1.2 (7.1 R2) vom 21.09.2026, wie sie im ART-DECOR-Projekt der präklinischen Notfalldokumentation abgebildet ist.

Diese Sammlung nennt, was bei der Umsetzung des Datensatzes in den FHIR-Leitfaden „AKTIN Notfalldokumentation“ aufgefallen ist. Die fachliche Absicht der Spezifikation steht dabei nicht in Frage. Es geht um Stellen, an denen das Datenmodell, eine Werteliste oder eine Beschreibung diese Absicht nicht eindeutig wiedergibt. Jeder Eintrag nennt den Befund, den heutigen Umgang im Leitfaden und die Frage an die Sektion.

Abschnitt E enthält Einträge zum Datensatz der Notaufnahme, Transaktion Notaufnahmeregister Transitionsversion. Abschnitt F enthält Vorschläge für Erweiterungen, die bei der Auswertung der niederländischen Spezifikation „Acute Zorg“ von Nictiz aufgefallen sind.

Bei zwei Arten von Einträgen ist vorab zu prüfen, ob der Befund aus der Spezifikation stammt oder aus ihrer Übertragung nach ART-DECOR. Sie sind mit „Herkunft prüfen“ gekennzeichnet.

## Übersicht

| Nr | Thema | Im Leitfaden heute | Erbeten |
|---|---|---|---|
| S-01 | Zusammengehörige Mehrfachfelder ohne Gruppe (Medikation, Infusion, Gefäßzugang) | korrigiert: drei Gruppen ergänzt | Übernahme in die Spezifikation |
| S-02 | Freitext „Sonstige …“ ohne Bindung an seinen Code | unverändert | Entscheidung über eine Korrektur |
| S-03 | Rettungsmittel und Funkrufnamen | unverändert | Prüfung des Zusammenhangs |
| S-04 | Glasgow Coma Scale im Abschlussbefund doppelt | korrigiert: „GCS-Summe“ entfällt | Bestätigung |
| S-05 | Abschlussbefund ohne Komponenten der GCS | Komponenten nur im Erstbefund | Entscheidung, ob sie fehlen sollen |
| S-06 | Pupillen doppelt: für beide Augen und je Seite | Feld je Seite führt | Bereinigung der Doppelung |
| S-07 | Werteliste Pupillenweite mischt Weite, Seitenvergleich und Form | auf drei Zielprofile verteilt | Trennung der Wertelisten |
| S-08 | „keine“ als Pupillenweite je Seite | ohne Abbildung | Bedeutung |
| S-09 | „Seitendifferenz“ und „Sonstige“ bei den Pupillen | ohne Abbildung | Bedeutung und Verbleib |
| S-10 | Gegenläufige Codes der Lichtreaktion | in der Transformation berücksichtigt | Angleichung |
| S-11 | Schreibfehler „Koversationsfähig“ | korrigiert | Berichtigung in der Spezifikation |
| S-12 | Werteliste „Ersthelfermaßnahmen“ am Feld Lysetherapie | unverändert | Benennung, Herkunft prüfen |
| S-13 | Gleichnamige Wertelisten mit verschiedenen Codes | Titel mit „(Variante 2)“ | eindeutige Namen |
| S-14 | „vorbestehendes neurologisches Defizit“ unter den akuten Auffälligkeiten | ohne Zielcode | Einordnung |
| S-15 | Sammelcodes der Medikamente | sehr weite Zielcodes | Aufteilung oder Bestätigung |
| S-16 | Bedeutung von „vorbehandelt mit“ | als Vorbehandlung ohne Zeitbezug | Definition |
| S-17 | „Kraft“ im Abschlussbefund mit der Beschreibung der GCS-Motorik | als Kraft gelesen | Klärung der Beschreibung |
| S-18 | Inhalt des Feldes Versichertennummer | nur Nummern in der Form der GKV | Definition |
| S-19 | Einsatznummer und Projekt-ID ohne Namensraum, Standort ohne Namen | ohne Namensraum übernommen | Festlegung |
| S-20 | Dosis und Infusionsmenge als Freitext | Zahl mit Einheit gelesen, sonst „unbekannt“ | Wert und Einheit getrennt |
| S-21 | Kein Zeitpunkt je Medikamentengabe | Einsatzzeitraum | Entscheidung über ein Zeitfeld |
| S-22 | Zeitpunkt von Erst- und Abschlussbefund optional | ersatzweise Zeitpunkt der Dokumentation | Pflicht, sobald ein Messwert vorliegt |
| S-23 | Zielterminologie der Verdachtsdiagnosen | nur Code der Spezifikation | Abstimmung |
| S-24 | Sonderwerte in Zahlen- und Textfeldern | in der Transformation aufgelöst | Richtung für künftige Fassungen |
| S-25 | Verletzungsschwere in den Verdachtsdiagnosen ohne Körperregion im Anzeigenamen | Anzeigename im FHIR-Code-System mit Region, Schweregrad in Condition.severity, Region als Ziel in SNOMED CT unter fachlichem Review | Bestätigung, Region in den Anzeigenamen der Spezifikation |
| S-26 | Notaufnahme: Anforderung und Durchführung bei Diagnostik (NOTD-49) | wie im Datensatz, nur eines von beiden bei einigen Untersuchungen | beides für jede Diagnostik |
| S-27 | Notaufnahme: Abgrenzung Unfallkinetik und Unfallart Traumaregister (NOTD-26) | zwei Elemente mit überschneidenden Werten | zusammenlegen oder schärfen |
| S-28 | Schutzausrüstung beim Unfall | nicht vorhanden | Aufnahme in den Datensatz |
| S-29 | Fußgänger beim Fahrzeug des Verunfallten mit SNOMED CT | ICD-10 V09.3 | Entscheidung über den Code |
| S-30 | Rückmeldung der Notaufnahme an den Rettungsdienst | als Vorschlag beschrieben | Entscheidung über ein Rückmeldedokument |

## A. Struktur des Datenmodells

### S-01 Zusammengehörige Mehrfachfelder ohne Gruppe

**Befund.** Die Spezifikation führt zusammengehörige Angaben als getrennte, mehrfach belegbare Felder: „Medikamente“ (5200) neben „Dosis“ (5202), „Infusionen“ (5201) neben „Infusionsmenge“ (5203), beim Gefäßzugang Art, Ort und Größe. Welche Dosis zu welchem Medikament gehört, ergibt sich allein aus der Reihenfolge der Werte. Fehlt eine Angabe oder wird eine Liste sortiert, ist die Zuordnung nicht mehr herzustellen.

**Im Leitfaden.** Drei wiederholbare Gruppen sind ergänzt: einzelne Medikamentengabe, einzelne Infusionsgabe, einzelner Gefäßzugang. Felder, Nummern, Feldnamen und Wertelisten sind unverändert. Der Leitfaden beschreibt das im Abschnitt „Korrekturen am originalen DIVI/MIND-Datensatz“.

**Frage.** Übernimmt die Sektion die drei Gruppen in die nächste Fassung der Spezifikation?

### S-02 Freitext „Sonstige …“ ohne Bindung an seinen Code

**Befund.** Freitextfelder wie „Sonstige Diagnose“ oder „Sonstige neurologische Auffälligkeiten“ (5102) gehören fachlich zum Code „Sonstige“ in einem anderen, mehrfach belegbaren Feld. Das Modell verbindet beide nicht.

**Im Leitfaden.** Unverändert. Die Transformation erzeugt aus dem Freitext eine eigene Observation.

**Frage.** Soll der Freitext an seinen Code gebunden werden, zum Beispiel über eine Gruppe wie in S-01?

### S-03 Rettungsmittel und Funkrufnamen

**Befund.** Bei den beteiligten Rettungsmitteln und den Funkrufnamen der Fahrzeuge ist nicht geprüft, ob dieselbe Form paralleler Listen vorliegt.

**Frage.** Gehören Rettungsmittel und Funkrufname je Fahrzeug zusammen, und drückt das Modell das aus?

### S-04 Glasgow Coma Scale im Abschlussbefund doppelt

**Befund.** Die Gruppe „Abschlussbefunde bei Transport“ (5206) führt die Summe der Glasgow Coma Scale zweimal: als Pflichtfeld „GCS“ (5208, `GlasgowComaScale2`) und als optionales Feld „GCS-Summe“ (5224, `GCSWert2`). Der MIND kennt nur 5208. Im Erstbefund gibt es kein zweites Feld.

**Im Leitfaden.** 5224 ist aus der Erfassung entfernt und im ART-DECOR-Datensatz als `deprecated` gekennzeichnet. 5208 ist die GCS des Abschlussbefunds.

**Frage.** Bestätigt die Sektion, dass beide Felder dasselbe meinen und 5224 entfallen kann?

### S-05 Abschlussbefund ohne Komponenten der GCS

**Befund.** Der Erstbefund führt Augenöffnen, verbale Reaktion und Motorik je Extremität. Der Abschlussbefund führt nur die Summe.

**Im Leitfaden.** Die Observation des Abschlussbefunds trägt keine Komponenten.

**Frage.** Ist das gewollt, oder sollen die Komponenten auch im Abschlussbefund erfasst werden? Siehe dazu S-17.

### S-06 Pupillen doppelt: für beide Augen und je Seite

**Befund.** Weite und Lichtreaktion stehen im Erstbefund als Angabe für beide Augen (5092, 5093) und je Seite (5107 bis 5110). Im Abschlussbefund gilt dasselbe (5218, 5219 und 5230 bis 5233). Sind beide ausgefüllt, können sie sich widersprechen. Welche Angabe gilt, sagt die Spezifikation nicht.

**Im Leitfaden.** Das Feld je Seite führt. Die Angabe für beide Augen gilt für ein Auge nur, wenn sein Feld je Seite leer ist. Bei einem Widerspruch gibt die Transformation eine Meldung aus.

**Frage.** Soll die Doppelung bereinigt werden, zum Beispiel durch die Felder je Seite allein und eine eigene Angabe zum Seitenvergleich?

## B. Wertelisten und Codes

### S-07 Werteliste Pupillenweite mischt drei Arten von Aussagen

**Befund.** Die Werteliste von 5092 enthält die Weite beider Augen (eng, mittelweit, weit), einen Seitenvergleich (Anisokorie) und die Form (entrundet). Die Werteliste je Seite enthält neben der Weite ebenfalls „entrundet“.

**Im Leitfaden.** „Anisokorie“ wird zu einer Beobachtung der Pupillensymmetrie, „entrundet“ je Seite zu einer Beobachtung der Pupillenform. „entrundet“ ohne Seitenangabe lässt sich keinem Auge zuordnen und wird nicht übernommen. Vorbild sind die Pupillenprofile der Medizininformatik-Initiative.

**Frage.** Sollen Weite, Seitenvergleich und Form künftig eigene Felder mit eigenen Wertelisten sein?

### S-08 „keine“ als Pupillenweite je Seite

**Befund.** Die Werteliste der Pupillenweite je Seite führt den Code `00` „keine“. Als Weite hat der Wert keine erkennbare Bedeutung.

**Im Leitfaden.** Ohne Abbildung. Die Transformation meldet den Wert.

**Frage.** Was bedeutet „keine“ an dieser Stelle? Herkunft prüfen: Die Werteliste der Lichtreaktion je Seite führt denselben Code mit demselben Namen.

### S-09 „Seitendifferenz“ und „Sonstige“ bei den Pupillen

**Befund.** Die Lichtreaktion für beide Augen (5093) führt „Seitendifferenz“ und „Sonstige“, die Pupillenweite für beide Augen (5092) führt „Sonstige“. Die Werte sagen nicht, welches Auge wie reagiert.

**Im Leitfaden.** Ohne Abbildung. Die Transformation meldet die Werte.

**Frage.** Sollen diese Werte bestehen bleiben, wenn die Felder je Seite die Aussage genauer tragen?

### S-10 Gegenläufige Codes der Lichtreaktion

**Befund.** Die beiden Wertelisten der Lichtreaktion nummerieren in entgegengesetzter Richtung.

| Code | Lichtreaktion für beide Augen | Lichtreaktion je Seite |
|---|---|---|
| `00` | beidseits prompt | keine |
| `01` | beidseits träge | träge |
| `02` | beidseits keine | prompt |

**Folge.** Wer die Codes beider Felder gleichsetzt, liest „prompt“ als „keine“ und umgekehrt.

**Im Leitfaden.** Die ConceptMaps und die Transformation berücksichtigen die Richtung.

**Frage.** Sollen die Codes in einer künftigen Fassung angeglichen werden?

### S-11 Schreibfehler „Koversationsfähig“

**Befund.** Die Werteliste „Beste verbale Reaktion“ führt „Koversationsfähig verwirrt“ (03) und „Koversationsfähig orientiert“ (04).

**Im Leitfaden.** Berichtigt zu „Konversationsfähig“. Die Codes sind unverändert.

**Frage.** Berichtigung in der Spezifikation.

### S-12 Werteliste „Ersthelfermaßnahmen“ am Feld Lysetherapie

**Befund.** Es gibt zwei Wertelisten mit dem Namen „Ersthelfermaßnahmen“. Die erste gehört zum Feld Ersthelfermaßnahmen (nicht bekannt, suffizient, insuffizient, keine). Die zweite gehört zum Feld „Lysetherapie“ und enthält Werte zur Lyse: keine Lyse, Lyse vor Kreislaufstillstand, Lyse während Kreislaufstillstand, Lyse nach ROSC, Lysezeitpunkt nicht bekannt.

**Im Leitfaden.** Unverändert. Die zweite Liste trägt im Titel den Zusatz „(Variante 2)“.

**Frage.** Wie heißt die Werteliste der Lysetherapie richtig? Herkunft prüfen.

### S-13 Gleichnamige Wertelisten mit verschiedenen Codes

**Befund.** Vier weitere Wertelisten gibt es unter demselben Namen zweimal, mit verschiedenen Codes.

| Name | Erste Liste | Zweite Liste |
|---|---|---|
| nicht gemessen / nicht messbar | `-1`, `999` | `-1.0`, `99.9` |
| nicht gemessen / nicht beurteilbar | `-1`, `999` | `-1`, `99` |
| nicht dokumentiert / nicht bekannt | `-1`, `99999999` | `-1`, `99999` |
| Akute neurologische Auffälligkeiten (ZNS, PNS) | mit `97` „vorbestehendes neurolog. Defizit“ | mit `96` „gegenüber Erstbefund keine Änderungen“ |

**Folge.** Derselbe Name bezeichnet verschiedene Inhalte. Welcher Sonderwert gilt, hängt vom Feld ab und ist aus dem Namen nicht zu erkennen.

**Im Leitfaden.** Die zweite Liste trägt jeweils den Zusatz „(Variante 2)“ im Titel. Inhalt und Kennungen sind unverändert.

**Frage.** Können die Listen eindeutige Namen erhalten, die den Wertebereich oder den Befundzeitpunkt nennen? Siehe auch S-24.

### S-14 „vorbestehendes neurologisches Defizit“ unter den akuten Auffälligkeiten

**Befund.** Die Werteliste der akuten neurologischen Auffälligkeiten führt den Code `97` „vorbestehendes neurolog. Defizit“. Ein vorbestehendes Defizit ist keine akute Auffälligkeit, und der Code nennt das Defizit nicht.

**Im Leitfaden.** Der Wert wird mit dem Code der Spezifikation übernommen. Einen Zielcode in SNOMED CT gibt es nicht, weil kein Konzept „vorbestehend“ trägt.

**Frage.** Gehört die Angabe in diese Werteliste, oder ist sie eine eigene Angabe zur Vorgeschichte?

### S-15 Sammelcodes der Medikamente

**Befund.** Einige Codes fassen mehrere Wirkstoffe oder Wirkstoffgruppen zusammen: „Methyl-/Prednisolon“, „Sedativa/Antiepileptika“, „Antihypertensiva/Vasodilatantien“.

**Im Leitfaden.** Die ConceptMaps ordnen sie dem nächsthöheren gemeinsamen Begriff zu: ATC `H02AB`, `N` und `C`. `N` und `C` sind die erste Ebene des ATC und sagen wenig über das gegebene Medikament.

**Frage.** Sollen die Sammelcodes aufgeteilt werden, oder ist die Zusammenfassung gewollt?

### S-16 Bedeutung von „vorbehandelt mit“

**Befund.** Die Medikamentencodes mit der Endung `xx` bedeuten „vorbehandelt mit …, sämtliche Applikationsformen“. Offen ist, ob damit die Dauermedikation, eine Behandlung vor dem Eintreffen des Rettungsdienstes oder beides gemeint ist.

**Im Leitfaden.** Die Angabe wird als Vorbehandlung ohne Zeitbezug übernommen und nicht als Gabe im Einsatz.

**Frage.** Was umfasst „vorbehandelt mit“?

### S-25 Verletzungsschwere in den Verdachtsdiagnosen ohne Körperregion im Anzeigenamen

**Befund.** Die Werteliste „Verdachtsdiagnosen“ (5131) enthält 44 Codes von 2001 bis 2914. Sie tragen in elf Vierergruppen dieselben Anzeigenamen „leicht“, „mittel“, „schwer“ und „lebensbedrohlich oder tödlich“. Welche Körperregion eine Gruppe meint, ergibt sich nur aus dem Code. Die Werteliste benennt die Region nicht. Der Vorgängerdatensatz in ART-DECOR führte je Region ein eigenes Datenelement, zum Beispiel „Verletzungsschwere Schädel-Hirn“ (20xx), „Trauma Thorax“ (23xx), „Trauma Abdomen“ (24xx), „Trauma BWS/LWS“ (25xx), „Trauma Becken“ (26xx), „Trauma obere Extremität“ (27xx), „Trauma untere Extremität“ (28xx), „Weichteile“ (290x) und „Trauma Gefäße“ (291x). Beim Zusammenführen in eine Werteliste ist die Region aus den Anzeigenamen verschwunden. Für 21xx und 22xx (Gesicht/Kopf, Hals) ist die Zuordnung im Vorgängerdatensatz nicht eindeutig. Ein Empfänger, der nur Code und Anzeigenamen erhält, kann 2003 und 2303 nicht unterscheiden.

**Nachtrag 18.12.2026.** Im ART-DECOR-Datensatz der Version 7.1.2 steht die Region in der Beschreibung jedes Konzepts, zum Beispiel „Gruppe: SHT“ für 2001 bis 2004. Für 21xx lautet sie „Trauma Gesicht/Kopf/Hals“, für 22xx „Trauma HWS“. Damit ist die Zuordnung für alle elf Gruppen eindeutig. Im Anzeigenamen fehlt sie weiterhin.

**Im Leitfaden.** Die Codes sind unverändert übernommen. Seit dem 18.12.2026 ordnet die ConceptMap der Verdachtsdiagnosen diese 44 Codes nach der Beschreibung im Datensatz einem SNOMED-CT-Konzept für die Region zu, zum Beispiel 127295002 „Traumatic brain injury“ für 20xx. Der Schweregrad ist im Ziel nicht ausgedrückt. Die ConceptMap ist unter fachlichem Review.

**Nachtrag 23.12.2026.** Im FHIR-Code-System nennen die Anzeigenamen der 44 Codes jetzt die Region nach der Überschrift der Spezifikation, zum Beispiel „SHT: leicht“ und „Trauma obere Extremität: mittel“. Den Schweregrad überträgt eine eigene ConceptMap in Condition.severity. Begründung im Leitfaden, Seite Präklinik, Abschnitt „Korrekturen am originalen DIVI/MIND-Datensatz und an seinen Wertelisten“.

**Frage.** Bestätigt die Sektion die Regionen, und übernimmt sie die Region in die Anzeigenamen der nächsten Fassung der Spezifikation?

## C. Beschreibung einzelner Felder

### S-17 „Kraft“ im Abschlussbefund mit der Beschreibung der GCS-Motorik

**Befund.** Die Felder 5226 bis 5229 heißen „Kraft Arm rechts“ und entsprechend (`ExtremitaetenbewegungArmRechts2`). Ihre Beschreibung lautet „GCS-Stadium für Beste motorische Reaktion“. Im Erstbefund sind Kraft (5103 bis 5106) und GCS-Motorik (5098 bis 5101) getrennte Felder.

**Im Leitfaden.** Die Felder werden nach ihrem Namen als Kraft gelesen. Sie haben die Priorität 3 und sind noch nicht umgesetzt.

**Frage.** Welche Bedeutung gilt? Ist die Beschreibung aus dem falschen Feld übernommen? Herkunft prüfen.

### S-18 Inhalt des Feldes Versichertennummer

**Befund.** „Versichertennummer“ (5065) ist eine freie Zeichenkette. Die Spezifikation sagt nicht, welche Nummer gemeint ist: die Krankenversichertennummer der gesetzlichen Krankenversicherung, die Nummer einer privaten Versicherung, einer Berufsgenossenschaft oder eines anderen Kostenträgers.

**Im Leitfaden.** Nur eine Nummer in der Form der GKV (ein Großbuchstabe, neun Ziffern) wird zur Kennung der Person. Für jede andere Nummer gibt die Transformation eine Meldung aus.

**Frage.** Welche Nummern sind zulässig, und woran erkennt ein Empfänger ihre Art?

### S-19 Einsatznummer und Projekt-ID ohne Namensraum, Standort ohne Namen

**Befund.** Einsatznummer (5007) und Projekt-ID (5004) sind nur innerhalb einer Leitstelle beziehungsweise einer vergebenden Stelle eindeutig. Die Spezifikation kennt dafür keinen Namensraum. Der Standort hat keinen Namen.

**Folge.** Die Notaufnahme ordnet das Einsatzprotokoll über die Einsatznummer zu. Ohne Namensraum ist diese Zuordnung über Leitstellen hinweg nicht sicher.

**Im Leitfaden.** Beide Kennungen werden ohne Namensraum übernommen.

**Frage.** Braucht die Spezifikation einen Namensraum je Leitstelle, oder wird er bei der Installation des Systems festgelegt?

### S-20 Dosis und Infusionsmenge als Freitext

**Befund.** Dosis (5202) und Infusionsmenge (5203) sind Freitext. Eine Angabe wie „1.000 ml“ ist mehrdeutig: Der Punkt kann eine Tausendertrennung oder ein Dezimalzeichen sein.

**Im Leitfaden.** Die Transformation liest eine Zahl mit höchstens zwei Nachkommastellen und einer der Einheiten ml, mg, g oder µg. Mehrdeutige und nicht lesbare Angaben bleiben als Text erhalten, die Menge gilt als unbekannt, und die Transformation meldet das.

**Frage.** Können Wert und Einheit künftig getrennte Felder sein?

### S-21 Kein Zeitpunkt je Medikamentengabe

**Befund.** Das Protokoll kennt keinen Zeitpunkt der einzelnen Gabe.

**Im Leitfaden.** Die Gabe trägt den Einsatzzeitraum von der Alarmierung bis zur Patientenübergabe.

**Frage.** Soll ein Zeitpunkt je Gabe vorgesehen werden, mindestens optional?

### S-22 Zeitpunkt von Erst- und Abschlussbefund optional

**Befund.** Die Zeitpunkte des Erstbefunds (5095) und des Abschlussbefunds (5222) sind optional. Messwerte ohne Zeitpunkt sind möglich.

**Im Leitfaden.** Fehlt der Zeitpunkt, gilt der Zeitpunkt der Dokumentation. Er ist nur eine obere Schranke für den Zeitpunkt der Messung.

**Frage.** Kann der Zeitpunkt Pflicht werden, sobald ein Messwert der Gruppe dokumentiert ist?

### S-23 Zielterminologie der Verdachtsdiagnosen

**Befund.** Die Verdachtsdiagnosen (5131) tragen Codes einer eigenen Werteliste der Spezifikation.

**Im Leitfaden.** Die Diagnose trägt nur den Code der Spezifikation. Seit dem 16.12.2026 gibt es den Entwurf einer ConceptMap nach SNOMED CT. Sie ordnet 142 der 146 Codes zu und ist unter fachlichem Review. Die Transformation wendet sie noch nicht an. Eine Zuordnung zu ICD-10-GM gibt es nicht.

**Frage.** Gibt es von der Sektion eine bevorzugte Zielterminologie oder bereits eine Zuordnung?

## D. Methodik

### S-24 Sonderwerte in Zahlen- und Textfeldern

**Befund.** Zahlenfelder und Textfelder tragen neben dem eigentlichen Wert Sonderwerte wie `-1`, `99`, `999` oder `999999` für „nicht gemessen“, „nicht beurteilbar“ oder „nicht bekannt“. Welcher Sonderwert gilt, hängt vom Wertebereich des Feldes ab (siehe S-13). Das Verfahren ist in der Statistik seit Langem üblich. Ein Empfänger muss jeden Wert gegen die Sonderwerte des Feldes prüfen, bevor er ihn als Messwert liest.

**Im Leitfaden.** Die Erfassung nimmt die Sonderwerte unverändert an, damit bestehende Systeme ohne Umbau liefern können. Die Transformation löst sie auf: Aus „nicht gemessen“ wird eine Beobachtung ohne Wert mit der Angabe, warum der Wert fehlt.

**Frage.** Ist es Ziel der Sektion, den fehlenden Wert in einer künftigen Fassung als eigene Angabe neben dem Messwert zu führen?

## E. Notaufnahme (Transitionsversion)

Diese Einträge betreffen den Datensatz der Notaufnahme, Transaktion Notaufnahmeregister Transitionsversion. Sie stammen aus Issues im Jira von HL7 Deutschland.

### S-26 Anforderung und Durchführung bei Diagnostik

**Befund.** Für einige Untersuchungen führt der Datensatz nur die Anforderung (BGA, EKG, Mikrobiologie, Sonographie), für andere nur die Durchführung (CT, Röntgen von Becken und Wirbelsäule, MRT). Nur das Röntgen des Thorax hat beides. Eine Rückmeldung zur Transitionsversion vom 06.02.2026 wünscht beides für jede Diagnostik (NOTD-49).

**Im Leitfaden.** Abgebildet ist, was der Datensatz enthält: die Anforderung als ServiceRequest, die Durchführung als Procedure.

**Frage.** Soll der Datensatz für jede Diagnostik Anforderung und Durchführung führen? In FHIR wäre das eine ServiceRequest und eine Procedure, die über `basedOn` auf die Anforderung verweist.

### S-27 Abgrenzung von Unfallkinetik und Unfallart Traumaregister

**Befund.** Unfallkinetik (20280) und Unfallart Traumaregister (21748) beschreiben beide den Mechanismus der Verletzung. Ihre Wertelisten überschneiden sich: Sturzhöhe unter und über 3 Metern und Sturz auf gleicher Ebene kommen in beiden vor. Die Unfallart Traumaregister nutzt überwiegend ICD-10-Codes für äußere Ursachen, die Unfallkinetik eine eigene Zusammenstellung (NOTD-26). Nach der Beschreibung des Elements ist die Überschneidung gewollt: Die Unfallart Traumaregister entsteht entweder durch automatische Zuordnung aus Unfallkinetik und Fahrzeug des Verunfallten, oder sie wird allein dokumentiert. Eine Zuordnungsvorschrift für den ersten Weg gibt es im Datensatz nicht.

**Im Leitfaden.** Beide Elemente sind eigene Observations. Für die Unfallart Traumaregister ist LOINC 11373-8 „Injury cause“ vorgeschlagen. Derselbe Code würde inhaltlich auch zur Unfallkinetik passen, dann ließen sich die beiden Observations aber nicht mehr am Code unterscheiden.

**Vorschlag für die Zuordnungsvorschrift.** Die Regeln gelten in dieser Reihenfolge, die erste zutreffende entscheidet.

1. **Fußgänger.** Fahrzeug „kein Fahrzeug – als Fußgänger angefahren“ (ICD-10 V09.3) ergibt „Verkehr – Fußgänger angefahren“ (V09), unabhängig von der Unfallkinetik.
2. **Straßenfahrzeug.** Ist ein Straßenfahrzeug dokumentiert, entscheidet das Fahrzeug, unabhängig von der Unfallkinetik:

| Fahrzeug des Verunfallten | Unfallart Traumaregister |
|---|---|
| PKW (71783008) | Verkehr – PKW-Insasse (V49) |
| LKW (12247004) | Verkehr – LKW-Insasse (V69) |
| Bus (22674006) | Verkehr – Bus-Insasse (V79) |
| Motorrad (90748009) | Verkehr – Motorradfahrer/-sozius (297186008) |
| Fahrrad (31493009) | Verkehr – Fahrrad (V19) |
| unterstütztes Fahrrad (705415002) | Verkehr – unterstütztes Fahrrad (1395876000) |
| E-Scooter (465073007) | Verkehr – E-Scooter (1264045009) |
| Traktor, Straßenbahn, Zug, Flugzeug, Schiff, Andere | Verkehr – Sonstiger Verkehrsunfall (V99) |

3. **Kein Fahrzeug dokumentiert.** Dann entscheidet die Unfallkinetik:

| Unfallkinetik | Unfallart Traumaregister |
|---|---|
| Sturz mit Fallhöhe < 3 m (LA28131-3) | Sturz – Fallhöhe < 3 m (LA28131-3) |
| Sturz mit Fallhöhe >= 3 m (LA28130-5) | Sturz – Fallhöhe >= 3 m (LA28130-5) |
| Ebenerdiger Sturz (33036003) | Sturz – ebenerdiger Sturz (33036003) |
| Schuss (269796009) | Sonstige – Schussverletzung (X93) |
| Stich (274923000) | Sonstige – Stichverletzung (X99) |
| Schlag (219236005) | Sonstige – Schlagverletzung (Y00) |
| Explosion (39826003), Verpuffung (33980000) | Sonstige – Explosion/Verpuffung (X96) |
| Verschüttung (242023009), Lawine (242559006) | Sonstige – Verschüttung (W20) |
| Fahrzeug gegen (fest)stehendes Objekt (429061003), Fahrzeug gegen sich bewegendes Objekt (242984003) | Verkehr – Sonstiger Verkehrsunfall (V99) |
| Andere | Sonstige – andere Unfallarten (X59.9) |

4. **Keine der beiden Angaben.** Keine Unfallart Traumaregister ableiten.

**Annahmen in diesem Vorschlag.** Erstens geht das Fahrzeug der Unfallkinetik vor. Ein Sturz vom Fahrrad wird damit „Verkehr – Fahrrad“, nicht „Sturz“. Das folgt der Gliederung des TraumaRegisters, in der die Verkehrsbeteiligung an erster Stelle steht, ist aber nicht belegt. Zweitens werden Traktor, Straßenbahn, Zug, Flugzeug und Schiff als sonstiger Verkehrsunfall gezählt.

**Nebenbefund.** Die ICD-10-Codes X93, X96, X99 und Y00 bedeuten „Assault by …“, also Gewalteinwirkung durch Dritte. Die Unfallart Traumaregister nutzt sie für den Mechanismus allein. Ein Schuss bei einem Jagdunfall trägt damit einen Code für einen Angriff. Das widerspricht der Unfallursache „Unfall“ im selben Dokument.

**Frage.** Soll es bei den zwei Wegen bleiben? Wenn ja: Bestätigt die Sektion die vorgeschlagene Zuordnungsvorschrift, insbesondere den Vorrang des Fahrzeugs vor der Unfallkinetik? Wenn nein: Welches der Elemente entfällt?

## F. Erweiterungen nach dem Vorbild anderer Spezifikationen

Diese Einträge stammen aus der Auswertung der Spezifikation „Acute Zorg“ von Nictiz, Release 2.5.0-beta.2, mit der Übergabe vom Rettungsdienst an die Notaufnahme und der Rückmeldung in umgekehrter Richtung. Die Codes stehen gesammelt in `TERMINOLOGY_MARKETPLACE.md`.

### S-28 Schutzausrüstung beim Unfall

**Befund.** Weder das DIVI-Notfalleinsatzprotokoll noch der Datensatz der Notaufnahme erfassen, ob bei einem Unfall Schutzausrüstung getragen oder genutzt wurde. Die niederländische Übergabe führt dafür eine Werteliste mit Helm (285695004), Sicherheitsgurt (60054005), Airbag (102384007) und Kindersitz (464916003), alle aus der internationalen Ausgabe von SNOMED CT.

**Im Leitfaden.** Nicht vorhanden.

**Frage.** Soll der Datensatz die Schutzausrüstung aufnehmen, präklinisch, in der Notaufnahme oder in beiden?

### S-29 Fußgänger beim Fahrzeug des Verunfallten

**Befund.** Die Werteliste „Fahrzeug des Verunfallten“ der Notaufnahme führt den Wert „kein Fahrzeug – als Fußgänger angefahren“ mit dem ICD-10-Code V09.3, die übrigen Werte überwiegend mit SNOMED CT. Die niederländische Übergabe kodiert den Fußgänger mit 257518000 „Pedestrian“ aus der internationalen Ausgabe von SNOMED CT. Die vorgeschlagene Zuordnungsvorschrift in S-27 beginnt mit diesem Wert.

**Im Leitfaden.** ICD-10 V09.3, unverändert.

**Frage.** Soll der Wert künftig mit 257518000 kodiert werden? Für die CDA-Implementierung bräuchte das eine neue Version der Werteliste in ART-DECOR, das CDA-Template bindet die bisherige Version statisch.

### S-30 Rückmeldung der Notaufnahme an den Rettungsdienst

**Befund.** Der Leitfaden beschreibt den Weg vom Rettungsdienst in die Notaufnahme. Einen Rückweg gibt es nicht. Das Einsatzteam erfährt nicht, ob die Verdachtsdiagnose zutraf. Die niederländische Spezifikation hat dafür eine eigene, schlanke Transaktion: Angaben zum Einsatz, Bestätigung der Arbeitsdiagnose als Ja oder Nein, Entlassdiagnosen der Notaufnahme und Freitext.

**Im Leitfaden.** Als Vorschlag auf der Seite zur präklinischen Notfalldokumentation beschrieben, ohne Profile.

**Fragen.**

1. Soll es ein Rückmeldedokument der Notaufnahme an den Rettungsdienst geben?
2. Welche Angaben gehören hinein: nur die Bestätigung der Verdachtsdiagnose, auch die Diagnosen der Notaufnahme, auch der Verbleib nach der Notaufnahme?
3. Auf welcher rechtlichen Grundlage darf die Notaufnahme diese Angaben an den Rettungsdienst geben, und wer klärt das?
