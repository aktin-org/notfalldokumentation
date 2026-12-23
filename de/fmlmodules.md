# FHIR Mapping Language Module - AKTIN Notfalldokumentation v2.0.0

## FHIR Mapping Language Module

### FHIR Mapping Language Module

Diese Seite führt die Module in der FHIR Mapping Language (FML) auf, die zu diesem Leitfaden gehören. Ein Modul ist eine StructureMap. Es überführt die Antworten eines erfassten Fragebogens in Ressourcen der AKTIN Akte „Notfalldokumentation“. Das Verfahren beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Module

| | | | |
| :--- | :--- | :--- | :--- |
| **Modul** | **Beschreibung** | **Skript** | **Version** |
| [aktin-sm-prae-bausteine](StructureMap-aktin-sm-prae-bausteine.md) | Bausteine: Gruppen, die mehrere Module der präklinischen Episodenzusammenfassung gemeinsam nutzen Aufruf: aus den Modulen, die diese Datei mit imports einbinden. Die Datei hat keinen eigenen Einstieg. Übernimmt ein Coding aus einer Antwort ohne den Anzeigenamen. Der Anzeigename einer Antwort stammt vom erfassenden System. Weicht er vom Anzeigenamen des Code Systems ab, wäre das Coding ungültig. Das Modul übernimmt deshalb System, Version und Code. Den Anzeigenamen der Antwort schreibt das aufrufende Modul in das Textelement daneben (CodeableConcept.text), wo es eines gibt. | `input/maps/aktin-sm-prae-bausteine.map` | 2.0.0 |
| [aktin-sm-prae-befunde](StructureMap-aktin-sm-prae-befunde.md) | Modul Befunde: kodierte Befunde des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Befunde | `input/maps/aktin-sm-prae-befunde.map` | 2.0.0 |
| [aktin-sm-prae-episodenzusammenfassung](StructureMap-aktin-sm-prae-episodenzusammenfassung.md) | Hauptskript zum Notfalleinsatzprotokoll: präklinische Episodenzusammenfassung als FHIR-Dokument, bindet die Module ein | `input/maps/aktin-sm-prae-episodenzusammenfassung.map` | 2.0.0 |
| [aktin-sm-prae-medikation](StructureMap-aktin-sm-prae-medikation.md) | Modul Medikation: Medikamenten- und Infusionsgaben als MedicationAdministration, Vorbehandlung als MedicationStatement im Abschnitt Medikation | `input/maps/aktin-sm-prae-medikation.map` | 2.0.0 |
| [aktin-sm-prae-verdachtsdiagnosen](StructureMap-aktin-sm-prae-verdachtsdiagnosen.md) | Modul Verdachtsdiagnosen: je Verdachtsdiagnose des Notfalleinsatzes eine Condition im Abschnitt Verdachtsdiagnosen | `input/maps/aktin-sm-prae-verdachtsdiagnosen.map` | 2.0.0 |
| [aktin-sm-prae-vitalparameter](StructureMap-aktin-sm-prae-vitalparameter.md) | Modul Vitalparameter: Messwerte, Scores und Alter des Erstbefunds und des Abschlussbefunds als Observation im Abschnitt Vitalparameter und Scores | `input/maps/aktin-sm-prae-vitalparameter.map` | 2.0.0 |

Die Tabelle wird beim Erzeugen des Leitfadens aus den vorhandenen StructureMaps gefüllt. Der Link in der Spalte Modul führt auf die Seite der StructureMap mit dem FML-Skript. Die Beschreibung stammt aus der ersten Kommentarzeile des Skripts. Quelle, Zielprofile und ConceptMaps eines Moduls stehen im Kommentar vor der ersten Gruppe des Skripts.

#### Aufbau eines Moduls

Jedes Modul liegt als FML-Skript im Ordner `input/maps` des Repositories. Der IG Publisher erzeugt daraus die StructureMap und zeigt auf ihrer Seite das Skript und die Ressource in JSON und XML.

