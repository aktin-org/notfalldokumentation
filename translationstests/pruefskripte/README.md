# Prüfskripte für die FML-Module

Die Skripte führen das Hauptskript `aktin-sm-prae-episodenzusammenfassung` mit der `fml-runtime` aus und prüfen das Ergebnis. Sie brauchen Python 3.10 oder neuer und Java 21. Das Jar der Runtime liegt lokal unter `tools/fml-runtime/` und ist nicht im Repository.

Die Skripte liegen hier als Kopie, damit der Leitfaden sie sieht. Die gepflegte Fassung liegt in `fml3t/tests/aktin-minimal/` (nur `aktin_hauptskript_tests.py` und `docnorm.py`; die übrigen Skripte werden hier gepflegt).

Die `linkId` des Questionnaire ist der Feldname der Spezifikation (zum Beispiel `ValiditaetAlter`). `linkids.py` liest die Zuordnung Nummer zu Feldname aus `translationstests/linkid-feldnamen.json`; die Skripte rufen `lid(5053)` und bekommen den Feldnamen. Ein unbekannter Nummer-Eintrag bricht mit `KeyError` ab.

## Aufruf

Der Ordner mit den ConceptMaps lässt sich aus dem Paket gewinnen: `mkdir cms && tar -xzf output/package.tgz -C cms --wildcards 'package/ConceptMap-*.json' --strip-components=1`. Alle Aufrufe gelten für das Wurzelverzeichnis des Repos.

Gesamtlauf mit Fehler- und Randfällen, Abschnitten, Storyboard 2 und Prüfungen gegen das Paket:

```bash
python3 translationstests/pruefskripte/aktin_hauptskript_tests.py \
  --base translationstests --maps input/maps --package output/package.tgz \
  --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Befunde und Verdachtsdiagnosen (alle Codes der zehn Befundfelder aus den ConceptMaps des Pakets, Sonderwerte, `bodySite`, Codes ohne Ziel, Freitext, Symptombeginn):

```bash
python3 translationstests/pruefskripte/module_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Modul Vitalparameter, erste Hälfte der Welle 1 (Sonderwerte, Zeitpunkte, Profile, Verweise); das Modul liegt seit I-005 in `input/maps`, daher mit `--eintraege 16`:

```bash
python3 translationstests/pruefskripte/vitalparameter_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar --eintraege 16
```

Zweite Hälfte der Welle 1 (Alter mit Angabe gesichert oder geschätzt, Blutzucker erster und letzter Wert, etCO₂, Rekapillarisierungszeit, SpO₂ bei Raumluft, Schmerz tolerabel, qSOFA, NEWS2; Storyboard 2 gegen das erwartete Bundle, Sonderwerte, Einheiten, Zeitbezug, Abschnittsbedingung):

```bash
python3 translationstests/pruefskripte/welle1b_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Modul Medikation (Dosis und Menge in ml, mg, g und µg mit Komma und Punkt, nicht lesbare Angaben, fehlende Angaben, Einsatzzeitraum, mehrere Gaben, Vorbehandlung, Code 999999):

```bash
python3 translationstests/pruefskripte/medikation_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
python3 translationstests/pruefskripte/schweregrad_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Name der Person (Nachname, Vorname, `use` je nach Pseudonym-Kennzeichen, Sonderzeichen):

```bash
python3 translationstests/pruefskripte/person_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Versichertennummer (nur eine Nummer der GKV wird zur Kennung; Meldung über `log` im Bericht, ohne Nummer):

```bash
python3 translationstests/pruefskripte/kvnr_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Glasgow Coma Scale mit Komponenten und Pupillen (Erstbefund; Fälle zu Augenöffnen, verbaler Reaktion und Motorik mit Sonderwerten, die Fälle a bis c zu den Pupillen, Angabe für beide Augen gegen Feld je Seite, Abschnitt Befunde ohne Einträge):

```bash
python3 translationstests/pruefskripte/welle1c_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Anzeigenamen (Warnung `DISPLAY_MISMATCH`, wenn der Anzeigename einer Antwort vom Anzeigenamen des CodeSystems abweicht; setzt eine Runtime mit `DisplayCheck` voraus, die CodeSystems werden aus dem Paket entnommen und als `--resources` übergeben):

```bash
python3 translationstests/pruefskripte/anzeigename_tests.py --base translationstests --maps input/maps --conceptmaps cms --package output/package.tgz --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Stufe der Meldungen aus `log` (Präfix `WARNUNG:` ergibt eine Warnung im Bericht, setzt eine Runtime mit der Änderung aus A-009b voraus):

