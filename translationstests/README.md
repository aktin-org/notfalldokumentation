# Tests der FML-Transformationen

Dieser Ordner nimmt die Testfälle für die Module der FHIR Mapping Language (FML) auf. Die Module selbst liegen in `input/maps/`, die ConceptMaps in `input/fsh/Mappings-crafted/` und `input/fsh/praeklinik-crafted/`.

Stand: Es gibt zwei Testfälle, siehe unten. Einstieg jeder Transformation ist das Hauptskript `aktin-sm-prae-episodenzusammenfassung`. Es bindet die Module `aktin-sm-prae-vitalparameter`, `aktin-sm-prae-befunde` und `aktin-sm-prae-medikation` ein. Je Abschnitt des Dokuments gibt es ein Modul. Die Tests laufen mit der Java-Anwendung `fml-converter` auf der Grundlage von HAPI FHIR.

## Ablauf einer Transformation

Eine Transformation überführt die Antworten einer QuestionnaireResponse in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“. Sie läuft in fünf Schritten ab.

1. **Quelle.** Ausgangspunkt ist eine QuestionnaireResponse zum Questionnaire „Erfassung Notfalleinsatzprotokoll“. Jede Antwort ist über die `linkId` ihrem Datenelement zugeordnet. Zusammengehörige Angaben stehen in einer wiederholbaren Gruppe, zum Beispiel Medikament und Dosis in „Einzelne Medikamentengabe“.
2. **Hauptskript und Module.** Das Hauptskript legt das Dokument an: Bundle, Composition, Person, Einsatz, Standort und Notfallepisode. Je Abschnitt ruft es die Module auf. Ein Modul liest die Gruppen und Antworten und legt je Sachverhalt eine Zielressource an. Regeln entscheiden über den Ressourcentyp. Bei der Medikation wird aus einer Gabe im Einsatz eine MedicationAdministration, aus einer Vorbehandlung (Code mit der Endung `xx`) ein MedicationStatement.
3. **ConceptMaps.** Codes der Spezifikation übersetzt das Modul mit `translate()`. Ein Aufruf liefert ein Ziel, deshalb gibt es je Zielsystem eine eigene ConceptMap. Der ursprüngliche Code bleibt als weiteres Coding erhalten.
4. **Sonderwerte.** Werte wie -1, 99 oder 999 sind keine Messwerte. Das Modul beziehungsweise die ConceptMap setzt sie in `dataAbsentReason` um: „nicht untersucht“ und „nicht gemessen“ werden zu `not-performed`, „nicht beurteilbar“ und „nicht messbar“ zu `unknown`.
5. **Ziel und Prüfung.** Ergebnis ist ein Dokument-Bundle, die präklinische Episodenzusammenfassung, mit Ressourcen nach den Profilen `aktin-pr-prae-…` und den wiederverwendeten Profilen der Notaufnahme. Das Bundle wird gegen diese Profile validiert.

```
QuestionnaireResponse
        │  linkId, wiederholbare Gruppen
        ▼
Hauptskript (input/maps/aktin-sm-prae-episodenzusammenfassung.map)
        │  Bundle, Composition, Person, Einsatz, Standort, Notfallepisode
        │  imports
        ▼
Module (input/maps/*.map)  ──translate()──►  ConceptMaps
        │                                    Code der Spezifikation → SNOMED CT, ATC, LOINC
        │                                    Sonderwert → dataAbsentReason
        ▼
Dokument-Bundle  ──►  Validierung gegen die Profile  ──►  AKTIN Akte
```

## ConceptMaps im Überblick

| Aufgabe | ConceptMap | Ziel |
|---|---|---|
| Medikament, Wirkstoff | `aktin-cm-medikamente-wirkstoff` | SNOMED CT |
| Medikament, Wirkstoffklasse | `aktin-cm-medikamente-atc` | ATC |
| Medikament, Applikationsweg | `aktin-cm-medikamente-applikationsweg` | SNOMED CT |
| Kodierte Befunde | `aktin-cm-prae-…` | SNOMED CT, in einer zweiten Gruppe `data-absent-reason` |
| Geschlecht | `aktin-cm-prae-geschlecht` | administratives Geschlecht (`Patient.gender`) |
| Glasgow Coma Scale | `aktin-cm-prae-gcs-…` | LOINC-Antwortcodes |

