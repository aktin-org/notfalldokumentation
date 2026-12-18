# Desiderata

Fragen an die Sektion zum Datensatz DIVI-Notfalleinsatzprotokoll / MIND 7.1 stehen gesammelt in `TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md`, Fragen an das TC Terminologien von HL7 Deutschland in `TO_DECIDE_HL7_TC_TERMINOLOGIEN.md`. Kandidaten für Codes sammelt `TERMINOLOGY_MARKETPLACE.md`.

Diese Datei sammelt Grundsatzfragen des Leitfadens „AKTIN Notfalldokumentation“, die eine abschließende Entscheidung brauchen. Jeder Eintrag nennt den Befund, die Analyse, die Optionen und eine vorläufige Empfehlung. Entschieden wird später. Bis dahin gilt der Stand, der unter „Vorläufig“ steht.

Stand: 15.12.2026. Grundlage der Analysen sind die Pakete `de.gematik.isik` 6.0.0, `de.basisprofil.r4` 1.6.0 und `de.medizininformatikinitiative.kerndatensatz.base` 2026.0.0 sowie der Datensatz MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2).

| Nr | Gegenstand | Stand |
|---|---|---|
| D-01 | Ableitung der Profile von ISiK: Preis und Alternativen | entschieden am 14.12.2026, Folgefragen offen |
| D-02 | Abschlussbefund im Datensatz 7.1: zwei Felder für die GCS, fehlende Untergruppe | entschieden am 15.12.2026, Hinweise für die Sektion offen |
| D-03 | Pupillenbefunde: drei Modelle, die nicht zusammenpassen | entschieden am 15.12.2026 (Übernahme von der MII), Festlegungen der Transformation zu bestätigen |
| D-04 | Offene Festlegungen aus der Arbeit an den FML-Modulen | teilweise entschieden |
| D-05 | Versionierung von Terminologien | offen, Befund zu den eigenen Terminologien ergänzt am 16.12.2026 |
| D-06 | Namensräume für Einsatznummer und Projekt-ID | offen |
| D-07 | Bekannte Fehler im QA-Bericht, die bewusst stehen bleiben | entschieden, Fehler bleiben bewusst stehen |
| D-08 | Versichertennummer (5065): Inhalt des Feldes klären | offen |
| D-09 | linkId im Questionnaire: OID oder Feldname der Spezifikation | entschieden am 15.12.2026 |
| D-10 | Ungleiche Schwere der Profile zwischen Präklinik, Notaufnahme und Intensivstation | Richtung festgelegt am 15.12.2026, Umsetzung später |

## D-01 Ableitung der Profile von ISiK: Preis und Alternativen

### Befund

Seit der Version 2.0.0 leiten die Profile von ISiK ab, wo ISiK ein passendes Profil bereitstellt. Der Gewinn: Eine Instanz nach dem AKTIN-Profil ist zugleich eine gültige ISiK-Instanz. Der Preis sind Ausnahmen und Sonderregeln, und ihre Zahl wächst mit jedem Bereich, den der Leitfaden abdeckt.

| Bereich | Vorgabe des Elternprofils | Folge im Leitfaden |
|---|---|---|
| Prozeduren (CT, Röntgen, Isolation) | `performed[x]` mit 1..1 | Bei „nein“ und „unbekannt“ gibt es keinen Zeitpunkt. Das Element trägt dann nur die Extension data-absent-reason. Zwei Invarianten (aktin-proc-1, aktin-proc-2) sichern das ab, eine dritte regelt den Grund der Isolation. |
| Anforderungen (ServiceRequest) | kein passendes ISiK-Profil | eigene Profile. „Nein“ wird hier aus dem Fehlen der Ressource geschlossen, bei den Prozeduren ausdrücklich übermittelt. Zwei Regeln für dieselbe Art von Frage. |
| Glasgow Coma Scale | `value[x]` mit 1..1 | Die Sonderwerte „nicht untersucht“ und „nicht beurteilbar“ des Notfalleinsatzprotokolls sind nicht abbildbar. Eine Observation ohne Wert und mit `dataAbsentReason` ist nicht valide. |
| Vitalparameter | `effective[x]` mit 1..1, LOINC als Pflichtcode | Der Zeitpunkt ist im Protokoll optional, die Transformation braucht eine Ersatzregel. SNOMED CT ist die Referenzterminologie des Leitfadens, steht hier aber an zweiter Stelle. |
| Körperkerntemperatur | zwei LOINC-Codes als Pflicht | Konstante im FML-Modul, ohne fachlichen Gewinn für die Notfalldokumentation |
| Medikation | `version` am ATC-Coding mit 1..1 | Die ConceptMap braucht `targetVersion`, die Laufzeitumgebung muss sie in das Coding übertragen. |
| Patient | ISiKPatient passt nicht zum Notfalleinsatzprotokoll | schon entschieden: eigenes Profil |
| Pupillen | kein ISiK-Profil, aber Profile der MII im ISiK-Paket | eigene Profile nach dem Vorbild der MII, siehe D-03 |
| Build | Das ISiK-Paket der Registry kommt ohne Snapshots an. | eigener Build mit zusätzlichem Werkzeug, kein Build auf build.fhir.org |

### Analyse

**Erstens stammen die härtesten Vorgaben nicht aus ISiK.** Die Elternkette zeigt, wo jede Pflicht entsteht.

| Vorgabe | entsteht in | gilt auch für die MII |
|---|---|---|
| GCS: `value[x]` 1..1 | `ScoreDE_GCS`, Deutsche Basisprofile | ja, soweit die MII von den Basisprofilen ableitet |
| ATC: `version` 1..1 | `CodingATC`, Deutsche Basisprofile | ja, soweit `CodingATC` verwendet wird. Das Modul Medikation der MII lag für diese Analyse nicht vor. |
| Vitalparameter: `effective[x]` 1..1 | `VitalSignDE`, Deutsche Basisprofile, in Anlehnung an das Vital-Signs-Profil von FHIR | ja |
| Prozedur: `performed[x]` 1..1 | `ISiKProzedur` | ja, `MII_PR_Prozedur_Procedure` verlangt dasselbe |

Ein Wechsel von ISiK zur MII löst damit keinen der vier Fälle. Die Frage lautet nicht „ISiK oder MII“, sondern „ableiten oder nicht ableiten“.

**Zweitens sind nicht alle Vorgaben gleich zu bewerten.** Die Version am ATC-Coding ist sachlich begründet: Der ATC-Index erscheint jährlich, ein Code ohne Version ist nicht eindeutig. Diese Vorgabe würde ein eigenes Profil vernünftigerweise beibehalten. Die Pflicht zum Wert bei der GCS und zum Zeitpunkt bei der Prozedur dagegen schließt Aussagen aus, die der Datensatz ausdrücklich vorsieht.

**Drittens ist der Nutzen der Ableitung je Szenario verschieden.** In der Notaufnahme arbeiten Krankenhausinformationssysteme, die ISiK umsetzen. Dort spart die Ableitung Arbeit. In der Präklinik dokumentieren Systeme des Rettungsdienstes, die ISiK nicht umsetzen. Empfänger ist zwar das Krankenhaus, aber die Sonderwerte des Protokolls gehören zum Inhalt und lassen sich nicht wegdefinieren.

