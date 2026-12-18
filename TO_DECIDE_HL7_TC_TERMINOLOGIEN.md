# Anfragen an das Technische Komitee Terminologien von HL7 Deutschland

Stand: 18.12.2026. Grundlage ist der FHIR-Leitfaden „AKTIN Notfalldokumentation“ in der Version 2.0.0 (Kommentierungsverfahren Januar 2027) mit den Szenarien Notaufnahme (Transitionsversion) und Präklinische Notfalldokumentation (DIVI-Notfalleinsatzprotokoll / MIND 7.1).

Diese Sammlung nennt terminologische Fragen, die der Leitfaden nicht allein beantworten kann. Es geht um Anträge auf neue Konzepte, um Regeln für Versionen und Sprachen und um Verfahren, die über diesen Leitfaden hinaus gelten sollten. Fachliche Fragen an den Datensatz stehen in `TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md`, offene Punkte des Leitfadens in `DESIDERATA.md`, gesammelte Kandidaten für Codes in `TERMINOLOGY_MARKETPLACE.md`.

## Übersicht

| Nr. | Thema | Stand im Leitfaden | Anliegen an das TC |
|---|---|---|---|
| T-01 | Platzhalter für fehlende SNOMED-CT-Konzepte (NOTD-17) | sieben Platzhalter in Gebrauch | Antrag stellen, Weg klären |
| T-02 | Konzept 4251000202104 „Regular heart rhythm“ | Code verwendet, noch nicht veröffentlicht | Stand des Antrags, Termin der Veröffentlichung |
| T-03 | Nachkoordinierte Ausdrücke in ValueSets | ein Ausdruck, vom Validator abgelehnt | Empfehlung für den Umgang |
| T-04 | Angabe der SNOMED-CT-Ausgabe und -Version (NOTD-12) | keine Versionsangabe | Regel für Leitfäden in Deutschland |
| T-05 | Versionierung von Terminologien, ATC und ICD-10-GM | ATC mit Version „2026“, eigene Terminologien mit Datum | verbindliche Versionierungsstrategie |
| T-06 | Deutsche Anzeigenamen für SNOMED CT und LOINC | Designations im ValueSet, 72 Codes ohne deutschen Namen | Quelle für deutsche Bezeichnungen |
| T-07 | Ausnahmen von SNOMED CT als Referenzterminologie | LOINC-Antwortcodes bei Lichtreaktion, Pupillenform und Unfallursache | Bestätigung der Regeln, korrigiert am 18.12.2026 |
| T-08 | Verfahren für terminologische Rückmeldungen | ConceptMap der Verdachtsdiagnosen unter fachlichem Review | Verfahren für Review und Rückmeldung |
| T-09 | Fehlende Konzepte, die in der niederländischen Erweiterung vorhanden sind | nicht kodiert oder ohne Ziel | Sammelantrag an SNOMED International |

## T-01 Platzhalter für fehlende SNOMED-CT-Konzepte

**Befund.** Für einige Angaben der Notaufnahme gibt es in SNOMED CT kein vorkoordiniertes Konzept. Der Leitfaden führt dafür das CodeSystem `aktin-cs-snomed-postcoordinations` (OID 1.2.276.0.76.3.1.195.5.99). Jeder Platzhalter trägt den nachkoordinierten Ausdruck als Definition.

| Platzhalter | Bedeutung | Ausdruck | Verwendet in |
|---|---|---|---|
| SCTPOCC-1269489004 | MTS-Präsentationsdiagramm | `713011005:116680003=1269489004` | Profil Manchester Triage System, NoKeda |
| SCTPOCC-49499008 | MTS-Indikatoren ROT | `713011005:363702006=225334002,260870009=49499008` | Profil Manchester Triage System, NoKeda |
| SCTPOCC-25876001 | MTS-Indikatoren ORANGE | `713011005:363702006=225334002,260870009=25876001` | Profil Manchester Triage System, NoKeda |
| SCTPOCC-103391001 | MTS-Indikatoren GELB | `713011005:363702006=225334002,260870009=103391001` | Profil Manchester Triage System, NoKeda |
| SCTPOCC-394848005 | MTS-Indikatoren GRÜN | `713011005:363702006=225334002,260870009=394848005` | Profil Manchester Triage System, NoKeda |
| SCTPOCC-713012003 | ESI-Triagefaktoren | `713012003:116680003=1269489004` | Profil ESI-Triage |
| SCTPOCC-44301001 | Verdacht auf Suizid | `413350009:246090004=44301001,408729009=415684004` | nur noch in der CDA-Fassung des ValueSets Unfallursache |

Der Platzhalter SCTPOCC-52684005 „Verdacht auf Gewaltverbrechen“ ist im FHIR-Leitfaden seit dem 16.12.2026 durch den LOINC-Antwortcode LA14098-0 ersetzt.

**Fragen.**

