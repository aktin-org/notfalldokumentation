# Prüfskripte für die FML-Module

Die Skripte führen das Hauptskript `aktin-sm-prae-episodenzusammenfassung` mit der `fml-runtime` aus und prüfen das Ergebnis. Sie brauchen Python 3.10 oder neuer und Java 21. Das Jar der Runtime liegt lokal unter `tools/fml-runtime/` und ist nicht im Repository.

Die Skripte liegen hier als Kopie, damit der Leitfaden sie sieht. Die gepflegte Fassung liegt in `fml3t/tests/aktin-minimal/` (nur `aktin_hauptskript_tests.py` und `docnorm.py`; die übrigen Skripte werden hier gepflegt).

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

Modul Vitalparameter, erste Hälfte der Welle 1 (Sonderwerte, Zeitpunkte, Profile, Verweise). Mit der zweiten Hälfte im Modul (Vorschlag in `translationstests/vorschlaege-amal/`) zusätzlich `--eintraege 16`:

```bash
python3 translationstests/pruefskripte/vitalparameter_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Zweite Hälfte der Welle 1 (Alter, Blutzucker erster und letzter Wert, etCO₂, Rekapillarisierungszeit, SpO₂ bei Raumluft, Schmerz tolerabel, qSOFA, NEWS2; Storyboard 2 gegen das erwartete Bundle, Sonderwerte, Einheiten, Zeitbezug, Abschnittsbedingung). Der Test setzt das Modul des Vorschlags voraus:

```bash
python3 translationstests/pruefskripte/welle1b_tests.py --base translationstests --maps translationstests/vorschlaege-amal --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Der Ordner nach `--maps` muss alle Maps enthalten. Für den Vorschlag also zuerst `input/maps` in einen Arbeitsordner kopieren und die Datei des Moduls Vitalparameter durch die aus `vorschlaege-amal` ersetzen.

Versichertennummer (nur eine Nummer der GKV wird zur Kennung; Meldung über `log` im Bericht, ohne Nummer):

```bash
python3 translationstests/pruefskripte/kvnr_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Die Prüfung der Meldungen im Bericht (`SCRIPT_LOG`) setzt die Runtime nach VA-36 voraus. Ein älteres Jar besteht die vier Prüfungen zur Meldung nicht. Mit einem Ordner geänderter Klassen vor dem Jar lässt sich das vor dem Neubau prüfen: `--extra-cp <Ordner>` (bei allen Skripten außer `vitalparameter_tests.py`).

## Ergebnis

`PASS` ist bestanden, `FAIL` ein Fehler, `ABW` eine bekannte Abweichung, die ausdrücklich geprüft wird (das Verhalten ist heute so, aber nicht gewollt). `BEFUND` ist eine Feststellung ohne Prüfung. `docnorm.py` vergleicht Dokumente ohne Kennungen und mit strukturellem Vergleich der Verweise. Mit `lenient=True` gelten Codings und Kategorien als Mengen, und der Text der Abschnitte bleibt außer Betracht. Die Kategorien eines Befund-Profils sind offene Slices ohne Reihenfolge und werden immer als Menge verglichen.