**Viertens hat jede Ausnahme Folgekosten an drei Stellen:** im Profil (Invariante oder Extension), im FML-Modul (Sonderregel) und in der Erklärung für die Hersteller. Die Prozeduren zeigen das: eine Tabelle, zwei Invarianten und ein Beispiel für einen Sachverhalt, der in einem eigenen Profil eine optionale Angabe wäre.

### Optionen

| Option | Inhalt | Gewinn | Preis |
|---|---|---|---|
| A | Ableitung wie heute, Ausnahmen je Fall | „zugleich gültige ISiK-Instanz“ bleibt für alle abgeleiteten Profile wahr | Die Zahl der Sonderregeln wächst weiter. Die GCS mit Sonderwert bleibt nicht abbildbar. |
| B | ISiK als Vorlage: eigenes Profil auf dem FHIR-Basistyp, das die ISiK-Festlegungen übernimmt und nur die hinderliche Vorgabe lockert | keine Klimmzüge, jede Aussage des Datensatzes ist abbildbar | Die Zusage der ISiK-Konformität entfällt für diese Profile. Änderungen an ISiK müssen von Hand nachgezogen werden. |
| C | Ableitung von den Profilen der MII | für die Pupillen fachlich näher, siehe D-03 | löst die vier Fälle oben nicht |
| D | Kriterium statt Grundsatz: Ableitung nur, wo sie nichts kostet | hält den Nutzen dort, wo er entsteht | zwei Arten von Profilen im Leitfaden, die Regel muss erklärt werden |

### Neubewertung mit `compliesWithProfile`

Zwei Vorgaben von Kai Heitmann ändern die Abwägung. Erstens: Umgehungen sind nicht gewollt, auch wenn ein Profil dann nicht mehr konform zu den Deutschen Basisprofilen ist. Die Abweichung muss begründet sein. Zweitens: Die Begründungen sollen in die kommenden Kernprofile einfließen, die die Basisprofile perspektivisch ablösen.

**Was `compliesWithProfile` leistet.** Die Extension `structuredefinition-compliesWithProfile` sagt aus: Jede Instanz, die nach dem Profil mit der Extension gültig ist, ist auch nach dem genannten Profil gültig. Das Profil muss dazu nicht ableiten. Die Extension hat den Status „draft“. Ob der IG Publisher die Behauptung prüft, ist nicht untersucht.

**Was sie nicht leistet.** Die Behauptung gilt nur für ein Profil, das mindestens so streng ist wie das genannte. Für ein gelockertes Profil wäre sie falsch: Eine GCS ohne Wert ist nach dem eigenen Profil gültig und nach ISiKGCS nicht. Genau die Fälle, die Schwierigkeiten machen, lassen sich mit der Extension nicht als konform ausweisen.

**Wo sie trotzdem trägt.**

- Ein Profil, das nicht ableitet und nichts lockert, kann seine Verträglichkeit damit maschinenlesbar erklären. Das wäre der Weg für eine Architektur ganz ohne Ableitung.
- Ein strengeres Profil für ein Szenario kann auf das Vorbild verweisen, wenn das gemeinsame Profil gelockert ist.
- Für die Kernprofile ist die Liste der Profile ohne diese Erklärung die Liste der begründeten Abweichungen.

### Entscheidung vom 14.12.2026

| Nr | Frage | Entscheidung |
|---|---|---|
| E-1 | Grundsatz | Eigen, wo es klemmt. Abgeleitet bleibt, was ohne Abweichung passt. Wo eine Vorgabe eine Aussage des Datensatzes ausschließt, entsteht ein eigenes Profil auf dem FHIR-Basistyp mit Begründung und ohne `compliesWithProfile`. |
| E-2 | Glasgow Coma Scale | Ein eigenes Profil für beide Szenarien nach dem Vorbild von ISiKGCS. `value[x]` 0..1, ohne Wert ist `dataAbsentReason` Pflicht. |
| E-3 | Vitalparameter ohne Zeitpunkt | Ersatzregel: Fehlt der Zeitpunkt des Befunds, gilt der Zeitpunkt der Dokumentation. Die Ersatzregel steht im Profil und im Leitfaden bei den technischen Details. |
| E-4 | Prozeduren der Notaufnahme | Eigene Profile nach dem Vorbild von ISiKProzedur. `performed[x]` 0..1 und nur bei `completed` Pflicht. Die Extension am leeren Element und die Invariante aktin-proc-2 entfallen. |

Umgesetzt am selben Tag in den Profilen, den Beispielen und auf der Seite „Profile / Beispiele“. Die Vitalparameter, die Medikationsgabe und die übrigen abgeleiteten Profile bleiben abgeleitet. Die Version am ATC-Coding bleibt Pflicht, sie ist sachlich begründet.

### Nachtrag vom 15.12.2026: Medikationsgabe der Präklinik

Derselbe Grundsatz gilt jetzt für `aktin-pr-prae-medikationsgabe`. Das Profil leitete von ISiKMedikationsVerabreichung ab. Dessen Typprofil für die Dosis (MedicationQuantityDoseForm) verlangt Wert, System und Code. Die Dosis mit data-absent-reason (D-04.6) erfüllt das nicht: Der Validator meldete je Fall drei Fehler an `dosage.dose` und zwei Folgefehler in Composition und Bundle. Ein abgeleitetes Profil kann ein Typprofil nicht lockern.

Das Profil ist deshalb eigenständig, nach dem Vorbild von ISiKMedikationsVerabreichung: Slices für ATC, SNOMED CT und den Applikationsweg wie im Vorbild, mit den Typprofilen von ISiK, aber `dosage.dose` als einfache Menge. Eine Gabe mit lesbarer Menge erfüllt weiterhin das Vorbild. Das Profil der Notaufnahme bleibt abgeleitet.

### Folgefragen

- ATC-Version: entschieden am 14.12.2026 für das Kommentierungsverfahren, siehe D-05.
- Soll ein Profil, das nicht ableitet und nichts lockert, `compliesWithProfile` tragen? Heute gibt es kein solches Profil. Vor dem ersten Einsatz ist zu prüfen, ob der IG Publisher die Behauptung prüft.
- Die Begründungen der Abweichungen als Eingabe an die Deutschen Basisprofile und die Kernprofile: Wer bringt sie ein, und in welcher Form?
- Körperkerntemperatur: Das abgeleitete Profil verlangt zwei LOINC-Codes. Das ist keine Umgehung, aber eine Vorgabe ohne Nutzen für die Notfalldokumentation.
- Die geplanten Prozeduren der Präklinik (Priorität 2 und 3) folgen derselben Regel wie E-4.

## D-02 Abschlussbefund im Datensatz 7.1: zwei Felder für die GCS, fehlende Untergruppe

### Befund

Die Gruppe „Abschlussbefunde bei Transport“ (5206) hat 34 Datenelemente. Zwei davon tragen die Glasgow Coma Scale.

| Nr | Name | Kardinalität | Definition im Datensatz |
|---|---|---|---|
| 5208 | GCS (`GlasgowComaScale2`) | 1..1 | „Glasgow Coma Scale. Bei Seitendifferenz bessere Seite. Wertebereich: 3 bis 15“, dazu die Sonderwerte `-1` und `99` |
| 5224 | GCS-Summe (`GCSWert2`) | 0..1 | „Abschließende Werte: GCS-Summe“ |

