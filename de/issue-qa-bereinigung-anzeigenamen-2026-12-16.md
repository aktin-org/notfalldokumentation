# QA-Bereinigung: Fehler im Publisher-Bericht, Anzeigenamen in Value Sets, Unfallart in SNOMED CT

Dieses Issue fasst die Änderungen vom 16.12.2026 nach dem Issue „Eindeutige Titel, Korrekturen an der Spezifikation, Sammlung für die Sektion, Befunde aus den FML-Tests“ zusammen.

## Stand der Prüfung

- IG Publisher, Lauf von 11:10 Uhr auf dem Stand des vorigen Issues: 41 Fehler statt 150. Keine Meldung zu doppelten Titeln mehr. Die sechs StructureMaps, die Beispiele zu Storyboard 2 und die vier Pupillenprofile sind ohne Fehler.
- SUSHI auf dem Stand dieses Issues: 0 Fehler.
- Der IG Publisher hat den Stand dieses Issues noch nicht gelesen.

## 1. Fehler aus dem Publisher-Bericht

| Fehlergruppe | Anzahl | Korrektur |
|---|---|---|
| Property-URI an Code Systems der Notaufnahme | 25 | Die URI nennt die Eigenschaft: `http://hl7.org/fhir/concept-properties#status` und `#effectiveDate`. Vorher trugen beide dieselbe URI. |
| Nicht auflösbare Verweise auf der Mapping-Seite des logischen Modells der Transitionsversion | 5 | Vier Vitalparameter-Profile und das Kostenträger-Profil nennen das Zielelement mit einem Kurztext. Es bekommt damit eine Sprungmarke auf der Profilseite. |
| Falscher Anzeigename an vier Profilen der Dokumentationsinformationen | 4 | Die Profile trugen die Definition des Codes als Anzeigenamen. Jetzt steht der Anzeigename des Code Systems. |
| Verweis auf eine fehlende Patientenressource im Einzelbeispiel zur CT | 1 | Das Beispiel nennt die Person als Text. |
| Version des Subscriptions-Backport | 1 | Die direkte Abhängigkeit ist auskommentiert. Kein Artefakt nutzt das Paket, ISiK bringt es mit. |
| Zwei ungültige ICD-Codes im Value Set Unfallart Traumaregister | 2 | siehe Abschnitt 3 |

## 2. Anzeigenamen in den Value Sets

- **Befund:** Seit der Umstellung des Leitfadens auf Deutsch zeigen die Seiten der Value Sets keine Anzeigenamen mehr. Der Publisher verlangt Namen in der Sprache `de`. 115 von 125 Code Systems trugen keine Sprachangabe.
- **Korrektur:** Alle 125 Code Systems tragen `language: de-DE`.
- **Versuch für Codes aus SNOMED CT und LOINC:** Für sie gibt es keine deutschen Namen. Eine neue Datei `input/_resources/exp-params.json` verlangt Anzeigenamen deutsch und ersatzweise englisch (`displayLanguage` = `de,en;q=0.8,*;q=0.1`). `sushi-config.yaml` bindet sie über `path-expansion-params` ein. Die Wirkung ist nicht belegt. Bricht der Build daran ab oder ändert sich nichts, ist die Zeile in `sushi-config.yaml` auszukommentieren.

## 3. Unfallart Traumaregister

Die Codes V29.91 und V29.99 stammen aus der US-Fassung ICD-10-CM und sind in der ICD-10 der WHO nicht gültig. Sie sind durch Ereignisse aus SNOMED CT ersetzt. Das Value Set führte bereits zwei Ereignisse derselben Art.

| Wert des Datensatzes | Bisher | Jetzt |
|---|---|---|
| Verkehr – unterstütztes Fahrrad | V29.91 | 1395876000 Electric bicycle accident (event) |
| Verkehr – Motorradfahrer/-sozius | V29.99 | 297186008 Motorcycle accident (event) |

Geändert sind das Value Set, die Lesesicht der Transitionsversion und das ART-DECOR-Projekt AKTIN.

## 4. Bilder

- Die Karte der angeschlossenen Notaufnahmen ist `aktin-karte.png`. Die Bildunterschrift nennt die Anzahl je Stadt.
- Vier nicht mehr verwendete Bilder sind aus `input/images` entfernt: `AkteMedicationQQ.png`, `AkteServiceRequestQQ.png`, `Aktinakte.png`, `Aktinkarte.png`.

## Offen

- [ ] IG Publisher ausführen. Erwartet: etwa 10 Fehler. Zu prüfen: Anzeigenamen auf den Seiten der Value Sets, der Versuch mit `path-expansion-params`, die auskommentierte Abhängigkeit.
- [ ] Klären, ob das CDA der Transitionsversion das Value Set Unfallart Traumaregister nutzt. Dann betrifft der Tausch der beiden Codes auch das CDA.
- [ ] `aktin-vs-aufenthaltsorte`: postkoordinierter SNOMED-Ausdruck als Code.
- [ ] `aktin-vs-discharge-disposition` und `aktin-vs-fahrzeug-des-verunfallten`: OTH im NullFlavor gilt als nicht gültig. Nach dem nächsten Lauf erneut ansehen.
- [ ] `aktin-qq-nokeda`: Gruppe „Blutungskontrolle“ ohne Unterelemente (Regel que-1).
- [ ] Bewusst unverändert: SNOMED-Code 4251000202104 zum Herzrhythmus und der Medientyp `application/fhir+json`.

## Geänderte Bereiche

- `input/fsh/Terminologie71/`, `input/fsh/TerminologieNA/`, `input/fsh/praeklinik-crafted/` (Sprachangabe an 115 Code Systems, Property-URIs an neun Code Systems, Value Set Unfallart Traumaregister)
- `input/fsh/Dokumentationsinformationen-generated/` (vier Profile)
- `input/fsh/Vitalparameter-generated/` (vier Profile)
- `input/fsh/Kostentrager-crafted/aktin-kostentrager.fsh`
- `input/fsh/Beispiele-crafted/aktin-beispiel-ct-kopf-nicht-durchgefuehrt.fsh`
- `input/includes/aktin-nar-transition-tree.include.html`
- `input/images/`
- `input/_resources/exp-params.json` (neu)
- `input/pagecontent/emergencydepartment.md`
- `sushi-config.yaml`, `DESIDERATA.md`
