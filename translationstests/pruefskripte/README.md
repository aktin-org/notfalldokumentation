# Prüfskripte für die FML-Module

Die Skripte führen das Hauptskript `aktin-sm-prae-episodenzusammenfassung` mit der `fml-runtime` aus und prüfen das Ergebnis. Sie brauchen Python 3.10 oder neuer und Java 21. Das Jar der Runtime liegt lokal unter `tools/fml-runtime/` und ist nicht im Repository.

Die Skripte liegen hier als Kopie, damit der Leitfaden sie sieht. Die gepflegte Fassung liegt in `fml3t/tests/aktin-minimal/`.

## Aufruf

Gesamtlauf mit Fehler- und Randfällen, Abschnitten, Storyboard 2 und Prüfungen gegen das Paket:

```bash
python3 aktin_hauptskript_tests.py \
  --base translationstests \
  --maps input/maps \
  --package output/package.tgz \
  --conceptmaps <Ordner mit ConceptMap-*.json> \
  --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Der Ordner mit den ConceptMaps lässt sich aus dem Paket gewinnen: `mkdir cms && tar -xzf output/package.tgz -C cms --wildcards 'package/ConceptMap-*.json' --strip-components=1`.

Modul Vitalparameter (Sonderwerte, Zeitpunkte, Profile, Verweise):

```bash
python3 vitalparameter_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

Versichertennummer (nur eine Nummer der GKV wird zur Kennung):

```bash
python3 kvnr_tests.py --base translationstests --maps input/maps --conceptmaps cms --jar tools/fml-runtime/fml-runtime-0.1.0.jar
```

## Ergebnis

`PASS` ist bestanden, `FAIL` ein Fehler, `ABW` eine bekannte Abweichung, die ausdrücklich geprüft wird (das Verhalten ist heute so, aber nicht gewollt). `BEFUND` ist eine Feststellung ohne Prüfung. `docnorm.py` vergleicht Dokumente ohne Kennungen und mit strukturellem Vergleich der Verweise. Mit `lenient=True` gelten Codings und Kategorien als Mengen, und der Text der Abschnitte bleibt außer Betracht.