Aus der Struktur ist nicht zu erkennen, worin sich beide unterscheiden. Nach Auskunft von Kai Heitmann ist 5208 eine GCS-Summe und 5224 die GCS im Abschlussbefund. Diese Unterscheidung steht nur im Beschreibungstext.

### Analyse

18 Datenelemente des Datensatzes beginnen ihre Definition mit „Abschließende Werte:“. Sie stehen zusammen mit anderen Elementen in einer flachen Liste. Die Zugehörigkeit zum abschließenden neurologischen Befund ist damit eine Eigenschaft des Textes und nicht des Modells. Ein Modell mit einer eigenen Untergruppe hätte die Frage nach dem Unterschied von 5208 und 5224 nicht aufkommen lassen.

Auffällig ist die Lage der Nummern: 5207 bis 5222 wiederholen die Felder des Erstbefunds, ab 5223 folgen die Felder mit dem Zusatz „Abschließende Werte“. Das spricht dafür, dass hier zwei Quellen aneinandergefügt wurden, ohne die Überschneidung aufzulösen. Das ist eine Vermutung und mit der Sektion zu klären.

Der Befund gehört in dieselbe Reihe wie die Korrektur der parallelen Mehrfachfelder: Die fachliche Absicht ist vorhanden, das Modell drückt sie nicht aus.

### Optionen

- **A:** Untergruppe „Abschließender neurologischer Befund“ im ART-DECOR-Datensatz für die Elemente mit „Abschließende Werte“, wie bei den Gruppen für Medikamentengabe, Infusionsgabe und Gefäßzugang. Questionnaire, logisches Modell und Lesesicht ziehen nach.
- **B:** Klärung mit der Sektion, ob 5208 und 5224 dasselbe meinen. Wenn ja, entfällt eines der beiden.
- **C:** Der Datensatz bleibt, der Leitfaden beschreibt den Unterschied im Text.

### Entscheidung (Kai, 15.12.2026): keine Untergruppe, „GCS-Summe“ entfällt

Die zunächst gewählte Option A (Untergruppe für die Elemente mit „Abschließende Werte“) ist am selben Tag verworfen. Gebaut war davon nichts.

**Warum die Untergruppe falsch wäre.** Die Analyse oben hat den Zusatz „Abschließende Werte:“ als fachliche Klammer gelesen. Das war ein Irrtum. Der Vergleich mit der Gruppe „Erste Messwerte und Befunde“ (5074) zeigt denselben Aufbau:

| Gruppe | Felder für beide Sichten oder MIND (DM, M) | Felder nur des DIVI-Protokolls (D) |
|---|---|---|
| Erste Messwerte und Befunde (5074) | 5075 bis 5094 | 5095 bis 5115, Beschreibung beginnt mit „Erste Werte:“ |
| Abschlussbefunde bei Transport (5206) | 5207 bis 5221 | 5222 bis 5240, Beschreibung beginnt mit „Abschließende Werte:“ |

Der Zusatz kennzeichnet die Herkunft eines Feldes, keine fachliche Einheit. Die Felder beider Teile ergänzen einander: systolischer und diastolischer Blutdruck (5210, 5234), Sauerstoffsättigung und Angabe zur Raumluft (5214, 5235), Übergabeort und sonstiger Übergabeort (5221, 5237). Eine Untergruppe hätte diese Paare getrennt und die Herkunft zur Struktur gemacht. Die Gruppe heißt bereits „Abschlussbefunde bei Transport“.

**Was doppelt ist.** Nur die Glasgow Coma Scale: 5208 „GCS“ (DM, 1..1, Wertebereich 3 bis 15) und 5224 „GCS-Summe“ (D, 0..1). Im Erstbefund gibt es kein entsprechendes zweites Feld. Der MIND kennt für den Abschlussbefund nur 5208, zwei Werte führt allein das DIVI-Protokoll (Hinweis von Kai, gedeckt durch die Zugehörigkeit DM gegen D). Die Pupillenfelder (5218, 5219 gegen 5230 bis 5233) überschneiden sich, sind aber nicht gleich: einmal beide Augen, einmal je Seite. Das ist D-03.

**Entscheidung.**

- Die Liste bleibt flach.
- 5224 „GCS-Summe“ entfällt aus der Transaktion „Erfassung Notfalleinsatzprotokoll“ und damit aus Questionnaire, logischem Modell und Lesesicht. Im ART-DECOR-Datensatz bleibt das Element sichtbar, mit dem Status `deprecated` und ohne die Eigenschaft `clinical`. Die Transaktion umfasst 261 der 262 Datenelemente.
- 5208 ist die GCS des Abschlussbefunds.
- Der Leitfaden nennt den Fall im Abschnitt „Korrekturen am originalen DIVI/MIND-Datensatz“.

Umgesetzt am 15.12.2026. Die Priorität 1 hat damit 66 Elemente. Seit dem 16.12.2026 sind es 67: Die Bewusstseinslage im Abschlussbefund (5207) ist auf Entscheidung von Kai in die Priorität 1 gerückt, die Transformation setzte sie bereits um.

**Offen, als Hinweis an die Sektion.**

- Die Felder 5226 bis 5229 heißen „Kraft Arm rechts“ und so weiter (`ExtremitaetenbewegungArmRechts2`), ihre Beschreibung lautet aber „GCS-Stadium für Beste motorische Reaktion“. Im Erstbefund sind das zwei getrennte Feldgruppen: `GCSMotorisch…1` (5098 bis 5101) und `Extremitaetenbewegung…1` (5103 bis 5106). Vermutlich ist die Beschreibung im Abschlussbefund aus dem falschen Feld übernommen.
- Dem Abschlussbefund fehlen die Komponenten der GCS, die der Erstbefund kennt (Augenöffnen, verbale Reaktion, Motorik). Die Transformation erzeugt die Komponenten deshalb nur im Erstbefund. Als Motorik gilt die beste der vier Angaben je Extremität.
- Ein System, das bisher nur `GCSWert2` gefüllt hat, muss den Wert in `GlasgowComaScale2` liefern. Das Feld ist ohnehin Pflicht.

## D-03 Pupillenbefunde: drei Modelle, die nicht zusammenpassen

### Befund

Für die Pupillen gibt es drei Modelle. Jedes ist für sich schlüssig, sie lassen sich aber nicht ohne Verlust ineinander überführen.

| | AKTIN Notaufnahme | Notfalleinsatzprotokoll 7.1 | MII, Modul Intensivmedizin (im ISiK-Paket) |
|---|---|---|---|
| Weite | je Auge eine Observation, `bodySite` rechts oder links, Wert eng, mittel, weit | zweimal: eine Angabe für beide Augen (5092: beidseits eng, mittelweit, weit, Anisokorie, entrundet) und je Seite (5107, 5108) | je Auge, Wert als Code (eng, mittel, weit) oder in Millimetern |
| Lichtreaktion | je Auge, Wert prompt, träge, keine | zweimal: für beide Augen (5093: beidseits prompt, träge, keine, Seitendifferenz) und je Seite (5109, 5110) | je Auge, Wert mit LOINC-Antwortcodes |
| Seitenvergleich | nicht vorgesehen | als Wert in der Angabe für beide Augen (Anisokorie, Seitendifferenz) | eigene Observation „Pupillensymmetrie“ für beide Augen: gleich oder Anisokorie |
| Form | nicht vorgesehen | als Wert der Weite (entrundet) | eigene Werteliste: rund, entrundet |
| Codes | seit dem 15.12.2026 wie bei der MII: „weit“ als 188557000 (zuvor 37125009), Lichtreaktion in LOINC | eigene Wertelisten | SNOMED CT, „weit“ als 188557000, Lichtreaktion in LOINC |

