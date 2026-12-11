# AKTIN Notfalldokumentation

FHIR-Implementierungsleitfaden für die Dokumentation in der Notfallmedizin, herausgegeben vom AKTIN e.V. (Aktionsbündnis zur Verbesserung der Kommunikations- und Informationstechnologie in der Intensiv- und Notfallmedizin).

- [Infos zu AKTIN](https://aktin.org)
- [Impressum](IMPRESSUM.md)
- [Autoren und Kontributoren](AUKON.md)

## Inhalt

Der Leitfaden **AKTIN Notfalldokumentation 2.0.0** beschreibt die AKTIN Akte „Notfalldokumentation“ auf der Grundlage von HL7 FHIR R4 und ISiK. Er umfasst zwei Szenarien entlang der Rettungskette:

| Szenario | Transaktionen | Datensatz |
|---|---|---|
| Notaufnahme | Notaufnahmeregister Transitionsversion 2026 | Notfalldokumentation 2025 |
| Präklinische Notfalldokumentation | Erfassung Notfalleinsatzprotokoll, MIND-Export | DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1, Version 7.1.2 (7.1 R2) |

Beide Datensätze sind in ART-DECOR modelliert und werden vorerst getrennt geführt. Die Zusammenführung ist für die Notfalldokumentation 2030 vorgesehen.

Die Spezifikationen auf der Grundlage der Clinical Document Architecture (CDA) und die veröffentlichten Fassungen der Datensätze stehen auf der [AKTIN publications website](https://aktin.art-decor.pub).

## Build-Seiten

Der Arbeitsstand wird bei jedem Push mit GitHub Actions gebaut (`.github/workflows/ig-build.yml`) und auf GitHub Pages abgelegt. Diese Seiten zeigen Entwürfe und sind keine Veröffentlichung.

| Stand | Adresse |
|---|---|
| Branch `main` | <https://aktin-org.github.io/notfalldokumentation/> |
| Prüfbericht zu `main` | <https://aktin-org.github.io/notfalldokumentation/qa.html> |
| Andere Branches | `https://aktin-org.github.io/notfalldokumentation/branches/<branch>/` |
| Branch `praeklinik-profiles-and-mapping` | <https://aktin-org.github.io/notfalldokumentation/branches/praeklinik-profiles-and-mapping/> |

Die veröffentlichten Fassungen stehen weiterhin auf der [AKTIN publications website](https://aktin.art-decor.pub).

Im Repository steht in `sushi-config.yaml` immer `releaseLabel: ci-build`. Für eine Veröffentlichung wird ein Git-Tag der Form `<version>-<etikett>` gesetzt, zum Beispiel `2.0.0-ballot`. Der Workflow baut diesen Stand mit dem Etikett aus dem Tag und hängt `full-ig.zip` und `package.tgz` an ein GitHub-Release. Zulässige Etiketten sind `ballot`, `trial-use`, `release`, `update`, `draft` und `qa-preview`.

## Aufbau des Repositories

| Pfad | Inhalt |
|---|---|
| `sushi-config.yaml` | Konfiguration des Leitfadens: Version, Abhängigkeiten, Seiten, Menü |
| `input/fsh/` | Alle FHIR-Artefakte als FHIR Shorthand (FSH), nach Themen in Ordnern |
| `input/fsh/TerminologieNA/` | Code Systems und Value Sets des Szenarios Notaufnahme |
| `input/fsh/Terminologie71/` | Code Systems und Value Sets des Datensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 |
| `input/fsh/Mappings-crafted/` | ConceptMaps |
| `input/fsh/praeklinik-crafted/` | Profile, ConceptMaps und Terminologien der Priorität 1 für das Szenario Präklinik |
| `input/maps/` | Module der FHIR Mapping Language (FML) |
| `translationstests/` | Testfälle für die FML-Transformationen, Ablauf siehe [README](translationstests/README.md) |
| `.github/workflows/` | Build mit GitHub Actions |
| `input/fsh/Questionnaires-generated/` | Questionnaires: Registermeldungen und Erfassung Notfalleinsatzprotokoll |
| `input/pagecontent/` | Seiten des Leitfadens als Markdown |
| `input/includes/` | Lesesichten der ART-DECOR-Transaktionen und weitere Bausteine der Seiten |
| `input/images/` | Abbildungen |
| `input/_archive/` | Abgelöste Artefakte, werden nicht verarbeitet |
| `aktinartdecorfhirtemplate/` | Template für den IG Publisher |

Die Artefakte liegen ausschließlich als FSH vor. Einen Ordner `input/resources` mit JSON-Ressourcen gibt es nicht mehr.

## Leitfaden bauen

Voraussetzungen: Java 17 oder neuer, [SUSHI](https://fshschool.org/docs/sushi/installation/) und Jekyll.

```bash
./_updatePublisher.sh   # lädt den IG Publisher nach input-cache/
./_genonce.sh           # führt SUSHI und den IG Publisher aus
```

Das Ergebnis liegt im Ordner `output/`, Einstieg ist `output/index.html`. Der Prüfbericht steht in `output/qa.html`. Unter Windows gibt es die entsprechenden `.bat`-Skripte.

Nur die FSH-Quellen prüfen:

```bash
sushi build .
```

## Lizenz und Rechte

Der Leitfaden steht unter [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Davon ausgenommen sind Inhalte Dritter:

- Die Rechte am Datensatz DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 liegen bei der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI).
- Der Leitfaden verwendet Inhalte aus SNOMED CT, LOINC und weiteren Terminologien mit eigenen Lizenzbedingungen.

## Mitwirken

Rückmeldungen und Fehlerberichte nehmen wir als [Issue in diesem Repository](https://github.com/aktin-org/notfalldokumentation/issues) entgegen.
