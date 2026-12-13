# FHIR Mapping Language Module - AKTIN Notfalldokumentation v2.0.0

## FHIR Mapping Language Module

### FHIR Mapping Language Module

Diese Seite führt die Module in der FHIR Mapping Language (FML) auf, die zu diesem Leitfaden gehören. Ein Modul ist eine StructureMap. Es überführt die Antworten eines erfassten Fragebogens in Ressourcen der AKTIN Akte „Notfalldokumentation“. Das Verfahren beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Module

| | | | |
| :--- | :--- | :--- | :--- |
| **Modul** | **Beschreibung** | **Skript** | **Version** |
| [aktin-sm-prae-bewusstseinslage](StructureMap-aktin-sm-prae-bewusstseinslage.md) | Bewusstseinslage aus dem Notfalleinsatzprotokoll: Erstbefund und Abschlussbefund als Observation | `input/maps/aktin-sm-prae-bewusstseinslage.map` | 2.0.0 |
| [aktin-sm-prae-medikation](StructureMap-aktin-sm-prae-medikation.md) | Medikation aus dem Notfalleinsatzprotokoll: Medikamenten- und Infusionsgaben als MedicationAdministration, Vorbehandlung als MedicationStatement | `input/maps/aktin-sm-prae-medikation.map` | 2.0.0 |

Die Tabelle wird beim Erzeugen des Leitfadens aus den vorhandenen StructureMaps gefüllt. Der Link in der Spalte Modul führt auf die Seite der StructureMap mit dem FML-Skript. Die Beschreibung stammt aus der ersten Kommentarzeile des Skripts. Quelle, Zielprofile und ConceptMaps eines Moduls stehen im Kommentar vor der ersten Gruppe des Skripts.

#### Aufbau eines Moduls

Jedes Modul liegt als FML-Skript im Ordner `input/maps` des Repositories. Der IG Publisher erzeugt daraus die StructureMap und zeigt auf ihrer Seite das Skript und die Ressource in JSON und XML.

* Der Name des Skripts, der Name der StructureMap und der letzte Teil ihrer Adresse sind gleich und beginnen mit `aktin-sm-`.
* Die erste Kommentarzeile nach der Kopfzeile ist die Beschreibung des Moduls. Sie erscheint in der Tabelle oben.
* Ein Modul behandelt einen fachlichen Bereich, zum Beispiel die Medikation. Es erzeugt je dokumentierter Angabe eine Ressource.
* Der Kommentar vor der ersten Gruppe nennt in einer kleinen Tabelle, woher jedes Element der Zielressource stammt: die `linkId` der Quelle, die Konstanten des Moduls und die ConceptMaps.
* Sonderwerte haben in jedem Modul eine eigene Regel, die `dataAbsentReason` füllt.
* Der Code der Spezifikation bleibt in der Ressource als Coding erhalten. ConceptMaps ergänzen die Codes der Standardterminologien.
* Die Zielprofile stehen in `meta.profile` der erzeugten Ressourcen. Gegen sie wird das Ergebnis validiert.

#### Stand und geplante Module

Zwei Module liegen als Entwurf vor: Medikation und Bewusstseinslage. Keines ist bisher mit einer Mapping-Engine ausgeführt. Die Module sind so veröffentlicht, wie sie sind, damit das Verfahren kommentiert werden kann.

Die weiteren Module folgen den [Prioritäten der klinisch relevanten Elemente](prehospital.md). Für die Priorität 1 sind Module für die übrigen Erst- und Abschlussbefunde, die Vitalparameter, die Verdachtsdiagnosen, das Alter und die Angaben zur Person vorgesehen. Die Zielprofile und die ConceptMaps dafür liegen als Entwurf vor. Das Vorgehen beschreibt der Abschnitt [Transformation mit der FHIR Mapping Language](technicalbackground.md#fml).

#### Das Hauptskript

Heute erzeugt jedes Modul ein eigenes Bundle. Vorgesehen ist ein Hauptskript je Questionnaire, das die Module einbindet und ein einziges Dokument anlegt: die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md). Die folgende Skizze zeigt den Aufbau. Sie ist kein Modul dieses Leitfadens und nicht ausgeführt.

```
map "http://aktin.org/fhir/StructureMap/aktin-sm-prae-episodenzusammenfassung" = "aktin-sm-prae-episodenzusammenfassung"

imports "http://aktin.org/fhir/StructureMap/aktin-sm-prae-bewusstseinslage"
imports "http://aktin.org/fhir/StructureMap/aktin-sm-prae-medikation"

group Episode(source qr : QuestionnaireResponse, target bundle : Bundle) {
  qr -> bundle.type = 'document';
  qr -> bundle.entry as e, e.resource = create('Composition') as dokument then {
    qr -> bundle.entry as e, e.resource = create('Patient') as patient then Person(qr, patient);
    qr -> bundle.entry as e, e.resource = create('Encounter') as einsatz then Einsatz(qr, patient, einsatz);
    qr then Bewusstseinslage(qr, patient, einsatz, bundle, dokument);
    qr then Medikation(qr, patient, einsatz, bundle, dokument);
  };
}

```

Das Hauptskript legt die Composition, die Person und den Einsatz an. Jedes Modul bekommt diese Ressourcen übergeben, schreibt seine Ressourcen in dasselbe Bundle und trägt sie in seinen Abschnitt der Composition ein. Die Module verlieren damit ihr eigenes Bundle. Das Questionnaire verweist mit der Extension `sdc-questionnaire-targetStructureMap` auf das Hauptskript.

#### Testfälle

Testfälle sind Paare aus einer QuestionnaireResponse und dem erwarteten Dokument. Sie liegen im Repository im Ordner `translationstests`. Das erste Paar gehört zum Storyboard 2: die [QuestionnaireResponse](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md) als Auszug der Erfassung und die [präklinische Episodenzusammenfassung](Bundle-aktin-beispiel-prae-storyboard2.md) als erwartetes Dokument. Die Werte sind angenommen. Das Paar beschreibt das Ziel des Hauptskripts. Die beiden vorhandenen Module erzeugen daraus bisher nur ihren Teil als eigenes Bundle.