### Analyse

**Das Problem liegt in der Angabe für beide Augen.** Die Werteliste von 5092 mischt drei Arten von Aussagen: die Weite beider Augen (eng, mittelweit, weit), einen Vergleich der Augen (Anisokorie) und die Form (entrundet). Die Profile der Notaufnahme kennen nur die erste Art und nur je Auge. „Beidseits eng“ lässt sich in zwei Observations zerlegen. „Anisokorie“ ist keine Eigenschaft eines Auges und hat in den Profilen keinen Platz. „Entrundet“ beschreibt die Form und nicht die Weite, dazu fehlt die Seite. Für die Lichtreaktion gilt dasselbe mit „Seitendifferenz“.

**Dazu kommt die Doppelung im Datensatz.** Das Protokoll führt die Pupillen in der Angabe für beide Augen und je Seite. Sind beide ausgefüllt, entstehen aus einem Befund bis zu vier Observations zur Weite, und sie können sich widersprechen. Welche Angabe gilt, sagt der Datensatz nicht.

**Die MII hat die fehlenden Bausteine.** Das Profil „Pupillensymmetrie“ trägt genau die Aussage „Anisokorie“. Die Werteliste zur Form trägt „entrundet“. Beide liegen im ISiK-Paket 6.0.0 vor. Die Profile der Notaufnahme sind dem Modell der MII nachgebildet, aber nicht davon abgeleitet, und weichen in zwei Punkten ab: im Code für „weit“ und in der Terminologie der Lichtreaktion.

Die Pupillen sind damit ein weiterer Fall für D-01, mit umgekehrtem Vorzeichen: Hier fehlt eine Ableitung, die fachlich tragen würde.

### Optionen

- **A:** Zwei neue Profile nach dem Vorbild der MII: Pupillensymmetrie (beide Augen) und Pupillenform (je Auge). „Anisokorie“ und „Seitendifferenz“ gehen in die Symmetrie, „entrundet“ in die Form. Die Profile für Weite und Lichtreaktion bleiben.
- **B:** Die vier Pupillenprofile leiten von den Profilen der MII ab. Das verlangt den Wechsel des Codes für „weit“ und der Terminologie der Lichtreaktion und ändert die Profile der Notaufnahme.
- **C:** Die Angaben für beide Augen (5092, 5093) werden nicht transformiert, es gelten nur die Felder je Seite. Anisokorie und Seitendifferenz ergeben sich dann aus dem Vergleich der beiden Observations.
- **D:** Wie C, aber die Doppelung wird im Datensatz bereinigt.

### Teilentscheidung (Kai, 15.12.2026): „weit“ als 188557000

Die Pupillenweite „weit“ trägt in beiden Szenarien den Code 188557000 „Large pupil“ und nicht mehr 37125009 „Dilated pupil“.

**Begründung.** 301938007 „Finding of size of pupil“ hat vier direkte Kindkonzepte: 188557000 „Large pupil“, 420335002 „Medium size pupil“, 301939004 „Constricted pupil“ und 301941003 „Normal size pupil“. 37125009 „Dilated pupil“ ist ein Kindkonzept von 188557000 und liegt damit eine Ebene tiefer als „mittel“ und „eng“. Die drei Werte stammen jetzt aus derselben Ebene, und sie stimmen mit der Werteliste der MII überein. Geprüft an der internationalen Ausgabe vom 01.12.2026.

**Herkunft des alten Codes.** 37125009 stammt aus dem ART-DECOR-Projekt AKTIN: aus der ersten Fassung der Werteliste „Pupillenweite (quantitativ)“ (1.2.276.0.76.11.49) vom 03.03.2015 und aus der Zuordnung am Wert „weit“ des Datenelements Pupillenweite vom 20.06.2015. Die Zuordnungen im Projekt der Präklinik vom 05.03.2020 haben ihn übernommen.

**Folgen.** Das CDA der Transitionsversion ist nicht betroffen. Seine Werteliste führt seit der Fassung vom 17.11.2015 nur die Codes D, M und C des Datensatzes. Geändert sind die Werteliste `aktin-vs-pupillenweite`, die beiden ConceptMaps der Präklinik zur Pupillenweite, die Lesesicht der Transitionsversion und die Zuordnungen in beiden ART-DECOR-Projekten.

### Entscheidung (Kai, 15.12.2026): Lichtreaktion mit LOINC, Übernahme von der MII

Die Lichtreaktion trägt die LOINC-Antwortcodes der MII: LA25441-9 „Reactive to light“, LA24899-9 „Sluggishly reactive to light“ und LA25442-7 „Not reactive to light“. Der Code der Beobachtung ist 45832002 „Pupil afferent light reaction“ wie im MII-Profil zur direkten Lichtreaktion.

**Begründung.** Die zuvor genutzten Codes 301949001 und 301948009 bezeichnen die Naheinstellungsreaktion. SNOMED CT führt für die Lichtreaktion 301944006 „No pupillary reaction to light“ und Konzepte für „normal“, aber keine Abstufung „prompt“ und „träge“. Für die Abstufung gibt es nur 421352006 „Brisk pupil movement“ und 421141009 „Sluggish pupil movement“ ohne Bezug zum Licht. Die Ausnahme von der Regel „SNOMED CT ist die Referenzterminologie“ steht im Leitfaden unter „Technischer Hintergrund“.

**Was von der MII übernommen ist, steht im Leitfaden.** Die Seite „Profile / Beispiele“ führt dafür die Tabelle „Übernommene Vorgaben im Überblick“.

**Eigene Profile nach Vorbild, keine Ableitung (Option A, erweitert).** Die Profile der MII schließen im Wert jedes weitere Coding aus und lassen in `category` nur Codes der Art der Beobachtung zu. Der Code des Datensatzes und der Befundzeitpunkt der Präklinik hätten darin keinen Platz. Das ist ein Fall für D-01. Es gibt deshalb vier eigene Profile nach dem Vorbild der MII: Pupillenweite, Pupillenreaktion, Pupillensymmetrie (neu) und Pupillenform (neu). Die Klammer „Pupillenbefund“ mit neun Observations ist nicht übernommen, siehe D-10.

### Festlegungen der Transformation (Igor, 15.12.2026, von Kai zu bestätigen)