* Der Name des Skripts, der Name der StructureMap und der letzte Teil ihrer Adresse sind gleich und beginnen mit `aktin-sm-`.
* Die erste Kommentarzeile nach der Kopfzeile ist die Beschreibung des Moduls. Sie erscheint in der Tabelle oben.
* Ein Modul behandelt einen Abschnitt der Composition, zum Beispiel die Medikation. Es erzeugt je dokumentierter Angabe eine Ressource.
* Ein Modul hat keinen eigenen Einstieg. Das Hauptskript ruft es auf und übergibt das Bundle, die Composition und die Verweise auf Person und Einsatz. Den Abschnitt legt das Modul selbst an.
* Jede Ressource bekommt eine UUID als `id`. Ihre `fullUrl` lautet `urn:uuid:<id>`, und derselbe Verweis steht im Abschnitt der Composition.
* Der Kommentar vor der ersten Gruppe nennt in einer kleinen Tabelle, woher jedes Element der Zielressource stammt: die `linkId` der Quelle, die Konstanten des Moduls und die ConceptMaps. Die `linkId` ist der Feldname der Spezifikation. Die Kommentare nennen daneben die Nummer des Datenelements.
* Sonderwerte haben in jedem Modul eine eigene Regel, die `dataAbsentReason` füllt.
* Der Code der Spezifikation bleibt in der Ressource als Coding erhalten. ConceptMaps ergänzen die Codes der Standardterminologien.
* Die Zielprofile stehen in `meta.profile` der erzeugten Ressourcen. Gegen sie wird das Ergebnis validiert.

#### Stand und geplante Module

Das Hauptskript und drei Module liegen vor: Vitalparameter, Befunde und Medikation.

Die weiteren Module folgen den [Prioritäten der klinisch relevanten Elemente](prehospital.md). Für die Priorität 1 liegen die Module vor: Vitalparameter und Scores, Befunde, Verdachtsdiagnosen, Medikation sowie die Angaben zur Person und zum Einsatz im Hauptskript. Das Vorgehen beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Das Hauptskript

**Das Hauptskript ist selbst eine StructureMap.** Es heißt [aktin-sm-prae-episodenzusammenfassung](StructureMap-aktin-sm-prae-episodenzusammenfassung.md) und liegt wie die Module als FML-Skript in `input/maps`. Es ist der einzige Einstieg der Transformation: Die Laufzeitumgebung ruft das Hauptskript mit der QuestionnaireResponse auf und erhält ein Dokument zurück, die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md). Die Module bindet das Hauptskript mit `imports` ein.

Das Hauptskript übernimmt vier Aufgaben.

1. **Bundle.**Es legt das Bundle mit dem Typ`document`, einer Kennung und dem Zeitstempel an. Die Composition trägt dieselbe Kennung.
1. **Composition.**Es legt die[Composition](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)als erste Ressource an und setzt ihre festen Angaben: Profil, Dokumenttyp, Titel und Datum. Der Status folgt der QuestionnaireResponse. Aus`completed`wird`final`, aus jedem anderen Status`preliminary`.
1. **Bezugsressourcen.**Es erzeugt aus den Angaben des Protokolls die Person, den Einsatz, den Standort des Rettungsmittels und die Notfallepisode. Der Standort ist Autor des Dokuments.
1. **Module.**Es ruft je Abschnitt der Composition ein Modul auf. Die Reihenfolge der Aufrufe ist die Reihenfolge der Abschnitte im Dokument.

| | | |
| :--- | :--- | :--- |
| Person | Patientendaten (5051): Geschlecht (5054) über die ConceptMap[aktin-cm-prae-geschlecht](ConceptMap-aktin-cm-prae-geschlecht.md), Geburtsdatum (5058), Postleitzahl der Wohnadresse (5061), Versichertennummer (5065) | [aktin-pr-patient](StructureDefinition-aktin-pr-patient.md) |
| Einsatz | Strukturdaten (5001): Einsatznummer (5007). Zeiten des Einsatzablaufs (5037): Alarmierung (5043) als Beginn, Patientenübergabe (5049) als Ende | [aktin-pr-prae-einsatz](StructureDefinition-aktin-pr-prae-einsatz.md) |
| Standort des Rettungsmittels | Strukturdaten (5001): Projekt-ID (5004) | [aktin-pr-prae-standort](StructureDefinition-aktin-pr-prae-standort.md) |
| Notfallepisode | Strukturdaten (5001): Einsatznummer (5007). Zeiten des Einsatzablaufs (5037): Alarmierung (5043) als Beginn | [aktin-pr-notfallepisode](StructureDefinition-aktin-pr-notfallepisode.md) |

**Je Abschnitt der Composition gibt es ein Modul.** Jedes Modul bekommt die QuestionnaireResponse, das Bundle, die Composition und die Verweise auf Person und Einsatz. Es legt seinen Abschnitt mit Titel, Code und Text an, schreibt seine Ressourcen in das Bundle und trägt sie in den Abschnitt ein. Der Aufruf im Hauptskript lautet zum Beispiel:

