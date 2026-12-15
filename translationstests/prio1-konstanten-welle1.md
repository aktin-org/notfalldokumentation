# Konstantenblatt Welle 1: numerische Vitalparameter

Stand 14.12.2026, Igor. Abgelesen aus den Snapshots im Paket vom 14.12.2026, 18:21 Uhr, und aus dem Questionnaire. Mit der Übergabe gilt die Welle als fest, bis ein Befund sie wieder öffnet.

## Gemeinsame Regeln

- **Abschnitt:** „Vitalparameter und Scores“, LOINC 8716-3 „Vital signs“. Das Hauptskript legt ihn an, wenn eines der Felder unten eine Antwort hat.
- **Je Feld eine Observation.** Ausnahme Blutdruck: systolisch und diastolisch derselben Gruppe ergeben eine Observation mit zwei Komponenten.
- **`status`** `final`. **`subject`** und **`encounter`** wie in den vorhandenen Modulen.
- **`effective[x]`** ist in allen sieben Profilen Pflicht (1..1). Quelle ist der Zeitpunkt der Gruppe: 5095 im Erstbefund, 5222 im Abschlussbefund. Fehlt er, gilt `QuestionnaireResponse.authored` (Ersatzregel, entschieden am 14.12.2026).
- **`category`:** zuerst die Kategorie des Profils (Spalte unten, System `http://terminology.hl7.org/CodeSystem/observation-category`), danach der Befundzeitpunkt mit dem System `http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt` und dem Code `erstbefund` (Gruppe 5074) oder `abschlussbefund` (Gruppe 5206).
- **`code`:** Das Modul setzt den LOINC-Code und den SNOMED-CT-Code als Konstanten. LOINC ist in den Profilen aus ISiK der Pflichtcode.
- **Wert:** `valueQuantity` mit dem Zahlenwert der Antwort, `system` `http://unitsofmeasure.org` und dem Code der Spalte „UCUM“. Die Antworten vom Typ `quantity` tragen Einheit und Code schon. Die Antworten vom Typ `integer` (GCS, Schmerz) bringen nur die Zahl.
- **Sonderwert:** Die Observation entsteht ohne Wert und mit `dataAbsentReason` aus `http://terminology.hl7.org/CodeSystem/data-absent-reason`. „nicht gemessen“ und „nicht untersucht“ ergeben `not-performed`. „nicht messbar“ und „nicht beurteilbar“ ergeben `unknown`. Für Zahlenfelder gibt es keine ConceptMap, die Regel steht im Modul.
- **`meta.profile`:** `http://aktin.org/fhir/StructureDefinition/<Profil>`.

## Profile

| Profil | Elternprofil | Kategorie | LOINC (Pflicht) | SNOMED CT | UCUM | `code.text` |
|---|---|---|---|---|---|---|
| `aktin-pr-vitalsigns-atemfrequenz` | ISiKAtemfrequenz | `vital-signs` | 9279-1 | 86290005 | `/min` | Atemfrequenz |
| `aktin-pr-vitalsigns-herzfrequenz` | ISiKHerzfrequenz | `vital-signs` | 8867-4 | 364075005 | `/min` | Herzfrequenz |
| `aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung` | ISiKSauerstoffsaettigungArteriell | `vital-signs` | 2708-6 | 442476006 | `%` | Pulsoximetrische Sauerstoffsättigung |
| `aktin-pr-vitalsigns-korperkerntemperatur` | ISiKKoerperkerntemperatur | `vital-signs` | 8310-5 und 8329-5, beide Pflicht | 276885007 | `Cel` | Körperkerntemperatur |
| `aktin-pr-vitalsigns-blutdruck` | ISiKBlutdruckSystemischArteriell | `vital-signs` | 85354-9 | 75367002 | siehe Komponenten | |
| `aktin-pr-vitalsigns-glasgow-coma-scale` | Observation, eigenständig nach dem Vorbild von ISiKGCS | `survey` | 9269-2 | 248241002 | `1` | Glasgow Coma Scale (GCS) |
| `aktin-pr-vitalsigns-schmerz` | Observation | `vital-signs` | 72514-3 | 225908003 (Pflicht) | `{score}` | Schmerz |

**Blutdruck.** `value[x]` ist am Profil verboten (0..0). Die Werte stehen in den Komponenten.

| Komponente | LOINC (Pflicht) | SNOMED CT | UCUM | Feld Erstbefund | Feld Abschlussbefund |
|---|---|---|---|---|---|
| systolisch | 8480-6 | 271649006 | `mm[Hg]` | 5078 | 5210 |
| diastolisch | 8462-4 | 271650006 | `mm[Hg]` | 5111 | 5234 |

Ein Sonderwert an einer Komponente steht in `component.dataAbsentReason`.

## Felder und Sonderwerte

| Feld | Element | Gruppe | Antworttyp | Profil | Sonderwerte |
|---|---|---|---|---|---|
| 5081, 5213 | Atemfrequenz | 5074, 5206 | quantity | Atemfrequenz | `-1` nicht gemessen, `99` nicht beurteilbar |
| 5080, 5212 | Herzfrequenz | 5074, 5206 | quantity | Herzfrequenz | `-1` nicht gemessen, `999` nicht beurteilbar |
| 5082, 5214 | Sauerstoffsättigung | 5074, 5206 | quantity | Sauerstoffsättigung | `-1` nicht gemessen, `999` nicht messbar |
| 5088 | Körpertemperatur | 5074 | quantity, eine Nachkommastelle | Körperkerntemperatur | `-1.0` nicht gemessen, `99.9` nicht messbar |
| 5078, 5111, 5210, 5234 | Blutdruck systolisch und diastolisch | 5074, 5206 | quantity | Blutdruck | `-1` nicht gemessen, `999` nicht messbar |
| 5076, 5208 | GCS | 5074, 5206 | integer | Glasgow Coma Scale | `-1` nicht untersucht, `99` nicht beurteilbar |
| 5084, 5215 | Schmerz (NRS) | 5074, 5206 | integer | Schmerz | `-1` nicht gemessen, `99` nicht beurteilbar |

