# FHIR Mapping Language Module - AKTIN Notfalldokumentation v2.0.0

## FHIR Mapping Language Module

### FHIR Mapping Language Module

Diese Seite führt die Module in der FHIR Mapping Language (FML) auf, die zu diesem Leitfaden gehören. Ein Modul ist eine StructureMap. Es überführt die Antworten eines erfassten Fragebogens in Ressourcen der AKTIN Akte „Notfalldokumentation“. Das Verfahren beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Module

| | | | |
| :--- | :--- | :--- | :--- |
| **Modul** | **Beschreibung** | **Skript** | **Version** |
| [aktin-sm-prae-bewusstseinslage](StructureMap-aktin-sm-prae-bewusstseinslage.md) | Modul Bewusstseinslage: Erstbefund und Abschlussbefund als Observation im Abschnitt Befunde | `input/maps/aktin-sm-prae-bewusstseinslage.map` | 2.0.0 |
| [aktin-sm-prae-episodenzusammenfassung](StructureMap-aktin-sm-prae-episodenzusammenfassung.md) | Hauptskript zum Notfalleinsatzprotokoll: präklinische Episodenzusammenfassung als FHIR-Dokument, bindet die Module ein | `input/maps/aktin-sm-prae-episodenzusammenfassung.map` | 2.0.0 |
| [aktin-sm-prae-medikation](StructureMap-aktin-sm-prae-medikation.md) | Modul Medikation: Medikamenten- und Infusionsgaben als MedicationAdministration, Vorbehandlung als MedicationStatement im Abschnitt Medikation | `input/maps/aktin-sm-prae-medikation.map` | 2.0.0 |

Die Tabelle wird beim Erzeugen des Leitfadens aus den vorhandenen StructureMaps gefüllt. Der Link in der Spalte Modul führt auf die Seite der StructureMap mit dem FML-Skript. Die Beschreibung stammt aus der ersten Kommentarzeile des Skripts. Quelle, Zielprofile und ConceptMaps eines Moduls stehen im Kommentar vor der ersten Gruppe des Skripts.

#### Aufbau eines Moduls

Jedes Modul liegt als FML-Skript im Ordner `input/maps` des Repositories. Der IG Publisher erzeugt daraus die StructureMap und zeigt auf ihrer Seite das Skript und die Ressource in JSON und XML.

* Der Name des Skripts, der Name der StructureMap und der letzte Teil ihrer Adresse sind gleich und beginnen mit `aktin-sm-`.
* Die erste Kommentarzeile nach der Kopfzeile ist die Beschreibung des Moduls. Sie erscheint in der Tabelle oben.
* Ein Modul behandelt einen fachlichen Bereich, zum Beispiel die Medikation. Es erzeugt je dokumentierter Angabe eine Ressource.
* Ein Modul hat keinen eigenen Einstieg. Das Hauptskript ruft es auf und übergibt das Bundle, den Abschnitt der Composition und die Verweise auf Person und Einsatz.
* Jede Ressource bekommt eine UUID als `id`. Ihre `fullUrl` lautet `urn:uuid:<id>`, und derselbe Verweis steht im Abschnitt der Composition.
* Der Kommentar vor der ersten Gruppe nennt in einer kleinen Tabelle, woher jedes Element der Zielressource stammt: die `linkId` der Quelle, die Konstanten des Moduls und die ConceptMaps.
* Sonderwerte haben in jedem Modul eine eigene Regel, die `dataAbsentReason` füllt.
* Der Code der Spezifikation bleibt in der Ressource als Coding erhalten. ConceptMaps ergänzen die Codes der Standardterminologien.
* Die Zielprofile stehen in `meta.profile` der erzeugten Ressourcen. Gegen sie wird das Ergebnis validiert.

#### Stand und geplante Module

Das Hauptskript und zwei Module liegen vor: Medikation und Bewusstseinslage.

Die weiteren Module folgen den [Prioritäten der klinisch relevanten Elemente](prehospital.md). Für die Priorität 1 sind Module für die übrigen Erst- und Abschlussbefunde, die Vitalparameter, die Verdachtsdiagnosen, das Alter und die Angaben zur Person vorgesehen. Die Zielprofile und die ConceptMaps dafür liegen als Entwurf vor. Das Vorgehen beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Das Hauptskript