```
qr then AbschnittBefunde(qr, bundle, dokument, patientVerweis, einsatzVerweis) "befunde";

```

| | | |
| :--- | :--- | :--- |
| Vitalparameter und Scores | [aktin-sm-prae-vitalparameter](StructureMap-aktin-sm-prae-vitalparameter.md) | Herzfrequenz, Atemfrequenz, Sauerstoffsättigung mit der Angabe zur Raumluft, Körperkerntemperatur, Blutdruck, Glasgow Coma Scale mit ihren Komponenten, Schmerz mit der Angabe „tolerabel“, Blutzucker, etCO₂, Rekapillarisierungszeit, qSOFA, NEWS2 und Alter |
| Befunde | [aktin-sm-prae-befunde](StructureMap-aktin-sm-prae-befunde.md) | Bewusstseinslage, neurologische Auffälligkeiten mit Freitext, EKG-Befund, Atmung, Hautbefund, psychischer Zustand, Kraft je Extremität, Herzaktion rhythmisch, Pupillenweite und Lichtreaktion je Auge, Pupillensymmetrie und Pupillenform. |
| Verdachtsdiagnosen | [aktin-sm-prae-verdachtsdiagnosen](StructureMap-aktin-sm-prae-verdachtsdiagnosen.md) | Verdachtsdiagnosen, Schweregrad bei den Verletzungen je Körperregion, Symptombeginn an der ersten Verdachtsdiagnose |
| Medikation | [aktin-sm-prae-medikation](StructureMap-aktin-sm-prae-medikation.md) | Medikamenten- und Infusionsgaben, Vorbehandlung |

**Verweise entstehen im selben Lauf.** Jede Ressource bekommt eine UUID als `id`, ihre `fullUrl` lautet `urn:uuid:<id>`. `subject`, `encounter` und die Einträge der Abschnitte nutzen dieselbe Form. Die Kennungen entstehen bei jedem Lauf neu.

**Ein Abschnitt entsteht nur mit Inhalt.** Ein Modul legt seinen Abschnitt nur an, wenn die QuestionnaireResponse Angaben für eines seiner Felder enthält. Die Bedingung steht im Modul und wächst mit jedem weiteren Feld. Der Text eines Abschnitts ist ein fester Hinweis auf die strukturierten Einträge. Entsteht kein Abschnitt, legt das Hauptskript den Abschnitt Hinweise an (LOINC 48767-8). Er hat keine Einträge, sein Text sagt, dass die Antwort keine Angaben zu Vitalparametern, Befunden, Verdachtsdiagnosen und Medikation enthält. Das Dokument bleibt damit gültig, denn das Profil verlangt mindestens einen Abschnitt.

**Umfang.** Das Hauptskript ruft die Module für die Abschnitte Vitalparameter und Scores, Befunde, Verdachtsdiagnosen und Medikation auf. Für alle 67 Elemente der Priorität 1 gibt es damit eine Regel. Von der Person übernimmt es Nachname, Vorname, Geschlecht, Geburtsdatum, Postleitzahl und Versichertennummer. Ist „Pseudonym verwendet“ mit Ja beantwortet, trägt der Name die Verwendung `anonymous`, sonst `official`. Die Versichertennummer wird nur dann zur Kennung der Person, wenn sie die Form einer Krankenversichertennummer der gesetzlichen Krankenversicherung hat, also ein Großbuchstabe und neun Ziffern. Andere Nummern gehören zum Kostenträger. Das Skript gibt für sie eine Meldung aus, die Nummer selbst steht nicht in der Meldung. Vom Einsatz übernimmt es Einsatznummer und Zeitraum. Das Protokoll kennt keine Namensräume für Einsatznummer und Projekt-ID und keinen Namen des Standorts. Diese Angaben trägt das Dokument deshalb nicht. Die übrige Anschrift und der Kostenträger folgen.

**Meldungen der Skripte.** Fehlt eine Angabe, die das Dokument braucht, gibt die Transformation eine Meldung aus und läuft weiter. Das gilt für den Zeitpunkt der Dokumentation, die Einsatznummer, die Projekt-ID, das Geschlecht und die Zeitpunkte von Erstbefund und Abschlussbefund. Gemeldet werden auch eine fehlende Dosis, ein fehlender Einsatzzeitraum bei vorhandener Medikation und Antworten, die sich nicht lesen lassen, zum Beispiel eine Dosis ohne Zahl und Einheit oder ein unbekannter Antwortcode. Ein unbekannter Antwortcode wird nicht in das Dokument übernommen. Die Meldungen nennen keine Werte der Patientin oder des Patienten.