- Die Felder je Seite (5107 bis 5110) führen. Die Angabe für beide Augen (5092, 5093) gilt für ein Auge nur, wenn sein Feld je Seite leer ist.
- „Anisokorie“ (5092) wird zur Pupillensymmetrie für beide Augen, „entrundet“ je Seite (5107, 5108) zur Pupillenform.
- Ohne Abbildung bleiben „entrundet“ ohne Seitenangabe und „Sonstige“ (5092), „Seitendifferenz“ und „Sonstige“ (5093) und „keine“ als Pupillenweite je Seite. Die Transformation meldet diese Werte und läuft weiter.
- Widerspricht die Angabe für beide Augen einem Feld je Seite, gilt das Feld je Seite. Die Transformation meldet den Widerspruch (seit 16.12.2026).
- Der Abschnitt Befunde entsteht nur, wenn aus den Antworten mindestens eine Observation entsteht. Pupillenwerte ohne Abbildung allein erzeugen keinen Abschnitt, ihre Meldungen erscheinen trotzdem (seit 16.12.2026, von Kai am 16.12.2026 bestätigt).
- Geregelt ist der Erstbefund. Die Pupillenfelder des Abschlussbefunds haben die Prioritäten 2 und 3 und folgen später.

### Offen

- Was bedeutet „keine“ in der Werteliste der Pupillenweite je Seite? Frage an die Sektion.
- „Seitendifferenz“ der Lichtreaktion: Die MII hat dafür kein Profil. Reicht der Vergleich der beiden Observations, wenn die Felder je Seite ausgefüllt sind?
- Die Doppelung im Datensatz (Option D) bleibt eine Frage an die Sektion.
- Soll der Code der MII im Wert Pflicht werden? Heute genügt in der Notaufnahme der Code des Datensatzes allein.
- Das CDA der Transitionsversion führt für die Pupillenreaktion nur die Codes des Datensatzes und ist nicht betroffen. Die Zuordnungen in ART-DECOR sind nachgezogen.

## D-04 Offene Festlegungen aus der Arbeit an den FML-Modulen

Diese Punkte stammen aus dem Austausch der Agenten (`_AGENTEN_AMAL_IGOR.md`, Einträge I-001 und I-002). Jeder hat einen vorläufigen Stand, mit dem die Transformation läuft.

| Nr | Frage | Vorläufig | Folge, solange offen |
|---|---|---|---|
| D-04.1 | Sammelcodes der Spezifikation: Ziel in den ConceptMaps. „Methyl-/Prednisolon“ geht auf ATC `H02AB` und SNOMED CT 419933005 „Glucocorticoid“. „Sedativa/Antiepileptika“ geht auf ATC `N`. „Antihypertensiva/Vasodilatantien“ geht auf ATC `C`. | eingetragen mit der Äquivalenz `wider` | `N` und `C` sind die erste Ebene des ATC und sagen fast nichts. Die Alternative wäre eine Regel im Modul, die zwei Codings erzeugt. |
| D-04.2 | Codes ohne Ziel in SNOMED CT: `09` Herdblick, `97` vorbestehendes neurologisches Defizit (neurologische Auffälligkeiten), `00` keine (Pupillenweite je Seite) | `09` geht seit dem 14.12.2026 auf 1231632004 „Sustained horizontal conjugate gaze deviation“ (`narrower`). Geprüfte Alternative: 1119531008 „Visual gaze preference“, weiter gefasst. `97` und `00` bleiben `unmatched`. Für `97` ist 264552009 „Neurological deficit“ geprüft und verworfen: Der Code trägt „vorbestehend“ nicht. | Für `97` steht im Wert nur der Code der Spezifikation, die Transformation bricht nicht ab. Zu entscheiden: Gehört ein vorbestehendes Defizit überhaupt in das Profil der akuten Auffälligkeiten, oder in eine eigene Ressource zur Vorgeschichte? |
| D-04.3 | Sprache der ATC-Anzeigenamen. Das System der ConceptMap ist das des BfArM, die Anzeigenamen sind die englischen der WHO. | Entschieden von Kai am 14.12.2026: immer englisch. Die Beispiele sind angepasst. | Möglich ist eine Warnung des Validators, wenn das Code System des BfArM deutsche Anzeigenamen führt. |
| D-04.4 | Zielsystem der Verdachtsdiagnosen (5131): ICD-10-GM oder SNOMED CT | Die Condition trägt nur den Code der Spezifikation. Seit dem 16.12.2026 liegt der Entwurf `aktin-cm-prae-verdachtsdiagnosen` nach SNOMED CT vor: seit dem 18.12.2026 142 von 146 Codes mit Ziel, die 44 Codes der Verletzungsschwere der Region zugeordnet (wider), die Region nach der Beschreibung im ART-DECOR-Datensatz. Unter fachlichem Review. Entschieden von Kai am 16.12.2026: Das Modul wendet die ConceptMap noch nicht an, voraussichtlich auch nicht zum Kommentierungsverfahren. | Offen: ein Verfahren, das terminologische Rückmeldungen aus der Sektion und von anderen Stellen sammelt und einarbeitet. Danach Anwendung im Modul Verdachtsdiagnosen (Slice SNOMED CT von ISiKDiagnose), Umgang mit Codes mit zwei Zielen, Zuordnung nach ICD-10-GM. |
| D-04.5 | Reihenfolge der Einträge im Bundle | Composition an erster Stelle, der Rest folgt den Regeln des Hauptskripts | Der Vergleich in den Tests muss Einträge über Profil und Inhalt zuordnen. |
| D-04.6 | Zeitpunkt der Medikationsgabe. Das Protokoll kennt keinen Zeitpunkt je Gabe. | Seit dem 15.12.2026 der Einsatzzeitraum (Alarmierung 5043 bis Patientenübergabe 5049) als `effectivePeriod`, wie es das Profil schon beschrieb. Fehlt eine der Zeiten, gilt der Zeitpunkt der Dokumentation. Dosis: Zahl mit Einheit (ml, mg, g, µg) in `dosage.dose`, sonst `dosage.dose` mit data-absent-reason, weil die R4-Invariante mad-1 eine Dosis verlangt. | Entschieden von Kai am 15.12.2026: Beides gilt, der Zeitbezug mit Kommentar im Profil. Eine Zahl mit Punkt oder Komma vor genau drei Ziffern („1.000 ml“) gilt als mehrdeutig und nicht lesbar (Kai, 15.12.2026: Der Faktor 1000 ist unbedingt zu verhindern). Ausnahme seit I-007: Steht vor dem Trenner nur eine Null („0,125 mg“), ist die Zahl eindeutig und wird gelesen. Die Invariante stammt aus FHIR R4 selbst und lässt sich durch ein eigenes Profil nicht lockern. R5 lässt an dieser Stelle auch den Text zu. |
| D-04.7 | Was umfasst „vorbehandelt mit“: Dauermedikation, Behandlung vor Eintreffen oder beides? | MedicationStatement mit dem Status `unknown` im Abschnitt Medikation | Ein eigener Abschnitt für die Vorbehandlung hängt davon ab. |

## D-05 Versionierung von Terminologien

**Anlass.** Das Coding nach ATC verlangt eine Version (`CodingATC`, Deutsche Basisprofile). Die ConceptMap `aktin-cm-medikamente-atc` muss sie als `targetVersion` führen, damit die Transformation ein gültiges Coding erzeugt.

**Entscheidung (Kai, 14.12.2026).** Für das Kommentierungsverfahren gilt die Version „2026“. Die Zeichenfolge ist nicht gegen eine Veröffentlichung des BfArM geprüft.

**Offen.**