## Offene Punkte der Welle 1

1. **GCS mit Sonderwert, entschieden am 14.12.2026.** Das Profil ist eigenständig, `value[x]` ist 0..1. Bei `-1` und `99` entsteht eine Observation ohne Wert und mit `dataAbsentReason`, wie bei den anderen Feldern.
2. **GCS-Teilwerte (5096 bis 5101).** Sie gehören zu den Komponenten Eye, Verbal und Motor. Das Protokoll führt die Motorik je Extremität, das Profil kennt eine Komponente. Nicht Teil der Welle 1.
3. **5208 und 5224.** Das Modul liest 5208 als GCS des Abschlussbefunds. 5224 „GCS-Summe“ ist seit dem 15.12.2026 nicht mehr Teil der Transaktion und des Questionnaire (`DESIDERATA.md`, D-02).
4. **Weitere Codes der Profile.** Die Profile erlauben zusätzlich Codes nach IEEE 11073. Das Modul setzt sie nicht.

## Welle 1, zweite Hälfte: Messwerte und Scores

Stand 14.12.2026, Igor. Abgelesen aus den Profilen (SUSHI-Ausgabe). Alle sieben Profile sind eigene Profile auf Observation. Es gelten die gemeinsamen Regeln oben. Die Kategorie der Art steht im Slice `art`, der Befundzeitpunkt im Slice `befundzeitpunkt`.

| Profil | Code der Beobachtung | Kategorie | Wert | Felder | Antworttyp | Sonderwerte laut Questionnaire |
|---|---|---|---|---|---|---|
| `aktin-pr-prae-blutzucker` | SNOMED CT `434912009` | `laboratory` | Quantity, gebunden an aktin-vs-prae-blutzucker-einheit | 5086, 5087 | choice, quantity | -1 = nicht gemessen; 997 = low; 998 = high; 999 = nicht messbar |
| `aktin-pr-prae-etco2` | SNOMED CT `250790007`, LOINC `19891-1` (optional) | `vital-signs` | Quantity, UCUM `mm[Hg]` | 5094 | quantity | -1 = nicht gemessen; 999 = nicht messbar |
| `aktin-pr-prae-rekapillarisierungszeit` | SNOMED CT `15527001` | `exam` | Quantity, UCUM `s` | 5083 | quantity | -1 = nicht gemessen; 11 = größer 10 Sekunden |
| `aktin-pr-prae-spo2-raumluft` | SNOMED CT `722742002` | `exam` | boolean | 5112 | choice | keine |
| `aktin-pr-prae-schmerz-tolerabel` | aktin-cs-beobachtungen `schmerz-tolerabel` | `survey` | boolean | 5085 | choice | keine |
| `aktin-pr-prae-qsofa` | LOINC `96791-9` | `survey` | integer | 5114 | integer | 99 = nicht errechenbar |
| `aktin-pr-prae-news2` | aktin-cs-beobachtungen `news2` | `survey` | integer | 5115 | integer | 99 = nicht errechenbar |

Regeln für diese Hälfte:

- **Blutzucker:** Wert aus 5086, Einheit aus 5087. `01` ergibt mg/dL, `02` ergibt mmol/L. Der letzte Wert (5242) gehört zur Gruppe 5241 und trägt den Befundzeitpunkt `abschlussbefund`.
- **Schmerz tolerabel (5085):** `00` ergibt `true`, `01` ergibt `false`. Keine ConceptMap.
- **SpO₂ bei Raumluft (5112, 5235):** Werteliste ja/nein. Die Abbildung auf den Wert steht im Profil.
- **Alter (5052, 5053):** eigenes Profil `aktin-pr-prae-alter`, ohne Befundzeitpunkt. Es gehört in denselben Abschnitt.
- Felder ohne Eintrag in der Spalte „Sonderwerte“ haben im Questionnaire keinen Hilfetext dazu. Ob die Spezifikation für sie Sonderwerte kennt, ist am Datensatz zu prüfen.

### Antwortcodes und Werte (VI-17)

| Feld | Werteliste | Antwortcode | Wert in der Observation |
|---|---|---|---|
| SpO₂ bei Raumluft gemessen (5112, 5235) | `http://aktin.org/fhir/CodeSystem/aktin-cs-ja-nein` | `01` Ja | `valueBoolean = true` |
| | | `02` Nein | `valueBoolean = false` |
| Schmerz tolerabel (5085) | `http://aktin.org/fhir/CodeSystem/aktin-cs-tolerabel-nicht-tolerabel` | `00` tolerabel | `valueBoolean = true` |
| | | `01` nicht tolerabel | `valueBoolean = false` |

Codes der Beobachtung aus `http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen`: `schmerz-tolerabel` mit dem Anzeigenamen „Schmerz tolerabel“, `news2` mit dem Anzeigenamen „NEWS2-Score“. Beide Wertelisten kennen keine Sonderwerte. Ohne Antwort entsteht keine Observation.

Die Gruppenparameter `patient` und `einsatz` sind in allen Modulen als `Reference` typisiert, nicht als `Patient` und `Encounter`. Das Hauptskript übergibt die Verweise, nicht die Ressourcen.
