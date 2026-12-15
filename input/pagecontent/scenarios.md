### Szenarien

Die Datenelemente dieses Leitfadens sind in ART-DECOR als Datensätze und Szenarien modelliert. Ein Szenario legt fest, welche Elemente eines Datensatzes in einer bestimmten Transaktion verwendet werden, mit welcher Kardinalität und Konformanz.

{% include img.html img="Datensaetze-Szenarien-Akte.png" caption="Datensätze, Szenarien und Spezifikationen der AKTIN Akte „Notfalldokumentation“: historische Bausteine, Gegenstand dieses Releases und Perspektive" width="90%" %}

Der Leitfaden umfasst zwei Szenarien entlang der Rettungskette:

* **[Notaufnahme](#notaufnahme)** mit der Transaktion Notaufnahmeregister Transitionsversion 2026 auf Grundlage des Datensatzes Notfalldokumentation.
* **[Präklinische Notfalldokumentation](#praeklinik)** mit den Transaktionen Erfassung Notfalleinsatzprotokoll und MIND-Export auf Grundlage des harmonisierten Datensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1.

Die beiden Datensätze werden vorerst getrennt geführt. Der Datensatz Notfalldokumentation deckt bisher die Notaufnahme ab. Die Zusammenführung beider Datensätze ist für die Fortschreibung zur Notfalldokumentation 2030 vorgesehen, die Arbeiten daran beginnen 2027. Dieser Leitfaden behandelt beide Bereiche schon jetzt so, als stammten sie aus einem einzigen Datensatz. Bis 2030 sind weitere fachinhaltliche Konsolidierungen geplant.

Die folgenden Darstellungen sind informative Lesesichten der Transaktionen. Die Hauptgruppen sind über die Liste am Anfang jeder Lesesicht direkt erreichbar. Jede Zeile zeigt Kardinalität und Konformanz, den Datentyp und die Elementnummer aus dem Datensatz. Die Karte eines Elements enthält Beschreibung, Kommentar, Datentyp, Eigenschaften und bei codierten Elementen die Konzeptliste mit dem zugehörigen Value Set.

<a name="notaufnahme"></a>
#### Szenario „Notaufnahme“

Aus dem Szenario der Notaufnahme sind die [logischen Modelle](profiles.html#logical-models) des Leitfadens abgeleitet. Die Karten der Lesesicht zeigen zusätzlich die Beziehungen zu früheren Datensatzversionen. Normativ sind die logischen Modelle und die Profile dieses Leitfadens.

<a name="notaufnahmeregister"></a>
##### Registermeldung Transitionsversion

Im ART-DECOR-Szenario **Notfalldokumentation** (2.16.840.1.113883.2.6.60.3.3.7) fasst die Transaktionsgruppe **Registermeldung Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.61, gültig ab 2026-03-25, Status Entwurf) die Meldung an das Notaufnahmeregister zusammen. Sie enthält eine Transaktion:

* **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60), Versions-Label 2026
* Akteure: Notfallmediziner (Sender), Notaufnahmeregister (Empfänger)
* Datenelemente aus dem Datensatz **Notfalldokumentation** (2.16.840.1.113883.2.6.60.3.1.9)
* Darstellung als CDA-Dokument: Template **Notaufnahmeregister Transitionsversion** (1.2.276.0.76.3.1.195.10.93, Stand 2026-03-25)

Die Transitionsversion ersetzt die frühere Gruppe 2.16.840.1.113883.2.6.60.3.4.59 mit der Transaktion 2.16.840.1.113883.2.6.60.3.4.57, die in ART-DECOR zurückgezogen beziehungsweise als veraltet gekennzeichnet ist. Aus dieser Transaktion ist das logische Modell [Notaufnahmeregister Transitionsversion 2026](StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.html) abgeleitet. Die [ConceptMap](ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.html) ordnet jedes Element den Profilen zu. Die frühere Transaktion **Notaufnahmeregister** (2.16.840.1.113883.2.6.60.3.4.48) der Gruppe Registermeldungen ist abgelöst.

{% include aktin-nar-transition-tree.include.html %}

<a name="praeklinik"></a>
#### Szenario „Präklinische Notfalldokumentation“

Das Szenario beschreibt die Dokumentation von Einsätzen des Rettungsdienstes und des Notarztdienstes vor der Aufnahme in eine Klinik. Hintergrund, Entwicklung und die geplante Überführung in die AKTIN Akte stehen auf der Seite [Präklinische Notfalldokumentation](prehospital.html). Grundlage ist die Spezifikation **MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1**, Version 7.1.2 (7.1 R2) vom 21.09.2026. Seit der Version 7.0 werden das DIVI-Notfalleinsatzprotokoll und der Minimale Notfalldatensatz (MIND) in einer gemeinsamen Spezifikation mit gemeinsamer Versionsnummer geführt.

Beide sind Sichten auf denselben Gesamtdatensatz:

* Das **DIVI-Notfalleinsatzprotokoll** dient der vollständigen, patientenbezogenen Dokumentation eines Einsatzes durch Notärztinnen und Notärzte und das Rettungsfachpersonal.
* Der **MIND** beschreibt den pseudonymisierten Export für die externe Qualitätssicherung, für Kennzahlen und für Register.

Der Gesamtdatensatz umfasst 262 Datenelemente in 18 Gruppen. Drei Untergruppen fassen zusammengehörige Mehrfachangaben zusammen: Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang. Sie sind eine [Korrektur der Modellierung](prehospital.html#korrektur) gegenüber der Spezifikation. Davon gehören 96 Elemente zu beiden Sichten, 139 nur zum DIVI-Notfalleinsatzprotokoll und 27 nur zum MIND. Der Datensatz ist ein Expertenkonsens der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI). Die Mitglieder der Expertengruppe sind die Urheber, die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der DIVI.

In ART-DECOR ist der Datensatz im Projekt **DIVI-Notfalleinsatzprotokoll und MIND** (Präfix notap-) als **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3) modelliert. Jedes Datenelement führt den Feldnamen aus der Spezifikation und die Zugehörigkeit zu den beiden Sichten: DM für beide, D nur für das DIVI-Notfalleinsatzprotokoll, M nur für den MIND. Weitere Angaben der Spezifikation halten fest, ob ein Feld Pflichtfeld ist, ob es einfach oder mehrfach vorkommt und welchen technischen Default der MIND-Export vorsieht. Die Lesesichten zeigen diese Angaben in der Karte jedes Elements.

Das ART-DECOR-Szenario **DIVI-Notfalleinsatzprotokoll und MIND** (2.16.840.1.113883.2.6.60.9.3.5, gültig ab 2026-11-02, Versions-Label 7.1, Status Entwurf) enthält die Transaktionsgruppe **Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.12) mit zwei Transaktionen:

| Transaktion | Id | Zweck | Akteure | Umfang |
|---|---|---|---|---|
| [Erfassung Notfalleinsatzprotokoll](#notfalleinsatz) | 2.16.840.1.113883.2.6.60.9.4.13 | Erfassung des Gesamtdatensatzes im Primärsystem des Einsatzteams | Notärztin oder Notarzt, Rettungsfachpersonal | 262 Elemente |
| [MIND-Export](#mind-export) | 2.16.840.1.113883.2.6.60.9.4.14 | Pseudonymisierter Export für Qualitätssicherung und Register | Notärztin oder Notarzt und Rettungsfachpersonal (Sender), MIND-Register (Empfänger) | 123 Elemente |
{:.grid}

**Wertelisten und Sonderwerte.** Die Wertelisten der Spezifikation sind als Code Systems und Value Sets abgebildet und in diesem Leitfaden unter [Terminologien](terminology.html) aufgeführt: 103 Wertelisten mit je einem Code System und einem Value Set sowie ein Code System mit den 280 Kapitel- und Feldnamen. 168 der 262 Datenelemente tragen eine Konzeptliste. Die Spezifikation verwendet Sonderwerte innerhalb des Wertebereichs, zum Beispiel -1 für „nicht gemessen“ oder 99 für „nicht beurteilbar“. Diese Sonderwerte sind in den Konzeptlisten als Ausnahmen gekennzeichnet. Das betrifft auch 26 Elemente, die im Regelfall eine Zahl oder eine Zeichenkette aufnehmen, etwa den systolischen Blutdruck oder den Gemeindeschlüssel des Einsatzortes.

**Stand dieses Releases.** Für das Szenario enthält der Leitfaden die beiden Lesesichten, die daraus abgeleiteten logischen Modelle, das [Questionnaire zur Erfassung](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.html), die Terminologien und zwei ConceptMaps zur Medikation. Der MIND-Export in seinem bisherigen Format bleibt zunächst erhalten. Für die interoperable Weitergabe, zum Beispiel bei der Übergabe an die Notaufnahme, werden die erfassten Daten über ConceptMaps und eine Extraktion auf FHIR-Ressourcen abgebildet. Deren Profile bilden eine Synthese aus ISiK und den Anforderungen der Notfalldokumentation und werden mit den Profilen des Szenarios Notaufnahme gemeinsam genutzt. Die Zielprofile und die Extraktion für dieses Szenario sind in diesem Release noch nicht enthalten. Die Planung steht auf der Seite [Präklinische Notfalldokumentation](prehospital.html).

<a name="notfalleinsatz"></a>
##### Erfassung Notfalleinsatzprotokoll

Die Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) beschreibt die Erfassung von 261 der 262 Datenelemente im Primärsystem des Einsatzteams. Nicht enthalten ist das Feld „GCS-Summe“ (5224), das den Wert des Feldes „GCS“ (5208) doppelt führt und im ART-DECOR-Datensatz als abgekündigt gekennzeichnet ist, siehe [Korrektur der Modellierung](prehospital.html#korrektur). Sie ist die Grundlage für das Notfalleinsatzprotokoll und für die Übergabe an die weiterbehandelnde Einrichtung.

* Akteure: Notärztin oder Notarzt, Rettungsfachpersonal
* Kardinalitäten: Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Daraus ergeben sich 77 erforderliche und 185 optionale Elemente, 51 Elemente sind wiederholbar. Zwölf Mehrfachfelder der Spezifikation stehen in den drei wiederholbaren Untergruppen und kommen dort je Gruppe höchstens einmal vor.
* Bedingte Pflichtfelder: Bei 28 Elementen hängt die Pflicht laut Spezifikation von anderen Angaben ab, zum Beispiel vom Protokolltyp oder von der Einsatzart. Diese Elemente sind in der Transaktion optional, die Bedingung steht im Kommentar des Elements.
* Klinisch relevante Elemente: 200 der 261 Elemente sind in der Lesesicht als „klinisch“ markiert und tragen eine Priorität von 1 bis 5. Sie enthalten Angaben, die für die weitere Behandlung relevant sind, zum Beispiel Befunde, Diagnosen, Maßnahmen und Medikation. Diese Elemente werden schrittweise aus der QuestionnaireResponse in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“ überführt. Die übrigen 62 Elemente dienen der Einsatzorganisation, der Statistik und der Qualitätssicherung, zum Beispiel die Zeiten des Einsatzablaufs. In ART-DECOR führen die markierten Elemente die Eigenschaft `clinical` mit der Priorität als Wert, zum Beispiel `priority-1`. Kriterien, Zielressourcen und Planung stehen auf der Seite [Präklinische Notfalldokumentation](prehospital.html).
* Logisches Modell: [Erfassung Notfalleinsatzprotokoll 7.1](StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.html)
* Darstellung in FHIR: Questionnaire [Erfassung Notfalleinsatzprotokoll](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.html), abgeleitet aus dieser Transaktion

{% include aktin-prae-notfalleinsatz-tree.include.html %}

<a name="mind-export"></a>
##### MIND-Export

Die Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) beschreibt den pseudonymisierten Export an ein MIND-Register für die externe Qualitätssicherung, für Kennzahlen und für Register. Sie umfasst die 123 Datenelemente mit der Zugehörigkeit DM oder M.

* Akteure: Notärztin oder Notarzt und Rettungsfachpersonal (Sender), MIND-Register (Empfänger)
* Kardinalitäten: Im Export ist jedes Feld befüllt, leere optionale Felder mit dem technischen Default der Spezifikation. Deshalb haben alle 123 Elemente die Mindestkardinalität 1. 28 Elemente sind wiederholbar. Medikamente und Infusionen stehen in den wiederholbaren Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe.
* Logisches Modell: [MIND-Export 7.1](StructureDefinition-aktin-lm-mind-export.html)

{% include aktin-prae-mindexport-tree.include.html %}