```bash
python3 translationstests/pruefskripte/log_warnung_tests.py --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Das Hauptskript erkennt am Gruppennamen `HinweisLeeresDokument`, ob die Maps den Abschnitt Hinweise bei leerem Dokument und die Warnung zur fehlenden Projekt-ID enthalten (VI-43, VI-44). Ohne die Gruppe steht L-01 (leere Antwort ohne Hinweis) als bekannte Abweichung da, mit der Gruppe als Prüfung.

Prüfung der Skripte auf eine Eigenart der Engine: In einer `where`-Bedingung gilt ein Name zuerst als Variable des umschließenden Blocks und erst danach als Kind des Quellelements. Das Skript sucht solche Stellen und endet mit Exit 1, wenn es eine findet (B-69):

```bash
python3 translationstests/pruefskripte/fml_variablen_pruefung.py input/maps
```

Die Prüfung der Meldungen im Bericht (`SCRIPT_LOG`) setzt die Runtime nach VA-36 voraus (Jar ab 15.12.2026). Mit einem älteren Jar bestehen die Prüfungen zu den Meldungen nicht. Mit `--extra-cp <Ordner>` lässt sich ein Ordner geänderter Klassen vor das Jar stellen.

Stand der Läufe am 23.12.2026 nach A-011 (Java 21, Klassen der Runtime vom Neubau 16.12.2026, Paket vom 23.12. 15:03 Uhr, Maps aus `input/maps`): Hauptskript 96 bestanden, 0 Fehler, keine Abweichung; Module (Befunde, Verdachtsdiagnosen) 82/0; Schweregrad 9/0; Vitalparameter 44/0; zweite Hälfte der Welle 1 50/0; Glasgow Coma Scale und Pupillen 59/0; Medikation 49/0; Trauma 13/0; Anzeigenamen 13/0; Stufe der Meldungen 6/0; Name der Person 12/0; Versichertennummer alle bestanden. Der Validator meldet für elf erzeugte Bundles 0 Fehler (ohne Terminologieserver). Außer `trauma_tests.py` und `anzeigename_tests.py` laden die Skripte keine CodeSystems, die Prüfung der Anzeigenamen ist in ihnen aus. `kvnr_tests.py` und `vitalparameter_tests.py` kennen die Option `--work` nicht.

Testpaar zum Beispiel Trauma (VI-45): `QuestionnaireResponse-aktin-beispiel-prae-trauma-qr` wird aus dem Paket gelesen (`examples/`), das Hauptskript setzt sie in ein Bundle mit 30 Ressourcen um. F-01 vergleicht mit `translationstests/trauma/expected/Bundle-trauma-runtime.json` und zeigt Änderungen an. Das gespeicherte Ergebnis stammt von der Runtime, es ist kein unabhängig erstelltes Bundle. F-02 bis F-09 prüfen Werte, die aus der Antwort folgen (Schmerz, Atmung, Hautbefund, psychischer Zustand, Herzaktion, Dosis „7,5 mg“). Nach einer Änderung am Beispiel schreibt `--update` das Ergebnis neu.
```bash
python3 translationstests/pruefskripte/trauma_tests.py --base translationstests --maps input/maps --conceptmaps cms --package output/package.tgz --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

## Ergebnis

`PASS` ist bestanden, `FAIL` ein Fehler, `ABW` eine bekannte Abweichung, die ausdrücklich geprüft wird (das Verhalten ist heute so, aber nicht gewollt). `BEFUND` ist eine Feststellung ohne Prüfung. `docnorm.py` vergleicht Dokumente ohne Kennungen und mit strukturellem Vergleich der Verweise. Mit `lenient=True` gelten Codings und Kategorien als Mengen, und der Text der Abschnitte bleibt außer Betracht. Die Kategorien eines Befund-Profils sind offene Slices ohne Reihenfolge und werden immer als Menge verglichen.

**Profilvalidierung.** `validate_bundles.sh` ruft den HL7-Validator (7.0.10) mit `-tx n/a` gegen `output/package.tgz` auf und meldet je Bundle die Zahl der Fehler und Warnungen (Exit 0 nur ohne Fehler). Codes sind dabei nicht geprüft. Die Pakete des Validators liegen im Ordner `<fhir-home>/.fhir/packages` (entpackte `packages.zip` im Wurzelverzeichnis des Repos):
```bash
bash translationstests/pruefskripte/validate_bundles.sh <validator_cli.jar> <fhir-home> output/package.tgz <ausgabeordner> bundle1.json bundle2.json
```
