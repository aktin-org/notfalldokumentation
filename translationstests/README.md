# Tests der FML-Transformationen

Dieser Ordner nimmt die Testfälle für die Module der FHIR Mapping Language (FML) auf. Die Module selbst liegen in `input/maps/`, die ConceptMaps in `input/fsh/Mappings-crafted/` und `input/fsh/praeklinik-crafted/`.

Stand: Es gibt ein erstes Paar zum Storyboard 2, siehe unten. Die Module `aktin-sm-prae-medikation` und `aktin-sm-prae-bewusstseinslage` sind Entwürfe und wurden noch von keiner Mapping-Engine ausgeführt.

## Ablauf einer Transformation

Eine Transformation überführt die Antworten einer QuestionnaireResponse in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“. Sie läuft in fünf Schritten ab.

1. **Quelle.** Ausgangspunkt ist eine QuestionnaireResponse zum Questionnaire „Erfassung Notfalleinsatzprotokoll“. Jede Antwort ist über die `linkId` ihrem Datenelement zugeordnet. Zusammengehörige Angaben stehen in einer wiederholbaren Gruppe, zum Beispiel Medikament und Dosis in „Einzelne Medikamentengabe“.
2. **FML-Modul.** Das Modul liest die Gruppen und Antworten und legt je Sachverhalt eine Zielressource an. Regeln entscheiden über den Ressourcentyp. Bei der Medikation wird aus einer Gabe im Einsatz eine MedicationAdministration, aus einer Vorbehandlung (Code mit der Endung `xx`) ein MedicationStatement.
3. **ConceptMaps.** Codes der Spezifikation übersetzt das Modul mit `translate()`. Ein Aufruf liefert ein Ziel, deshalb gibt es je Zielsystem eine eigene ConceptMap. Der ursprüngliche Code bleibt als weiteres Coding erhalten.
4. **Sonderwerte.** Werte wie -1, 99 oder 999 sind keine Messwerte. Das Modul beziehungsweise die ConceptMap setzt sie in `dataAbsentReason` um: „nicht untersucht“ und „nicht gemessen“ werden zu `not-performed`, „nicht beurteilbar“ und „nicht messbar“ zu `unknown`.
5. **Ziel und Prüfung.** Ergebnis ist ein Bundle mit Ressourcen nach den Profilen `aktin-pr-prae-…` und den wiederverwendeten Profilen der Notaufnahme. Das Bundle wird gegen diese Profile validiert.

```
QuestionnaireResponse
        │  linkId, wiederholbare Gruppen
        ▼
FML-Modul (input/maps/*.map)  ──translate()──►  ConceptMaps
        │                                       Code der Spezifikation → SNOMED CT, ATC, LOINC
        │                                       Sonderwert → dataAbsentReason
        ▼
Bundle mit FHIR-Ressourcen  ──►  Validierung gegen die Profile  ──►  AKTIN Akte
```

## ConceptMaps im Überblick

| Aufgabe | ConceptMap | Ziel |
|---|---|---|
| Medikament, Wirkstoff | `aktin-cm-medikamente-wirkstoff` | SNOMED CT |
| Medikament, Wirkstoffklasse | `aktin-cm-medikamente-atc` | ATC |
| Medikament, Applikationsweg | `aktin-cm-medikamente-applikationsweg` | SNOMED CT |
| Kodierte Befunde | `aktin-cm-prae-…` | SNOMED CT, in einer zweiten Gruppe `data-absent-reason` |
| Glasgow Coma Scale | `aktin-cm-prae-gcs-…` | LOINC-Antwortcodes |

Beispiel: Der Code `1001iv` wird über die erste ConceptMap zu Fentanyl, über die zweite zum ATC-Code und über die dritte zum intravenösen Applikationsweg.

## Aufbau der Testfälle

Vorgesehen ist ein Ordner je Modul, benannt wie das Modul.

```
translationstests/
  aktin-sm-prae-medikation/
    input/      QuestionnaireResponse-<fall>.json
    expected/   Bundle-<fall>.json
```

Jeder Testfall besteht aus einer QuestionnaireResponse und dem erwarteten Bundle. Der Dateiname nennt den Fall. Ein Test gilt als bestanden, wenn das erzeugte Bundle dem erwarteten entspricht und gegen die Profile valide ist. Technische Kennungen wie `id` und `fullUrl` bleiben beim Vergleich außer Betracht.

Für das Modul zur Medikation bieten sich diese Fälle an:

- eine Gabe mit Applikationsweg und Dosis, zum Beispiel `1001iv`
- eine Vorbehandlung mit einem Code der Endung `xx`
- mehrere Gaben in einem Einsatz, jede mit eigener Dosis
- eine Infusion mit Menge
- ein Code, zu dem eine ConceptMap kein Ziel enthält

## Ausführung

Die Mapping-Engine ist noch nicht festgelegt. In Frage kommen der HL7 FHIR Validator mit der Option `-transform` und Matchbox. Beide brauchen das gebaute Paket des Leitfadens (`output/package.tgz`), weil es die StructureMaps und ConceptMaps enthält. Der genaue Aufruf wird hier ergänzt, sobald das erste Modul mit einer Engine gelaufen ist.

## Vorhandene Testfälle

| Ordner | Eingabe | Erwartet | Hinweis |
|---|---|---|---|
| `aktin-sm-prae-episodenzusammenfassung/` | `input/QuestionnaireResponse-storyboard2.json` | `expected/Bundle-storyboard2.json` | Rettungsdienst-Beispiel zum Storyboard 2 (Urosepsis) mit angenommenen Werten. Die QuestionnaireResponse ist ein Auszug mit dem Status `in-progress`. Das erwartete Bundle ist das vollständige Dokument und damit das Ziel des Hauptskripts, das noch aussteht. |

Die beiden Dateien werden aus `input/fsh/Beispiele-crafted/aktin-beispiel-prae-storyboard2.fsh` erzeugt (SUSHI, Ordner `fsh-generated/resources`) und hierher kopiert. Maßgeblich ist die FSH-Datei.
