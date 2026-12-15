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
```

Name der Person (Nachname, Vorname, `use` je nach Pseudonym-Kennzeichen, Sonderzeichen):

```bash
python3 translationstests/pruefskripte/person_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Versichertennummer (nur eine Nummer der GKV wird zur Kennung; Meldung über `log` im Bericht, ohne Nummer):

```bash
python3 translationstests/pruefskripte/kvnr_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Die Prüfung der Meldungen im Bericht (`SCRIPT_LOG`) setzt die Runtime nach VA-36 voraus (Jar ab 15.12.2026). Mit einem älteren Jar bestehen die Prüfungen zu den Meldungen nicht. Mit `--extra-cp <Ordner>` lässt sich ein Ordner geänderter Klassen vor das Jar stellen.

Stand der Läufe am 15.12.2026 (Java 21, Jar vom 15.12., Paket vom 15.12. 08:40 Uhr): Hauptskript 87 bestanden, 0 Fehler, 3 bekannte Abweichungen; Module (Befunde) 82/0; Vitalparameter 44/0; zweite Hälfte der Welle 1 50/0; Medikation 32/0 mit 4 bekannten Abweichungen; Name der Person 12/12; Versichertennummer 12/12.

## Ergebnis

`PASS` ist bestanden, `FAIL` ein Fehler, `ABW` eine bekannte Abweichung, die ausdrücklich geprüft wird (das Verhalten ist heute so, aber nicht gewollt). `BEFUND` ist eine Feststellung ohne Prüfung. `docnorm.py` vergleicht Dokumente ohne Kennungen und mit strukturellem Vergleich der Verweise. Mit `lenient=True` gelten Codings und Kategorien als Mengen, und der Text der Abschnitte bleibt außer Betracht. Die Kategorien eines Befund-Profils sind offene Slices ohne Reihenfolge und werden immer als Menge verglichen.