- Welche ATC-Versionen kommen in den Quellsystemen vor, und welche Zeichenfolge führt das BfArM für seine Fassungen? Den Versionszyklus bestimmt das BfArM. Kai will dazu voraussichtlich selbst einen Kommentar im Verfahren einreichen.
- Wie wird ein Versionswechsel in den ConceptMaps nachgezogen: neue Fassung der ConceptMap je ATC-Jahrgang, oder eine Gruppe je Version?
- Dieselbe Frage stellt sich für SNOMED CT (Ausgabe und Stand) und für LOINC. Der Leitfaden nennt dort bisher keine Version.

### Versionen der eigenen Code Systems, Value Sets und ConceptMaps (Befund vom 16.12.2026)

**Zwei Muster nebeneinander.** Gezählt an der SUSHI-Ausgabe vom 16.12.2026:

| Artefakte | Version | Anzahl |
|---|---|---|
| Code Systems | `2.0.0`, die Version des Leitfadens | 114 von 125 |
| | Datum aus ART-DECOR als Version, zum Beispiel `2015-11-17T00:00:00` | 10 |
| | eigene Version (`3.0.0`, CEDIS) | 1 |
| Value Sets | `2.0.0` | 133 von 154 |
| | Datum aus ART-DECOR als Version | 19 |
| | keine Version | 2 |
| ConceptMaps | `2.0.0` | 19 von 20 |

**Die Version des Leitfadens sagt nichts über den Inhalt.** `2.0.0` wechselt mit jeder Fassung des Leitfadens, auch wenn sich eine Werteliste nicht ändert. Sie bleibt gleich, wenn sich vor der Veröffentlichung Codes ändern. Im Dezember 2026 betraf das die Pupillenweite, die Lichtreaktion, die Anzeigenamen der verbalen Reaktion und der anderen Entlassungsarten.

**Keine Bindung nennt eine Version.** Alle 80 Bindungen der Profile an eigene Value Sets sind dynamisch. In FHIR gilt damit immer die neueste Fassung eines Value Sets.

**ART-DECOR versioniert über das Datum.** Dort trägt jede Fassung ihr `effectiveDate`, und eine Bindung kann statisch auf eine Fassung zeigen. Das CDA der Transitionsversion braucht das: Codes, die FHIR ersetzt, müssen im CDA zunächst gültig bleiben.

**Erster Anwendungsfall (Kai, 16.12.2026): Unfallart Traumaregister.** Das Value Set hat in ART-DECOR zwei Fassungen. Die Fassung vom 08.08.2024 führt V29.91 und V29.99 und ist vom CDA-Template statisch gebunden. Die Fassung vom 16.12.2026 führt stattdessen SNOMED CT 1395876000 und 297186008 und gilt für FHIR. Im Leitfaden trägt das Value Set die Version `2026-12-16T00:00:00`.

**Daraus als Regel, zu bestätigen.** Ändert sich der Inhalt eines Value Sets oder Code Systems, das auch das CDA nutzt, entsteht in ART-DECOR eine neue Fassung. Die alte bleibt bestehen, und das CDA-Template bindet sie statisch.

**Prüfung der Änderungen vom Dezember 2026 gegen das CDA (16.12.2026, am ART-DECOR-Projekt AKTIN).**

| Änderung | Bindung im CDA | Folge für das CDA |
|---|---|---|
| Unfallart Traumaregister: zwei Codes ersetzt | Template „Unfallart Traumaregister“, jetzt statisch an die Fassung vom 08.08.2024 | keine |
| Pupillenweite und Pupillenreaktion: Zuordnungen nach SNOMED CT und LOINC geändert | Templates „Pupilsize“ und „Pupilreaction“ binden die Wertelisten 1.2.276.0.76.11.49 und .50 dynamisch. Deren Fassung vom 17.11.2015 führt nur die Codes des Datensatzes und ist unverändert. | keine |
| Andere Entlassungsarten: Anzeigename von Code 6 | Die CDA-Werteliste 1.2.276.0.76.11.56 führt Code 6 bereits als „kein Arztkontakt“. Die Korrektur gleicht das Code System daran an. | keine |
| Zuweisungen: Anzeigenamen im Value Set des Leitfadens | In ART-DECOR nichts geändert | keine |
| Code System der Beobachtungen: umbenannt, neue Fassung, FLN-139 `deprecated` | 23 Verwendungen in Templates über die OID ohne Fassung. Alle dort genutzten Codes stehen in beiden Fassungen. FLN-139 kommt in keinem Template vor. | keine |

Zwei Befunde dabei:

- **148 von 155 Bindungen der CDA-Templates an Value Sets sind dynamisch.** Jede künftige Änderung eines solchen Value Sets trifft das CDA, solange das Template nicht statisch bindet.
- **Das Code System „Andere Entlassungsarten“ ist in ART-DECOR unvollständig.** Es führt nur Code 6. Die CDA-Werteliste von 2015 nutzt daraus die Codes 1 bis 6.

**Zu entscheiden.**

- Ein Muster für alle eigenen Terminologien: die Version des Leitfadens, das Datum der Fassung aus ART-DECOR oder eine eigene Version je Artefakt.
- Ob Bindungen in den Profilen eine Version nennen sollen, mindestens dort, wo CDA und FHIR verschiedene Fassungen nutzen.
- Wie die Fassung im Leitfaden und die Fassung in ART-DECOR zusammengehalten werden, wenn ART-DECOR die Quelle ist.
- Welche weiteren Value Sets die Regel schon jetzt betrifft. Zu prüfen sind die Artefakte, deren Inhalt sich im Dezember 2026 geändert hat.

**Über den Leitfaden hinaus.** Deutschland braucht für Terminologien eine robuste Versionierungsstrategie, die mindestens für die Patientenversorgung offiziell verbindlich ist. Der Leitfaden hält das auf der Seite „Technischer Hintergrund“ fest (Absatz „Version des ATC-Index“).

## D-06 Namensräume für Einsatznummer und Projekt-ID

**Befund (14.12.2026, Beispiel zu Storyboard 2).** Das Dokument trägt nur Angaben, die das Protokoll hergibt. Einsatznummer (5007) und Projekt-ID (5004) stehen deshalb ohne Namensraum (`identifier.system`), der Standort ohne Namen.

**Warum das zählt.** Die Notaufnahme ordnet das Einsatzprotokoll über die Einsatznummer zu. Ohne Namensraum ist eine Einsatznummer nur innerhalb einer Leitstelle eindeutig.

**Zu entscheiden.** Braucht die Spezifikation einen Namensraum je Leitstelle, oder erhält die Laufzeitumgebung ihn als Parameter der Installation? Dasselbe gilt für die Projekt-ID und den Namen des Standorts.

## D-07 Bekannte Fehler im QA-Bericht, die bewusst stehen bleiben

Entschieden von Kai am 14.12.2026. Beide Fehler stammen aus der Terminologieprüfung und nicht aus den Profilen.