**Hinweis oder Warnung.** Die Meldungen haben zwei Stufen. Eine Warnung steht dort, wo das Dokument ohne die Angabe nicht dem Profil entspricht oder keinen fachlichen Inhalt hat: bei fehlender Projekt-ID, bei fehlendem Zeitpunkt der Dokumentation, bei einem Zeitpunkt der Dokumentation ohne Uhrzeit und bei einem Dokument, das nur den Abschnitt Hinweise trägt. Alle übrigen Meldungen sind Hinweise. Im Skript beginnt der Text einer Warnung mit `WARNUNG:`, die Laufzeitumgebung gibt sie als Warnung aus.

**Antwortcodes ohne Ziel.** Einige Codes der Spezifikation haben in den ConceptMaps bewusst kein Ziel. Die Tabelle nennt sie und das Verhalten der Transformation.

| | | |
| :--- | :--- | :--- |
| [Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.md) | Codes mit der Endung`xx`(„vorbehandelt mit“, sämtliche Applikationsformen) | Vorbehandlung als MedicationStatement ohne Applikationsweg |
| [ATC](ConceptMap-aktin-cm-medikamente-atc.md),[Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.md) | `999999`(„kein Medikament“, „keine Infusion“) | keine Ressource, die Negativaussage ist keine Gabe |
| [Lichtreaktion](ConceptMap-aktin-cm-prae-lichtreaktion.md) | `03`,`98` | Wert nicht übernommen, Meldung |
| [Pupillenweite ohne Seitenangabe](ConceptMap-aktin-cm-prae-pupillenweite.md) | `05`,`98` | Wert nicht übernommen, Meldung |
| [Pupillenweite je Seite](ConceptMap-aktin-cm-prae-pupillenweite-seite.md) | `00` | Wert nicht übernommen, Meldung |
| [Neurologische Auffälligkeiten](ConceptMap-aktin-cm-prae-neurologische-auffaelligkeiten.md) | `97` | Observation nur mit dem Code der Spezifikation |
| [Schweregrad der Verdachtsdiagnosen](ConceptMap-aktin-cm-prae-verdachtsdiagnosen-schweregrad.md) | alle Codes außer 2001 bis 2914 | kein Schweregrad, das Modul wendet die ConceptMap nur auf die Codes 2001 bis 2914 an |