Beispiel: Der Code `1001iv` wird über die erste ConceptMap zu Fentanyl, über die zweite zum ATC-Code und über die dritte zum intravenösen Applikationsweg.

## Aufbau der Testfälle

Jeder Testfall hat einen eigenen Ordner.

```
translationstests/
  <testfall>/
    input/      QuestionnaireResponse-<fall>.json
    expected/   Bundle-<fall>.json
```

Jeder Testfall besteht aus einer QuestionnaireResponse und dem erwarteten Dokument. Der Einstieg ist immer das Hauptskript. Ein Testfall für ein einzelnes Modul ist eine QuestionnaireResponse, die neben den Strukturdaten und Patientendaten nur die Felder dieses Moduls enthält.

Ein Test gilt als bestanden, wenn das erzeugte Bundle dem erwarteten entspricht und gegen die Profile valide ist. Für den Vergleich gelten drei Regeln.

- **Kennungen bleiben außer Betracht.** `id`, `fullUrl`, die Kennung des Bundles und alle Verweise der Form `urn:uuid:…` entstehen bei jedem Lauf neu. Zu prüfen ist, dass jeder Verweis auf eine Ressource des Bundles zeigt und dass er auf die richtige zeigt.
- **Die Reihenfolge der Einträge ist fest.** Die Composition steht an erster Stelle. Danach folgen Person, Einsatz, Standort, Notfallepisode und die Ressourcen der Module in der Reihenfolge der Abschnitte.
- **Anzeigenamen übersetzter Codes.** Das erwartete Bundle führt bei Codes aus einer ConceptMap den Anzeigenamen der ConceptMap. Fehlt er im Ergebnis, ist das kein inhaltlicher Unterschied.

Für das Modul zur Medikation bieten sich über `minimal` hinaus diese Fälle an:

- mehrere Gaben desselben Medikaments in einem Einsatz, jede mit eigener Dosis
- eine Vorbehandlung mit Dosis
- ein Code, zu dem eine ConceptMap kein Ziel enthält

## Ausführung

Die Tests laufen mit der Java-Anwendung `fml-converter` auf der Grundlage von HAPI FHIR. Sie braucht die drei StructureMaps und die ConceptMaps. Der Testfall `minimal/` bringt beides mit, es steht auch im gebauten Paket des Leitfadens (`package.tgz`). Aufzurufen ist die StructureMap `http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung` mit der QuestionnaireResponse als Quelle und einem Bundle als Ziel.

## Vorhandene Testfälle

| Ordner | Eingabe | Erwartet | Hinweis |
|---|---|---|---|
| `minimal/` | `input/QuestionnaireResponse-minimal.json`, dieselbe als `.xml` | `expected/Bundle-minimal.json` | Kleinster Testfall für das Hauptskript mit den Modulen Bewusstseinslage und Medikation. Die QuestionnaireResponse enthält nur die Felder, die diese drei Skripte lesen. Status `in-progress`. |
| `aktin-sm-prae-episodenzusammenfassung/` | `input/QuestionnaireResponse-storyboard2.json` | `expected/Bundle-storyboard2.json` | Rettungsdienst-Beispiel zum Storyboard 2 (Urosepsis) mit angenommenen Werten. Das erwartete Bundle ist das vollständige Dokument mit allen Modulen der Priorität 1. Es beschreibt das Ziel. Die vorhandenen Skripte erzeugen daraus die Bezugsressourcen und die Abschnitte Befunde und Medikation. |

Die beiden Dateien zum Storyboard 2 werden aus `input/fsh/Beispiele-crafted/aktin-beispiel-prae-storyboard2.fsh` erzeugt (SUSHI, Ordner `fsh-generated/resources`) und hierher kopiert. Maßgeblich ist die FSH-Datei.

### Testfall `minimal`

Die QuestionnaireResponse enthält 21 Items in fünf Gruppen: Strukturdaten, Patientendaten, Erstbefund, Medikamentöse Therapie und Abschlussbefund. Das erwartete Dokument enthält zehn Ressourcen.