1. Übernimmt das TC den Antrag auf neue Konzepte, oder benennt es die Stelle, die ihn beim BfArM als nationalem Release Center stellt?
2. Ist die internationale Ausgabe das Ziel oder eine deutsche Erweiterung? Der Leitfaden bevorzugt die internationale Ausgabe.
3. Sind die Ausdrücke als Grundlage für den Antrag tragfähig? Die Ausdrücke für das Präsentationsdiagramm und die ESI-Triagefaktoren definieren die Komponente über „Is a Chief complaint“, das ist zu prüfen.

## T-02 Konzept 4251000202104 „Regular heart rhythm“

**Befund.** Das ValueSet `aktin-vs-prae-herzrhythmus-sct` und die ConceptMap `aktin-cm-prae-herzrhythmus` der Präklinik verwenden 4251000202104. Das Konzept steht im Arbeitsstand von SNOMED International im Kernmodul. Die veröffentlichten Ausgaben vom 01.07.2026 und vom 01.12.2026 enthalten es nicht. Der Publisher meldet den Code als unbekannt. Der Leitfaden behält ihn bewusst (`DESIDERATA.md`, D-07).

**Geprüfte Alternative (18.12.2026).** Die niederländische Spezifikation „Acute Zorg“ verwendet 251150006 „Sinus rhythm“. Der Leitfaden übernimmt das nicht: Das Feld „Herzaktion rhythmisch“ fragt nach der Regelmäßigkeit, und ein regelmäßiger Rhythmus muss kein Sinusrhythmus sein. Es bleibt bei 4251000202104.

**Fragen.**

1. Über welchen Weg ist das Konzept beantragt worden, und ist dieser Weg auch für T-01 nutzbar?
2. Mit welcher Ausgabe ist die Veröffentlichung zu erwarten?

## T-03 Nachkoordinierte Ausdrücke in ValueSets

**Befund.** Das ValueSet `aktin-vs-aufenthaltsorte` enthält den Ausdruck `224886008:116682006=706643005` als Code. Der Validator lehnt ihn ab. Die Platzhalter aus T-01 umgehen das Problem mit einem eigenen CodeSystem, das aber nicht SNOMED CT ist.

**Frage.** Gibt es eine Empfehlung für Leitfäden in Deutschland, wie nachkoordinierte Ausdrücke in ValueSets und Instanzen zu führen sind, solange die Terminologieserver sie nicht auswerten?

## T-04 Angabe der SNOMED-CT-Ausgabe und -Version

**Befund.** Der Leitfaden gibt bei SNOMED-CT-Codes keine Version an. Für Codes der internationalen Ausgabe ist das unkritisch, da Konzepte in Folgeversionen erhalten bleiben. Für Codes aus einer nationalen Erweiterung und für inzwischen inaktive Konzepte reicht es nicht. Ein Beispiel für ein inaktives Konzept war 213769004 im Profil Unfallursache (NOTD-26), es ist inzwischen ersetzt.

**Frage.** Soll ein Leitfaden in Deutschland die Ausgabe nennen, auf die er sich bezieht, und `Coding.version` mit der Edition-URI bei Codes aus der deutschen Erweiterung verlangen?

## T-05 Versionierung von Terminologien

**Befund.** Die Medikation der Präklinik kodiert nach ATC in der Fassung des BfArM. Der Leitfaden setzt `Coding.version = "2026"`. Das BfArM veröffentlicht monatlich, eine verbindliche Kennung der Fassung für den Datenaustausch ist nicht festgelegt. Für ICD-10-GM gilt die Jahresversion. Die eigenen Terminologien des Leitfadens tragen das Datum ihrer Fassung als Version. Ändert sich ein ValueSet, das auch CDA nutzt, entsteht in ART-DECOR eine neue Version, und das CDA-Template bindet die alte statisch (`DESIDERATA.md`, D-05).

**Fragen.**

1. Welche Kennung der Fassung ist für ATC im Datenaustausch zu verwenden?
2. Unterstützt das TC eine Versionierungsstrategie für Terminologien, die zumindest für die Patientenversorgung verbindlich wird?

## T-06 Deutsche Anzeigenamen für SNOMED CT und LOINC

**Befund.** Der Leitfaden ist auf Deutsch (`de-DE`). Der Terminologieserver liefert für viele SNOMED-CT-Codes keinen deutschen Anzeigenamen, für LOINC zum Teil schon. Der Leitfaden trägt deshalb deutsche Designations in den ValueSets. Für 72 Codes fehlt eine deutsche Bezeichnung. Anzeigenamen von Codes der Dokumentinfrastruktur, etwa die LOINC-Codes der Abschnitte, bleiben bewusst englisch.

**Fragen.**

1. Gibt es eine abgestimmte Quelle für deutsche Bezeichnungen von SNOMED-CT-Konzepten, die Leitfäden nutzen sollen?
2. Ist die Regel „Infrastruktur-Codes englisch, fachliche Werte mit deutscher Designation“ im Sinne des TC?

## T-07 Ausnahmen von SNOMED CT als Referenzterminologie

**Befund.** SNOMED CT ist im Leitfaden die Referenzterminologie, LOINC ein optionales zweites Coding. Drei Ausnahmen sind entschieden:

1. Gibt ein übernommenes Elternprofil LOINC als primären Code vor, bleibt LOINC primär.
2. Hat SNOMED CT kein passendes Konzept und nutzt eine übernommene Vorgabe LOINC, gilt LOINC. Beispiele sind die Lichtreaktion der Pupillen nach der Medizininformatik-Initiative (SNOMED CT kennt keine Abstufung „prompt“ und „träge“) und die Unfallursache mit den Antwortcodes von LOINC 11375-3 „Injury intent“.
3. Übernimmt der Leitfaden eine Werteliste unverändert aus einem Vorbild, bleibt sie gebunden, auch wenn SNOMED CT passende Konzepte führt. Das betrifft die Pupillenform: Sie trägt die LOINC-Antwortcodes der MII, obwohl SNOMED CT 421356009 „Pupil round“ und 79017007 „Deformed pupil“ führt. CH EMS von HL7 Schweiz verwendet diese beiden Konzepte. Grund für die Übernahme ist die Vergleichbarkeit mit den Daten der Intensivmedizin.

**Korrektur (18.12.2026).** Bis zu diesem Datum stand die Pupillenform hier und im Leitfaden unter Ausnahme 2. Das traf nicht zu, weil SNOMED CT passende Konzepte hat.

**Fragen.**

1. Trägt das TC diese Regeln mit, oder gibt es eine Empfehlung, wann LOINC-Antwortcodes statt SNOMED CT zu verwenden sind?
2. Soll bei Ausnahme 3 SNOMED CT als zweites Coding neben dem LOINC-Antwortcode stehen?

## T-08 Verfahren für terminologische Rückmeldungen

**Befund.** Die ConceptMap `aktin-cm-prae-verdachtsdiagnosen` ordnet 142 von 146 Verdachtsdiagnosen des Notfalleinsatzprotokolls SNOMED CT zu. Sie ist unter fachlichem Review, die Transformation wendet sie noch nicht an. Weitere Zuordnungen des Leitfadens sind fachlich vorgeprüft und gehen in das Peer-Review des Kommentierungsverfahrens.

**Frage.** Gibt es ein Verfahren, mit dem terminologische Rückmeldungen aus Fachgesellschaften, Sektionen und dem Kommentierungsverfahren gesammelt, bewertet und eingearbeitet werden? Wenn nicht: Kann das TC ein solches Verfahren vorschlagen?

## T-09 Fehlende Konzepte, die in der niederländischen Erweiterung vorhanden sind

**Befund.** Bei der Auswertung der Spezifikation „Acute Zorg“ von Nictiz (Release 2.5.0-beta.2, Übergabe Rettungsdienst an Notaufnahme) fanden sich Konzepte, die der Leitfaden braucht, die aber nur in der niederländischen Erweiterung von SNOMED CT stehen (Namensraum 1000146). Der Leitfaden übernimmt keine Codes aus nationalen Erweiterungen. Die niederländischen Codes belegen aber, dass der Bedarf nicht nur in Deutschland besteht.

| Bedarf im Leitfaden | Stelle im Leitfaden | Code bei Nictiz (niederländische Erweiterung) |
|---|---|---|
| Palliative Situation | Verdachtsdiagnose 1815, ohne Ziel | 440341000146104 toedienen van palliatief sedativum (eine Prozedur, kein Befund) |
| Verdacht auf hochkontagiöse Erreger | Verdachtsdiagnose 1809, ohne Ziel | 430291000146100 verdenking op besmettelijke ziekte, 430301000146101 geen verdenking op besmettelijke ziekte |
| Hochrasanztrauma | Unfallkinetik, kein eigener Wert | 33501000146107 hoog energetisch trauma |
| Herdblick (Blicklähmung zur Seite) | neurologische Auffälligkeit 09, heute LOINC 70187-0 mit LA18447-5 | 32361000146105 horizontale blikverlamming naar links, 32371000146104 naar rechts |
| FAST-Befund | nicht im Datensatz, Kandidat für Priorität 2 | 30471000146105 FAST-symptomen aangetoond, 300541000146108 niet aangetoond |
| E-Bike und schnelles E-Bike als Fahrzeug | Fahrzeug des Verunfallten | 33601000146106 e-bike, 33611000146108 speedbike |
| Zeitstempel des Einsatzes (Auftrag, Ankunft am Patienten, Abfahrt, Ankunft am Ziel, Freimeldung) | Zeiten des Notfalleinsatzprotokolls, ohne SNOMED CT | 30451000146102, 500331000146105, 30431000146108, 500341000146102 und weitere |

**Fragen.**

1. Kann das TC einen Sammelantrag an SNOMED International auf Aufnahme dieser Konzepte in die internationale Ausgabe unterstützen, gegebenenfalls gemeinsam mit Nictiz?
2. Gibt es einen Weg, über die deutsche Ausgabe vorzugehen, solange die internationale Ausgabe die Konzepte nicht enthält?