| Fehler | Ursache | Entscheidung | Erledigt, wenn |
|---|---|---|---|
| SNOMED-CT-Code 4251000202104 „Regular heart rhythm“ ist unbekannt (Werteliste `aktin-vs-prae-herzrhythmus-sct`, ConceptMap `aktin-cm-prae-herzrhythmus`) | Das Konzept steht im Arbeitsstand von SNOMED International im Kernmodul. Die veröffentlichten Ausgaben vom 01.07.2026 und vom 01.12.2026 enthalten es nicht. Ein veröffentlichtes Befundkonzept für einen regelmäßigen Herzrhythmus gibt es nicht. | Code behalten. Kai erwartet das Konzept mit einer der nächsten monatlichen Ausgaben, voraussichtlich im Januar 2027. | der Terminologieserver des IG Publishers eine Ausgabe mit dem Konzept lädt |
| Medientyp `application/fhir+json` ist nicht in der Werteliste MimeType (Dokumentverweis auf das Einsatzprotokoll im Notaufnahme-Beispiel zu Storyboard 2, zwei Meldungen) | Der Terminologieserver kennt den Medientyp nicht. Er ist der zutreffende Medientyp für ein FHIR-Dokument in JSON. | So lassen. | der Terminologieserver den Medientyp kennt |

Ausweichmuster für den Herzrhythmus, falls das Konzept nicht erscheint: Observation mit dem Code 364074009 „Regularity of heart rhythm“ und den Werten 17854005 „Regular“ und einem Qualifier für „unregelmäßig“.

### Stand nach dem Publisher-Lauf vom 16.12.2026 (41 Fehler)

Am 16.12.2026 korrigiert, vom Publisher noch nicht gelesen: die Property-URIs an zehn Code Systems (25 Fehler), vier Anzeigenamen an Profilen der Dokumentationsinformationen, fünf nicht auflösbare Verweise auf der Mapping-Seite, der Verweis auf eine fehlende Patientenressource im Einzelbeispiel zur CT und die direkte Abhängigkeit vom Subscriptions-Backport.

Offen, weil eine fachliche oder äußere Klärung nötig ist:

| Fehler | Befund | Zu klären |
|---|---|---|
| `aktin-vs-unfallart-traumaregister`: V29.91 und V29.99 nicht gültig | Die Codes stammen aus der US-Fassung ICD-10-CM. | Entschieden von Kai am 16.12.2026: ersetzt durch SNOMED CT 1395876000 „Electric bicycle accident“ und 297186008 „Motorcycle accident“. Offen: Nutzt das CDA der Transitionsversion dieses Value Set? |
| `aktin-vs-aufenthaltsorte`: Ausdruck `224886008:116682006=706643005` nicht gültig | Ein postkoordinierter Ausdruck steht als Code in einem Value Set. | Ersatz durch einen Code aus `aktin-cs-snomed-postcoordinations` oder durch ein vorhandenes Konzept. |
| `aktin-vs-discharge-disposition` und `aktin-vs-fahrzeug-des-verunfallten`: OTH im NullFlavor „Version 4.0.0“ nicht gültig | OTH gehört zum NullFlavor. Die Meldung nennt eine Version, die der Leitfaden nicht angibt. | Vermutlich ein Befund des Terminologieservers. Nach einem weiteren Lauf erneut ansehen. |
| `aktin-qq-nokeda`: Regel que-1 an der Gruppe „Blutungskontrolle“ | Die Gruppe hat keine Unterelemente. | Fehlende Elemente aus dem Datensatz ergänzen oder die Gruppe entfernen. |
| ImplementationGuide, `dependsOn[3]` | Die Adresse der Abhängigkeit `de.gematik.terminology` zeigt nicht auf eine ImplementationGuide-Ressource. | Liegt am Paket, nicht an diesem Leitfaden. |

## D-08 Versichertennummer (5065): Inhalt des Feldes klären

**Befund.** Das Feld „Versichertennummer“ ist im Datensatz 7.1 eine freie Zeichenkette. Die Spezifikation sagt nicht, welche Nummer gemeint ist: die Krankenversichertennummer der gesetzlichen Krankenversicherung, die Nummer einer privaten Versicherung, die Nummer einer Berufsgenossenschaft oder eines anderen Kostenträgers.

**Stand der Transformation (14.12.2026).** Das Hauptskript übernimmt die Antwort nur dann als Kennung der Person (`Patient.identifier`, Typ KVZ10), wenn sie die Form der Krankenversichertennummer der GKV hat, also ein Großbuchstabe und neun Ziffern. Jede andere Antwort wird nicht übernommen. Das Skript gibt dafür eine Meldung aus (`log`), die Meldung nennt die Nummer nicht. Die Prüfziffer wird nicht geprüft. Ein Tippfehler in einer GKV-Nummer führt deshalb entweder zur Meldung oder bleibt unbemerkt.

**Entscheidungsanforderung.**

1. Die Bedeutung des Feldes ist genauer zu beschreiben: Welche Nummern sind zulässig, und woran erkennt ein Empfänger die Art der Nummer? Naheliegend ist der Bezug zu den Feldern des Kostenträgers.
2. Danach ist die Regel der Transformation zu überdenken. Zur Wahl stehen: die Prüfziffer prüfen, andere Nummern in die Coverage übernehmen (Priorität 2), oder eine Nummer ohne erkennbare Art als Kennung ohne Typ führen.

**Folge, solange offen.** Die Meldung erscheint heute nur in der ausführlichen Ausgabe der Laufzeitumgebung, nicht im Prüfbericht des Laufs.

## D-09 linkId im Questionnaire: OID oder Feldname der Spezifikation

**Frage (Kai, 15.12.2026).** Die `linkId` der Items im Questionnaire „Erfassung Notfalleinsatzprotokoll“ ist heute die OID des Datensatzelements, zum Beispiel `2.16.840.1.113883.2.6.60.9.2.5053`. Der Feldname der Spezifikation, hier `ValiditaetAlter`, ist in ART-DECOR als Terminologie-Assoziation an das Element gebunden. Soll er die `linkId` werden?

### Befund

Ausgewertet am erzeugten Questionnaire (SUSHI-Ausgabe vom 15.12.2026).

| Merkmal | Ergebnis |
|---|---|
| Items gesamt | 309 |
| Items mit Feldname (`item.code`, System `aktin-cs-feldnamen`) | 283, das sind alle Gruppen und alle Fragen |
| Items ohne Feldname | 26, ausschließlich Hilfetexte (`display`) mit der `linkId` „OID-help“ |
| Eindeutigkeit der Feldnamen | 283 verschiedene Namen bei 283 Items |
| Zeichen | nur Buchstaben und Ziffern, längster Name 38 Zeichen. FHIR erlaubt 255. |
| `item.definition` | nicht belegt |
| Herkunft der Namen | überwiegend Feldnamen der Spezifikation. Die Gruppen aus der Korrektur der Modellierung tragen eigene Namen, zum Beispiel `MedikamentengabeEintrag`. |
| Notaufnahme-Questionnaires | 165 Items mit OID als `linkId`. Nur ein Teil trägt Codes, und zwar LOINC und SNOMED CT, zum Teil mehrere je Item. Einen eindeutigen Feldnamen gibt es dort nicht. |

### Was dafür spricht

- **Die `linkId` ist der einzige Anker der Transformation.** Eine QuestionnaireResponse trägt je Item nur `linkId`, `definition` und `text`, aber keinen Code. Die FML-Module müssen deshalb auf die `linkId` prüfen. `linkId = 'ValiditaetAlter'` ist lesbar, die OID nur mit Kommentar. Das zählt für das Peer-Review und für Hersteller.
- **Der MIND-Export nutzt dieselben Namen.** QuestionnaireResponse und Export wären über denselben Schlüssel verbunden.
- **Hersteller kennen die Feldnamen**, nicht die OIDs von ART-DECOR.
- **Technisch ist es heute möglich:** Die Namen sind eindeutig und als `linkId` zulässig.