| Eingabe | Erwartete Ressource | Prüft |
|---|---|---|
| Status `in-progress`, `authored` 19:18 Uhr | Composition mit dem Status `preliminary`, Datum 19:18 Uhr, zwei Abschnitte | Dokumentkopf, Abschnitte nur mit Inhalt |
| Geschlecht `02`, Geburtsdatum 12.09.1943 | Patient mit `gender` `female` und `birthDate` | Person, Übersetzung über die ConceptMap |
| Einsatznummer `2024-0116-R-0457` | Encounter mit der Einsatznummer als Kennung, Verweise auf Person, Standort und Notfallepisode | Einsatz |
| Projekt-ID `RW-0815-03` | Organization mit der Projekt-ID, Autor der Composition | Standort |
| Einsatznummer `2024-0116-R-0457` | EpisodeOfCare mit der Einsatznummer | Notfallepisode |
| Bewusstseinslage im Erstbefund `03`, Zeitpunkt 18:49 Uhr | Observation mit `valueCodeableConcept` SNOMED CT 300202002 und dem Code `03`, Kategorie `erstbefund`, `effectiveDateTime` 18:49 Uhr | regulärer Wert, Übersetzung über die ConceptMap |
| Bewusstseinslage im Abschlussbefund `99`, Zeitpunkt 19:16 Uhr | Observation ohne Wert, `dataAbsentReason` `unknown`, Kategorie `abschlussbefund` | Sonderwert |
| Medikamentengabe `1001iv` mit Dosis „0,1 mg“ | MedicationAdministration mit Fentanyl (SNOMED CT und ATC), Applikationsweg intravenös, `dosage.text` „0,1 mg“ | Zerlegung des kombinierten Codes, Dosis aus derselben Gruppe |
| Medikamentengabe `1097xx` ohne Dosis | MedicationStatement, kein Applikationsweg | Vorbehandlung statt Gabe |
| Infusionsgabe `3002iv` mit Menge „500 ml“ | MedicationAdministration mit Vollelektrolytlösung, `dosage.text` „500 ml“ | zweite Untergruppe, Menge nicht bei der Fentanyl-Gabe |

Die beiden Observations stehen im Abschnitt Befunde, die drei Ressourcen zur Medikation im Abschnitt Medikation. Alle fünf verweisen mit `subject` auf die Person und mit `encounter` beziehungsweise `context` auf den Einsatz.

Das erwartete Dokument ist unabhängig von einer Mapping-Engine aus den Regeln der drei Skripte abgeleitet. Es ist damit eine eigenständige Vorgabe für den Vergleich.

Der Ordner `minimal/` enthält alles, was eine Engine für diesen Testfall braucht.

| Unterordner | Inhalt | Herkunft |
|---|---|---|
| `input/` | QuestionnaireResponse als JSON und XML | für den Test geschrieben |
| `maps/` | das Hauptskript und die beiden Module als FML-Skripte | Kopie aus `input/maps` |
| `conceptmaps/` | `aktin-cm-prae-geschlecht`, `aktin-cm-prae-bewusstseinslage`, `aktin-cm-medikamente-wirkstoff`, `aktin-cm-medikamente-atc`, `aktin-cm-medikamente-applikationsweg`, als JSON | aus den FSH-Dateien erzeugt |
| `expected/` | das erwartete Dokument als JSON | aus den Regeln der Skripte abgeleitet |

Die Dateien in `maps/` und `conceptmaps/` sind Kopien vom 14.12.2026. Maßgeblich bleiben `input/maps` und die FSH-Dateien unter `input/fsh`. Nach einer Änderung dort sind die Kopien neu zu ziehen. Die drei StructureMaps als JSON und XML erzeugt der IG Publisher aus den FML-Skripten. Sie stehen im gebauten Leitfaden.

Die Zielstrukturen (Bundle, Composition, Patient, Encounter, Organization, EpisodeOfCare, Observation, MedicationAdministration, MedicationStatement) stammen aus FHIR R4 und liegen nicht bei.