**Das Hauptskript ist selbst eine StructureMap.** Es heißt [aktin-sm-prae-episodenzusammenfassung](StructureMap-aktin-sm-prae-episodenzusammenfassung.md) und liegt wie die Module als FML-Skript in `input/maps`. Es ist der einzige Einstieg der Transformation: Die Laufzeitumgebung ruft das Hauptskript mit der QuestionnaireResponse auf und erhält ein Dokument zurück, die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md). Die Module bindet das Hauptskript mit `imports` ein.

Das Hauptskript übernimmt vier Aufgaben.

1. **Bundle.**Es legt das Bundle mit dem Typ`document`, einer Kennung und dem Zeitstempel an.
1. **Composition.**Es legt die[Composition](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md)als erste Ressource an und setzt ihre festen Angaben: Profil, Dokumenttyp, Titel und Datum. Der Status folgt der QuestionnaireResponse. Aus`completed`wird`final`, aus jedem anderen Status`preliminary`.
1. **Bezugsressourcen.**Es erzeugt aus den Angaben des Protokolls die Person, den Einsatz, den Standort des Rettungsmittels und die Notfallepisode. Der Standort ist Autor des Dokuments.
1. **Abschnitte und Module.**Es legt je Abschnitt der Composition Titel, Code und Text an und ruft die Module auf, die in diesen Abschnitt schreiben.

| | | |
| :--- | :--- | :--- |
| Person | Patientendaten (5051): Geschlecht (5054) über die ConceptMap[aktin-cm-prae-geschlecht](ConceptMap-aktin-cm-prae-geschlecht.md), Geburtsdatum (5058) | [aktin-pr-patient](StructureDefinition-aktin-pr-patient.md) |
| Einsatz | Strukturdaten (5001): Einsatznummer (5007) | [aktin-pr-prae-einsatz](StructureDefinition-aktin-pr-prae-einsatz.md) |
| Standort des Rettungsmittels | Strukturdaten (5001): Projekt-ID (5004) | [aktin-pr-prae-standort](StructureDefinition-aktin-pr-prae-standort.md) |
| Notfallepisode | Strukturdaten (5001): Einsatznummer (5007) | [aktin-pr-notfallepisode](StructureDefinition-aktin-pr-notfallepisode.md) |

**Die Schnittstelle zu den Modulen ist einheitlich.** Jedes Modul bekommt die QuestionnaireResponse, das Bundle, seinen Abschnitt der Composition und die Verweise auf Person und Einsatz. Es schreibt seine Ressourcen in das Bundle und trägt sie in den Abschnitt ein. Der Aufruf im Hauptskript lautet zum Beispiel:

```
qr then BewusstseinslageBefunde(qr, bundle, abschnitt, patientVerweis, einsatzVerweis) "bewusstseinslage";

```

**Verweise entstehen im selben Lauf.** Jede Ressource bekommt eine UUID als `id`, ihre `fullUrl` lautet `urn:uuid:<id>`. `subject`, `encounter` und die Einträge der Abschnitte nutzen dieselbe Form. Die Kennungen entstehen bei jedem Lauf neu.

**Ein Abschnitt entsteht nur mit Inhalt.** Das Hauptskript legt einen Abschnitt nur an, wenn die QuestionnaireResponse Angaben für eines seiner Module enthält. Mit jedem weiteren Modul wächst diese Bedingung um dessen Felder. Der Text eines Abschnitts ist ein fester Hinweis auf die strukturierten Einträge.

**Umfang.** Das Hauptskript legt die Abschnitte Befunde und Medikation an und ruft dafür die Module Bewusstseinslage und Medikation auf. Von der Person übernimmt es Geschlecht und Geburtsdatum. Name, Anschrift und Versicherung, die Einsatzzeiten und die Abschnitte Vitalparameter und Verdachtsdiagnosen folgen mit ihren Modulen. Der Verweis vom Questionnaire auf das Hauptskript mit der Extension `sdc-questionnaire-targetStructureMap` ist vorgesehen.

#### Testfälle

Testfälle sind Paare aus einer QuestionnaireResponse und dem erwarteten Dokument. Sie liegen im Repository im Ordner `translationstests`. Das erste Paar gehört zum Storyboard 2: die [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md) als Auszug der Erfassung und die [präklinische Episodenzusammenfassung](Bundle-aktin-beispiel-prae-storyboard2.md) als erwartetes Dokument. Die Werte sind angenommen. Das Paar beschreibt das Ziel des Hauptskripts mit allen Modulen der Priorität 1. Ein zweites, kleineres Paar im Ordner `minimal` deckt den heutigen Umfang ab: die Bezugsressourcen und die Abschnitte Befunde und Medikation.