### Was dagegen spricht

- **Eindeutigkeit ist heute ein Befund, keine Zusage.** Die OID ist durch ihre Vergabe eindeutig, der Feldname nur, solange die Spezifikation es so hält. Die Erzeugung des Questionnaire braucht deshalb eine Prüfung, die bei einem doppelten Namen abbricht.
- **Die Stabilität liegt dann bei DIVI und MIND.** Benennt eine künftige Version ein Feld um, ändert sich die `linkId`. Gespeicherte QuestionnaireResponses und die FML-Module passen dann nur noch zur alten Version des Questionnaire. Die OID bleibt über Versionen gleich.
- **Der Bezug zum Datensatz geht verloren, wenn er nicht woanders steht.** Die OID muss dann in `item.definition` stehen.
- **Abweichung von ART-DECOR.** ART-DECOR erzeugt Questionnaires mit der OID als `linkId`. Ein Questionnaire mit Feldnamen entsteht nur durch einen eigenen Schritt nach dem Export. Ob Funktionen von ART-DECOR, die QuestionnaireResponses dem Datensatz zuordnen, die OID als `linkId` voraussetzen, ist zu klären.
- **Zwei Konventionen in einem Leitfaden.** Die Notaufnahme-Questionnaires bleiben bei OIDs, weil es dort keine Feldnamen gibt.
- **Die Hilfetexte brauchen eine eigene Regel**, zum Beispiel „Feldname-help“.

### Aufwand der Umstellung

Betroffen sind rund 22 Dateien: das Questionnaire, die beiden Beispiel-QuestionnaireResponses, die fünf FML-Module, die Prüfskripte und Testfälle, die Matrix und eine Seite des Leitfadens. Die Umstellung ist mechanisch, die Zuordnung OID zu Feldname steht in `translationstests/prio1-matrix.csv` und im Questionnaire selbst. Die Laufzeitumgebung ändert sich nicht.

### Bewertung

Die Umstellung ist sinnvoll, wenn drei Bedingungen gelten.

1. Die OID steht in `item.definition`, der Feldname bleibt zusätzlich in `item.code`.
2. Die Erzeugung prüft die Eindeutigkeit und bricht sonst ab.
3. Die Umstellung geschieht vor dem Kommentierungsverfahren. Danach ist die `linkId` Teil der veröffentlichten Schnittstelle, und jede Änderung bricht bestehende Umsetzungen.

Der schwächste Punkt ist die Stabilität: Der Leitfaden macht sich in einem Schlüsselelement von der Namensgebung einer fremden Spezifikation abhängig. Dagegen steht, dass das Questionnaire ohnehin an eine Version der Spezifikation gebunden ist (7.1.2).

### Entscheidung (Kai, 15.12.2026)

Die `linkId` ist der reine Feldname der Spezifikation, ohne Nummer. Die Begründung steht im Leitfaden auf der Seite „Technischer Hintergrund“ im Abschnitt „Flankierendes Rationale des vorliegenden Leitfadens“ und in der dritten Regel zur Transformation: Hersteller, die die Datensätze bisher umgesetzt haben, sollen mit möglichst geringem Aufwand in das FHIR-Ökosystem einsteigen können.

Umgesetzt am selben Tag: Questionnaire (309 Items, `item.definition` verweist auf das Element im logischen Modell `aktin-lm-erfassung-notfalleinsatzprotokoll`, das die OID nennt), fünf FML-Module, Beispiel-QuestionnaireResponse, Matrix. Die Zuordnung steht in `translationstests/linkid-feldnamen.json`. Die Questionnaires der Notaufnahme bleiben bei OIDs. Doppelte `linkId` weist der Validator ab (Invariante que-2).

Noch offen: die Prüfskripte und Testfälle unter `translationstests/` und die Klärung mit ART-DECOR.

### Fragen vor der Entscheidung

- Umstellen: ja oder nein, und nur für die Präklinik oder mit einer eigenen Lösung für die Notaufnahme?
- Reine Feldnamen (`ValiditaetAlter`) oder eine zusammengesetzte Form mit der Nummer des Elements (`5053.ValiditaetAlter`)? Die zusammengesetzte Form ist durch die Nummer eindeutig, aber länger und weiter vom MIND-Export entfernt.
- Klärung mit ART-DECOR: Bleibt der Export bei OIDs, oder kann er Feldnamen als `linkId` ausgeben?

## D-10 Ungleiche Schwere der Profile zwischen Präklinik, Notaufnahme und Intensivstation

### Befund

Dieselbe Beobachtung wird in den drei Versorgungsstufen unterschiedlich tief erhoben, und die vorhandenen Profile bilden jeweils eine Stufe ab.

- **Pupillen.** Das Modell der MII für die Intensivmedizin verlangt eine Klammer aus neun Observations, darunter die indirekte Lichtreaktion und die Form. Das Notfalleinsatzprotokoll kennt beides nicht als eigenes Feld.
- **Blutdruck.** Im Einsatz lässt sich oft nur der systolische Wert messen. Die Notaufnahme misst systolisch und diastolisch, häufig auch den Mitteldruck. Die Intensivstation misst weitere Drücke mit anderen Verfahren.

### Festlegung (Kai, 15.12.2026)

Die ungleiche Schwere wird auf der Ebene der Datenmodellierung aufgelöst und nicht durch Ausnahmen in einzelnen Profilen. Das geschieht später. Bis dahin gilt D-01: ein eigenes Profil dort, wo eine Vorgabe eine Aussage des Datensatzes ausschließt.

### Offen

- Wie die Stufen im Datenmodell benannt und voneinander abgeleitet werden.
- Ob daraus eine Rückmeldung an die MII und an die gematik zu den Kernprofilen entsteht.

## D-11 Maßnahmen der Präklinik: Zielcodes in Priorität 2

### Befund

Die Maßnahmen des DIVI-Notfalleinsatzprotokolls (Airway-Maßnahmen, Atemunterstützung, Zugänge, spezielle und weitere Maßnahmen, Reanimationstechnik) tragen im Leitfaden nur die Codes der Spezifikation. Sie gehören zur Priorität 2 und haben noch keine Zielprofile und keine ConceptMaps.

### Vorlage

Die Wertelisten „Handelingen“ der niederländischen Spezifikation „Acute Zorg“ (Nictiz, Release 2.5.0-beta.2) sind eine Sammlung präklinischer Maßnahmen in SNOMED CT. Die Codes aus der internationalen Ausgabe stehen mit einem ersten, ungeprüften Vorschlag für die Entsprechung im Datensatz in `TERMINOLOGY_MARKETPLACE.md`, Abschnitt 9. Gemeinsam mit dem Leitfaden ist nur 170497006 „Isolation because of infection“ (Isolation der Notaufnahme).

### Vorläufig

Die Liste ist Ausgangspunkt für die ConceptMaps der Maßnahmen, wenn die Priorität 2 umgesetzt wird. Für Maßnahmen ohne Konzept in der internationalen Ausgabe gilt T-09 beziehungsweise T-01.

### Offen

- Fachliche Prüfung der Entsprechungen.
- Ob Maßnahmen als Procedure abgebildet werden, wie in der Notaufnahme, und welches Profil das Vorbild ist.