**Verdachtsdiagnosen mit Schweregrad.** Die Codes 2001 bis 2914 der Werteliste verbinden eine Körperregion mit einem Schweregrad, zum Beispiel 2702 „mittel“ für eine Verletzung der oberen Extremität. Wie bei den Medikamenten, deren Code Wirkstoff und Applikationsweg zugleich trägt, teilen zwei ConceptMaps den Code auf. [aktin-cm-prae-verdachtsdiagnosen](ConceptMap-aktin-cm-prae-verdachtsdiagnosen.md) ordnet die Region einem Konzept aus SNOMED CT für `Condition.code` zu. Diese ConceptMap ist unter fachlichem Review, das Modul wendet sie noch nicht an, und `Condition.code` trägt bis dahin den Code der Spezifikation. [aktin-cm-prae-verdachtsdiagnosen-schweregrad](ConceptMap-aktin-cm-prae-verdachtsdiagnosen-schweregrad.md) ordnet den Schweregrad dem Value Set [condition-severity](http://hl7.org/fhir/R4/valueset-condition-severity.html) zu, das Modul wendet sie an. „Lebensbedrohlich oder tödlich“ hat dort keine eigene Stufe. Dafür steht SNOMED CT 442452003 „Life threatening severity“ außerhalb des Value Sets, was die Bindung (preferred) zulässt.

**Dosis und Zeitbezug der Medikation.** Dosis und Infusionsmenge sind im Protokoll Freitext. Der Text steht immer in `dosage.text`. Ist er eine Zahl mit einer der Einheiten ml, mg, g oder µg und höchstens zwei Nachkommastellen, steht die Menge zusätzlich in `dosage.dose`. Steht vor dem Trenner nur eine Null, sind auch drei Nachkommastellen zulässig, zum Beispiel „0,125 mg“. FHIR R4 verlangt `dosage.dose` oder `dosage.rate[x]`, sobald `dosage` vorhanden ist, und der Applikationsweg steht in `dosage`. Fehlt eine lesbare Menge, trägt `dosage.dose` deshalb die Angabe, dass der Wert unbekannt ist. Zeitbezug einer Gabe ist der Einsatzzeitraum von der Alarmierung bis zur Patientenübergabe, weil das Protokoll keinen Zeitpunkt je Gabe kennt.

**Komponenten der Glasgow Coma Scale.** Der Erstbefund führt neben der Summe die Komponenten: Augenöffnen, verbale Reaktion und die Motorik je Extremität. Die Observation trägt je eine Komponente für Augenöffnen, verbale Reaktion und Motorik. Als Motorik gilt die beste der vier Angaben, wie es die Glasgow Coma Scale mit der „besten motorischen Reaktion“ vorsieht. Der Abschlussbefund kennt keine Komponenten.

**Pupillen.** Das Protokoll führt Weite und Lichtreaktion doppelt: als Angabe für beide Augen (5092, 5093) und je Seite (5107 bis 5110). Die Felder je Seite führen. Die Angabe für beide Augen gilt für ein Auge nur, wenn sein Feld je Seite leer ist. Dann entsteht aus „beidseits eng“ je Auge eine Observation mit dem Wert „eng“. Zwei Werte der Spezifikation sind keine Weite und bekommen ein eigenes Zielprofil: „Anisokorie“ wird zur [Pupillensymmetrie](StructureDefinition-aktin-pr-prae-pupillensymmetrie.md) für beide Augen, „entrundet“ je Seite zur [Pupillenform](StructureDefinition-aktin-pr-prae-pupillenform.md). Für vier Werte gibt es keine Abbildung: „entrundet“ ohne Seitenangabe, „Seitendifferenz“ der Lichtreaktion, „Sonstige“ und „keine“ als Weite je Seite. Die Transformation meldet sie und läuft weiter. Die Lichtreaktion trägt LOINC-Antwortcodes, die Weite SNOMED CT. Beides folgt den Pupillenprofilen der Medizininformatik-Initiative (MII). Widerspricht die Angabe für beide Augen einem Feld je Seite, gilt das Feld je Seite, und die Transformation meldet den Widerspruch. Der Abschnitt Befunde entsteht nur, wenn aus den Antworten mindestens eine Observation entsteht.

**Mehrdeutige Zahlen werden nicht gedeutet.** Eine Zahl mit Punkt oder Komma vor genau drei Ziffern kann eine Tausendertrennung oder eine Dezimalstelle sein: „1.000 ml“ kann einen Liter oder einen Milliliter meinen. Das gilt nicht für Zahlen mit einer Null vor dem Trenner, denn eine Tausendergruppe folgt nie auf eine Null. In den übrigen Fällen rät das Modul nicht. Die Angabe gilt als nicht lesbar, steht als Text in der Dosierung und löst eine eigene Meldung aus.

**Anzeigenamen aus der Antwort.** Den Anzeigenamen eines Codes liefert das erfassende System mit der Antwort. Weicht er vom Anzeigenamen des Code Systems ab, wäre ein Coding mit diesem Namen ungültig. Die Module übernehmen den Code der Spezifikation deshalb ohne Anzeigenamen in das Coding. Der Anzeigename der Antwort geht nicht verloren: Er steht im Textelement daneben, also in `value.text`, `code.text` oder `medication.text`. Die Codes aus den ConceptMaps tragen den Anzeigenamen der ConceptMap. Die gemeinsame Regel dafür steht in [aktin-sm-prae-bausteine](StructureMap-aktin-sm-prae-bausteine.md), die Module binden sie mit `imports` ein.

#### Testfälle

Testfälle sind Paare aus einer QuestionnaireResponse und dem erwarteten Dokument. Sie liegen im Repository im Ordner `translationstests`. Das erste Paar gehört zum Storyboard 2: die [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md) als Auszug der Erfassung und die [präklinische Episodenzusammenfassung](Bundle-aktin-beispiel-prae-storyboard2.md) als erwartetes Dokument. Die Werte sind angenommen. Das Paar beschreibt das Ziel des Hauptskripts mit allen Modulen der Priorität 1. Ein zweites, kleineres Paar im Ordner `minimal` deckt den heutigen Umfang ab: die Bezugsressourcen und die Abschnitte Befunde und Medikation.

