### Hintergrund

Dieser Implementierungsleitfaden und die  Sammlung von weiteren FHIR-Artefakten ist im Rahmen des "AKTIN e.V. - Aktionsbündnis zur Verbesserung der Kommunikations- und Informationstechnologie in der Intensiv- und Notfallmedizin" (AKTIN) zusammengestellt.

Die **FHIR-Profile** für das **Notaufnahmeregister 2025 FHIR** wurden nach weiterer Diskussion und Umsetzung sukzessive in diesen Implementierungsleitfaden überführt und werden der Community in Kommentierungsverfahren zugeführt. Die **Terminologien** sind hierbei die gleichen, wie für den CDA-Leitfaden. Es hat sich allerdings in der Arbeit des Technischen Komittees FHIR von HL7 Deutschland als Best Practice herausgestellt, Terminologien separat zu führen. Deshalb werden die zurzeit noch hier zugleich veröffentlichten Terminologien in Kürze in einen **eigenständigen Leitfaden** überführt und selbständig fortgeschrieben und konsentiert.

Nicht nur das **Notaufnahmeregister** allein spielt hier eine Rolle, sondern weitere moderne niederschwellige Lösungen aus dem FHIR-Repertoire, um Prinzipien zur Ausrüstung auch anderer Register zur Notfalldokumentation wie dem Traumaregister u.a. zu etablieren. Diese Prinzipien wie zum Beispiel **FHIR Questionnaires** als Szenario-basierten, summarischen, spezifischen und agilen Ansatz für Registermeldungen (siehe auch folgenden Abschnitt). Questionnaires und Questionnaire Responses ergänzen den klassischen Ansatz der FHIR-Profilierung von z. B. Observation oder ServiceRequest etc., die für die Unterstützung des Data Warehouse Konzepts (siehe [Notaufnahme](emergencydepartment.html#heutige-implementierungen-und-infrastrukturen)) ebenso notwendig sind.

Der Übergang zu FHIR markiert auch die Einführung des Konzepts der **AKTIN Akte „Notfalldokumentation“**. Nähere Erläuterungen finden sich in den folgenden Abschnitten.

### Registermeldung vs Episodenzusammenfassung

Bei üblichen Registern liegt es auf der Hand, dass es für die Informationsübermittlung von der Versorgung in das Register folglich um die Spezifikation einer *Registermeldung* geht. Klassische Registermeldungen sind in ihren Eigenschaften **summarisch**, **spezifisch** und **agil**. Sie ...

- ... stellen eine Zusammenfassung von und ggf. Informations-Extraktion aus komplexen Prozessen und Daten aus der Versorgung dar (Anamnese, Diagnostik, Maßnahmen, Medikation) dar,
- ... erheben spezifische Fragen und erwarten fokussierten Antworten (Antibiose gegeben? Rö-Thorax gemacht? Pathologisch? War Patient in den letzten 30 Tagen im Ausland?)

- ... fordern die Notwendigkeit, ggf. schnell mit neuen Daten in der Meldung zu reagieren (Symptom "Geschmacksverlust" beobachtet?).


Beispiele für Daten für klassische Registermeldungen sind das Alter der Patient zu einem Stichtag. Wenn überhaupt als Observation oder Extension im Versorgungszusammenhang eingebunden, muss immer der Kontext (z. B. das Aufnahmedatum als Stichtag) deutlich sein. Register können daraus abgeleitete Altersangaben anfordern. So wird in pädiatrischen Registern das Alter unter Umständen in Tagen oder Monaten erforderlich sein, andere wollen etwa nur kategorisierte Altersklassen verfügbar haben. Letztere Beispiele werden dabei aus den Datumsangaben berechnet. In FHIR biete sich hier klar die Verwendung von Fragebögen (FHIR Questionnaires) an, bei denen die Berechnungen vorbelegt sein können und automatisiert als "Antwort" verfügbar sind. Es bleibt zu erwähnen, dass die Angabe des Alters allerdings für Zusammenfassungen von Episoden im Sinne von Arztbriefen oder Entlassberichten Sinn machen.

Ein Beispiel für die notwendige Agilität ist noch immer die zurückliegende Corona-Pandemie, wo Geschmacksverlust als "neues" Symptom summarisch abgefragt werden musste. Für die Zukunft kann das bedeuten, dass die Reiseanamnese, an sich eine anamestische Liste von Orten/Ländern und Aufenthaltsperioden den Versorgungskontext befriedigen. Bei der hier postulierten, neuartig aufgetretenen marokkanischen Sommergrippe wird aus diesen Reise-Informationen im besten Fall die Frage zu beantworten sein, ob sich die Patientin in den letzten 30 Tagen in Marokko aufhielt. 

Bei Registermeldungen sollen als Ziele **Versorungsnähe**, **Vollständigkeit** und **Qualität** verfolgt werden. Das heißt insbesondere

- keine "Schattendatenhaltung" zur Versorgung (Dokumentation der „Bausteine“ der Versorgung und nicht der Register)
- Nacherhebung muss sehr einfach möglich sein (z. B. durch "Frage" an eine eingebende Person zur Nachdokumentation)
- die Ableitung der Registermeldungen geschieht aus qualitativ gesicherten Versorgungsdaten (primär sowieso Dokumentiertes verwenden, statt Extras).

Weitere an die Notfalldokumentation angeschlossene Register wie beispielsweise das Traumaregister sind vom Character her diese eben beschriebenen Registermeldungen. Deren technische Umsetzung wird in der Regel durch summarische, spezifische und agile **Fragebögen (Questionnaires)** bewerkstelligt. Zur Erläuterung des Prinzips der klassische Registermeldung in FHIR ist – neben den tatsächlichen Registermeldungen – unter dem Kapitel "Registermeldungen" auch ein kurzes Questionnaire-Beispiel "Ersteinschätzung" als Erläuterung aufgeführt.

Beispiele für die notwendige Versorgungsnähe ist die Medikation. Register wollen in der Regel keine ganze Liste aller Medikamente (und dürfen sie womöglich auch nicht bekommen), sondern stellen Fragen wie "Gabe von Katecholaminen?" Auch hier wird der Frage-Antwort-Charakter von Registermeldungen deutlich.

Für das Szenario Notaufnahmeregister folgt daraus, dass die Leitfäden auf eine **Episodenzusammenfassung** abzielen. Die Begründung und den Weg von den CDA-Leitfäden zu den FHIR-Definitionen beschreibt die Seite [Notaufnahme](emergencydepartment.html#episodenzusammenfassung-statt-registermeldung).

### AKTIN Akte „Notfalldokumentation“

Wie erwähnt markiert der Übergang zu FHIR auch die Einführung des Konzepts der **AKTIN Akte „Notfalldokumentation“** Bei der Verfassung der fachinhaltlichen Modelle stand unter den Notfall-Versorgern in der AKTIN-Initiative früh fest, dass keine Registerdaten im Vordergrund stehen, sondern dass es um die Standardisierung der Versorgungsdaten in den Anwendungssystemen geht, aus denen sekundär auch summarische Registerdaten entzogen werden können. Dabei waren die Bedürfnisse der Register wie dem Traumregister natürlich auch Quelle der Modellierungen, die auf die Standardisierung der Versorgungsdaten einwirkten, aber nicht alleinbestimmend waren. 

Zur Realisierung der AKTIN Akte „Notfalldokumentation“ werden **bekannte Bausteine**, die derzeit in weiter in Zukunft in den Systemen etabliert werden (z. B. Module zur Datenübermittlung nach § 373 Sozialgesetzbuch V –Informationssysteme im Krankenhaus) ergänzt um die **AKTIN-spezifischen Bausteine** der Notfall- und Intensivmedizin wie Ersteinschätzung, Notfallanamnese etc. Zudem findet sich eine Sammlung weiterer FHIR Artefakte, die in diesem Leitfaden noch nicht eingebunden sind, aber für spätere Erweiterungen eingesetzt werden.

{% include img.html img="Aktinakte-Bausteine.png" caption="Übersicht über die AKTIN Akte „Notfalldokumentation“: Sie verbindet bekannte Bausteine aus ISiK mit AKTIN-spezifischen Ergänzungen für Notaufnahme und Präklinik. Registermeldungen sind Auszüge aus der Akte" width="80%" %}

#### FHIR-Profilierungen für die AKTIN Akte „Notfalldokumentation“

Die Hersteller von Informationssystemen im Gesundheitswesen beklagen einstweilen, dass jede Organisation, Projekt oder Behörde die Informationsbausteine wie z. B. "Patient" stets wieder auf ein Neues profilieren, was zu einer nicht immer gerechtfertigten Variabilität und erhöhtem Implementierungsaufwand führt. Tatsächlich sind einige dieser "Spezialprofile" außerordentlich diskutabel. 

Beispiele für den "deutschen Patienten" in FHIR sind

- ISiK Patient
- Medizininformatik-Initiative Patient
- MIO/KBV ePA Patient
- DGUV Patient
- ...

Zwar sind die meisten der Profile wiederum von den **Basisprofilen HL7 Deutschland** abgeleitet, doch die Variabilität entfaltet sich dennoch in den Endprodukten. Auch muss erwähnt werden, dass Variationen auch deshalb entstehen, weil die gesetzlichen Grundlagen verschieden sind.

{% include img.html img="Deutschepatientenvielfalt.png" caption="Vielfalt in der Profilierung des 'deutschen Patienten'" width="70%" %}

Für die AKTIN Akte "Notfalldokumentation" soll daher nicht auch noch ein "AKTIN Patient" u.ä. entworfen werden, sondern es soll auf **bekannte Bausteine** zurückgegriffen werden. Dies geschieht auch im Hinblick darauf, dass klassische Registermeldung eher Auszüge aus Informationsbausteine der Versorgung sind. 

Natürlich müssen die spezifischen Sachverhalte der Notfallmedizin wie beispielsweise die Ersteinschätzung, Notfallanamnese und Informationen zur Entlassung aus der Notaufnahme neu abgebildet und profiliert werden. Andere Informationseinheiten wie spezifische Laborwerte, Diagnostik, Medikation und andere Maßnahmen bedürfen vor allem semantischer Annotationen des jeweiligen zugrundeliegenden Konzepts und optional der Bindung der Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten. Hierzu werden die Profile in dieser Zusammenstellung wenn möglich so definiert, dass sie als formale Restriktion der bekannten Bausteine gelten.

#### Technische Umsetzung für Zusammenfassungen der Versorgungsepisode und klassischer Registermeldungen

Mit der AKTIN Akte „Notfalldokumentation“ werden beide Reporting-Ziele bewerkstelligt:

- sowohl der Abschlussbericht als Zusammenfassung einer Behandlung in der Notaufnahme (Bericht zur Versorgungsepisode), der alle Daten im Detail zusammenfasst, bestehend aus den bekannten und den spezifischen AKTIN FHIR-Bausteinen, 
- als auch die klassische summarische, spezifische und agile Registermeldung mittels Fragebögen (FHIR Questionnaires) mit Pre-Population aus der AKTIN Akte.

Es kann erwartet werden, dass der Aufwand für die Implementierung der Akte höher ist, als Einzeldaten in immer wieder anderen Kontexten zu speichern und zu kommunizieren. Dennoch wird erwartet, dass "Fragen" auch neuerer Register niederschwellig beantwortbar und rasche umsetzbar sind. Neue Aspekte können zunächst auch Fragebögen selbst mit Questionnaire Pre-Population aus der AKTIN-Akte vorab ausfüllen. Nutzerinnen und Nutzer können notfalls mit Intervention (Ergänzen der Antworten) den Informationsstand vervollständigen. Die einzelnen Aspekte einer solchen Meldung können bereits semantisch annotiert sein und beispielsweise Maßeinheiten oder Auswahllisten das Ausfüllen erleichtern. Wenn neuerliche Aspekte in die Akte überführt sind und damit auch von den Anwendungssystem in die Routine-Dokumentation eingebunden sind, kann ein automatischer Registerauszug ohne ausführliche Nutzerintervention erzeugt werden.

{% include img.html img="Ersttriage.png" caption="Für ein neuartiges Ersteinschätzungs-Register (fiktiv) können initial Fragebögen präsentiert und von Nutzerinnen und Nutzern ausgefüllt werden. Als natürlicher Bestandteil der AKTIN Akte Notfalldokumentation kann der Fragebogen aber teilweise oder ganz aus den vorhandenen Informationen vorausgefüllt und versendet werden." width="70%" %}

Als Beispiele für Pre-Population aus der AKTIN Akte für die summarischen, spezifischen und agile klassischen Registermeldungs-Konzepte sei hier die Anforderung Bildgebung (ServiceRequest) und die Medikation (MedicationAdministration) genannt.

{% include img.html img="Aktinakte-Vorbefuellung-ServiceRequest.png" caption="Vorbefüllung (Pre-Population) für zwei Register mit unterschiedlichen Fragen, regelhaft gespeist aus der AKTIN Akte für einen ServiceRequest, Kodierung hier in SNOMED CT" width="80%" %}

{% include img.html img="Aktinakte-Vorbefuellung-Medikation.png" caption="Vorbefüllung (Pre-Population) für zwei Register mit unterschiedlichen Fragen, regelhaft gespeist aus der AKTIN Akte für eine MedicationAdministration, Kodierung hier in ATC" width="80%" %}

<p> </p>

<a name="rationale"></a>
#### Flankierendes Rationale des vorliegenden Leitfadens

<div class="alert alert-success" role="alert" markdown="1">Das Konzept dieses Leitfadens – vor allem der Teil für die präklinische Notfallversorgung – hat ein Ziel: Hersteller, die die Datensätze bisher umgesetzt haben, sollen mit möglichst geringem Aufwand in das FHIR-Ökosystem einsteigen können.

Deshalb nutzt der Leitfaden FHIR-Questionnaires. Sie lassen sich ohne großen Aufwand aus den bereits umgesetzten Datensätzen befüllen. Dabei wird auch Gebrauch gemacht von den „Feldnamen“ in den bisherigen Implementierungen. Zugleich sind die Datensätze in FHIR ausgedrückt und können innerhalb des FHIR-Ökosystems übertragen werden. Aus ihnen entstehen mit der FHIR Mapping Language vor allem klinisch relevante FHIR-Ressourcen, so dass die Daten in diesem Format die Patientin oder den Patienten in der weiteren Versorgung begleiten.

Drei Ziele tragen das Vorhaben:

1. **Der Einstieg in FHIR wird für Hersteller einfacher.** Ein Questionnaire bildet den Datensatz mit allen Abschnitten, Wertebereichen und Bedingungen ab und kann direkt in Oberflächen eingebunden werden. Die Antworten liegen als QuestionnaireResponse vor. Die fachlichen Inhalte müssen dafür nicht neu modelliert werden.
2. **Die Methodik der Kodierung wird modernisiert.** Sonderwerte wie `-1`, `999` oder `999999`, technische Defaults und präkoordinierte Medikamentencodes werden in eine Wiedergabe überführt, die FHIR und gängige Terminologien kennen.
3. **Die Empfänger erhalten Daten in ihrem eigenen Format.** Krankenhäuser, die ISiK ohnehin umsetzen müssen, bekommen die QuestionnaireResponse und die daraus extrahierten Ressourcen. Dieselben Ressourcen speisen die AKTIN Akte „Notfalldokumentation“.

Den fachlichen Hintergrund und den Weg von der Erfassung in die AKTIN Akte beschreibt die Seite [Präklinische Notfalldokumentation](prehospital.html).
</div>

<a name="fml"></a>
#### Transformation mit der FHIR Mapping Language

Die Vorbefüllung von Fragebögen liest Daten aus der Akte. Für die präklinische Notfalldokumentation ist die Gegenrichtung nötig: Die Antworten eines erfassten Fragebogens werden in Ressourcen der AKTIN Akte „Notfalldokumentation“ überführt. Dieses Verfahren heißt Extraktion. Dieser Leitfaden beschreibt die Extraktion mit der FHIR Mapping Language (FML).

{% include img.html img="Praeklinik-Erfassung-drei-Empfaenger.png" caption="Aus dem Datensatz in ART-DECOR entstehen Questionnaire, Terminologien und Mappings. Die StructureMap überführt die QuestionnaireResponse in ein Bundle mit FHIR-Ressourcen" width="80%" %}

**Die Bausteine.** Am Verfahren sind vier Artefakte beteiligt.

* Das **Questionnaire** legt Abschnitte, Felder, Wertebereiche und Regeln der Erfassung fest. Die **QuestionnaireResponse** enthält die Antworten aus dem Primärsystem.
* Die **StructureMap** enthält die Regeln der Transformation. Sie wird als FML-Skript geschrieben und legt fest, aus welcher Antwort welches Element welcher Ressource entsteht.
* **ConceptMaps** übersetzen die Codes der Spezifikation in Standardterminologien. Die StructureMap ruft sie mit der Funktion `translate()` auf.
* Die **Zielprofile** beschreiben, wie die entstehenden Ressourcen aussehen müssen. Gegen sie wird das Ergebnis validiert.

Eine Mapping-Engine führt die StructureMap aus, zum Beispiel über die Operation `$transform`. Das Ergebnis ist ein Bundle mit den Ressourcen.

**Warum FML.** Der Leitfaden Structured Data Capture (SDC) kennt drei Verfahren, aus einer QuestionnaireResponse Ressourcen zu gewinnen. Sie werden über die Operation `$extract` aufgerufen.

| Verfahren nach SDC | Funktionsweise | Eignung für das Notfalleinsatzprotokoll |
|---|---|---|
| Observation-basiert | Der Code eines Items erzeugt je Antwort eine Observation. | Ausreichend für einfache Messwerte, nicht für Person, Medikation oder Maßnahmen |
| Definition-basiert | Das Item verweist auf ein Element eines Profils, ein Kontext legt die Ressource fest. | Geeignet für Angaben zur Person und zur Versicherung, ohne Zugriff auf ConceptMaps |
| StructureMap-basiert | Das Questionnaire verweist auf eine StructureMap, die die gesamte Antwort transformiert. | Nötig für die Zerlegung kombinierter Codes, für Sonderwerte und für Ressourcen, die aus mehreren Antworten entstehen |
{:.grid}

Dieser Leitfaden wählt das Verfahren mit StructureMaps, weil die Transformation Terminologie braucht. Ein Medikamentencode wie `1001iv` wird über ConceptMaps in Wirkstoff und Applikationsweg zerlegt, und Sonderwerte wie `-1` werden zu `dataAbsentReason`. Diese Schritte lassen sich in FML mit `translate()` und eigenen Gruppen ausdrücken, in den beiden anderen Verfahren nicht.

**Wo die einfacheren Verfahren zu kurz greifen.** SDC liefert den Rahmen, den dieser Leitfaden nutzt: die Operation `$extract` und die Extension `sdc-questionnaire-targetStructureMap`, mit der ein Questionnaire auf seine StructureMap verweist. Die Observation-basierte und die Definition-basierte Extraktion reichen für das Notfalleinsatzprotokoll an fünf Stellen nicht aus.

| Anforderung | Beispiel | Warum eine StructureMap nötig ist |
|---|---|---|
| Codes übersetzen | Bewusstseinslage `04` wird zu SNOMED CT 450847001 | Beide Verfahren übernehmen den Code der Antwort. Eine Übersetzung über ConceptMaps sehen sie nicht vor. |
| Sonderwerte umlenken | `99` = nicht beurteilbar | Die Antwort gehört dann nach `dataAbsentReason` und nicht nach `value`. Beide Verfahren schreiben jede Antwort eines Items an dieselbe Stelle. |
| Einen Code in mehrere Aussagen zerlegen | `1001iv` = Fentanyl intravenös | Aus einer Antwort entstehen Wirkstoff und Applikationsweg. |
| Den Ressourcentyp aus der Antwort bestimmen | `1097xx` = vorbehandelt mit Analgetika | Aus demselben Feld entsteht je nach Code eine MedicationAdministration oder ein MedicationStatement. |
| Kontext aus der Umgebung lesen | Bewusstseinslage im Erstbefund und im Abschlussbefund | Die Gruppe, in der die Frage steht, bestimmt die Kategorie. Der Zeitpunkt kommt aus einem anderen Feld derselben Gruppe. |
{:.grid}

**Das Vorgehen.** Die Transformation des Notfalleinsatzprotokolls folgt sechs Regeln.

1. **Ein Hauptskript je Questionnaire.** Das Questionnaire verweist mit `targetStructureMap` auf ein Hauptskript. Dieses legt das Ergebnis an: ein FHIR-Dokument mit Composition, die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.html). Es erzeugt außerdem die Person und den Einsatz aus den Angaben des Protokolls.
2. **Module als Bausteine.** Je Abschnitt der Composition gibt es ein Modul, zum Beispiel für die Medikation oder die Befunde. Das Hauptskript bindet die Module ein. Jedes Modul legt seinen Abschnitt an, schreibt seine Ressourcen in das gemeinsame Dokument und trägt sie in den Abschnitt ein.
3. **Die `linkId` ist der Anker.** Wo eine Angabe in der QuestionnaireResponse steht, erkennt das Modul allein an der `linkId`. Sie ist der Feldname der Spezifikation, zum Beispiel `ValiditaetAlter`. Eine QuestionnaireResponse trägt je Item keinen Code, die `linkId` ist deshalb der einzige Schlüssel. Den Bezug zum Datensatz hält `item.definition`: Es verweist auf das Element im [logischen Modell der Transaktion](StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.html), das die Kennung des Datenelements in ART-DECOR nennt. Die Questionnaires der Notaufnahme führen weiter die OID des Datenelements als `linkId`, wie bei Questionnaires aus ART-DECOR üblich.
4. **Feste Angaben kommen aus dem Modul.** Die QuestionnaireResponse liefert den Wert. Was die Ressource darüber hinaus braucht, setzt das Modul als Konstante: das Profil, den Status und den Code der Beobachtung. Das Zielprofil legt dieselben Angaben fest. Die Validierung des Ergebnisses gegen das Profil deckt eine Abweichung auf.
5. **Werte laufen über ConceptMaps.** Das Modul übersetzt den Code der Spezifikation mit `translate()`. Der ursprüngliche Code bleibt als weiteres Coding erhalten. Für Sonderwerte hat jedes Modul eine eigene Regel, die `dataAbsentReason` füllt.
6. **Verweise entstehen im selben Lauf.** `subject` und `encounter` zeigen auf die Person und den Einsatz, die das Hauptskript angelegt hat. Den Abgleich mit einer im Krankenhaus schon bekannten Person leistet das empfangende System.

Die Module setzen eine Laufzeitumgebung voraus, der die StructureMaps und alle benötigten ConceptMaps vorliegen. Beides liefert das Paket dieses Leitfadens.

**Äquivalenzen in den ConceptMaps.** Im Transformationsweg liefert jede Zuordnung ein Ziel, deren Äquivalenz nicht `unmatched` oder `disjoint` lautet. Je Quellcode führt eine ConceptMap genau ein Ziel. `wider` zeigt an, dass das Ziel weiter gefasst ist als der Code der Spezifikation: Aus „Fentanyl i.v.“ wird in der ConceptMap für den Wirkstoff das Ziel Fentanyl. Der Applikationsweg steht in einer eigenen ConceptMap. Der Informationsverlust je ConceptMap ist gewollt, weil der Code der Spezifikation als weiteres Coding erhalten bleibt. Fasst die Spezifikation mehrere Wirkstoffe in einem Code zusammen, zum Beispiel „Methyl-/Prednisolon“, ist das Ziel der gemeinsame Oberbegriff.

**Version des ATC-Index.** Das Coding nach ATC trägt eine Version. Die Deutschen Basisprofile verlangen sie, und ein ATC-Code ohne Version ist nicht eindeutig, weil der Index jährlich erscheint. Die ConceptMap nach ATC nennt für das Kommentierungsverfahren die Version „2026“, die Transformation überträgt sie in das Coding. Den Versionszyklus der amtlichen deutschen Fassung bestimmt das Bundesinstitut für Arzneimittel und Medizinprodukte (BfArM). Welche Versionen in den Quellsystemen vorkommen und wie ein Versionswechsel in den ConceptMaps nachgezogen wird, ist noch zu analysieren. Die Frage reicht über diesen Leitfaden hinaus: Deutschland braucht für Terminologien eine robuste Versionierungsstrategie, die mindestens für die Patientenversorgung offiziell verbindlich ist. Ein Code mit der Äquivalenz `unmatched` hat kein Ziel. Die Angaben „kein Medikament“ und „keine Infusion“ (`999999`) sind Negativaussagen und erzeugen keine Ressource.

Am Beispiel der Bewusstseinslage zeigt die folgende Tabelle, woher jedes Element der Observation nach dem Profil [aktin-pr-prae-bewusstseinslage](StructureDefinition-aktin-pr-prae-bewusstseinslage.html) stammt.

| Element der Observation | Herkunft |
|---|---|
| `code` | Konstante des Moduls: SNOMED CT 6942003, vom Profil festgelegt |
| `value[x]` | Antwort auf das Feld Bewusstseinslage, übersetzt über die ConceptMap [aktin-cm-prae-bewusstseinslage](ConceptMap-aktin-cm-prae-bewusstseinslage.html) |
| `dataAbsentReason` | Antwort `-1` oder `99`, über die zweite Gruppe derselben ConceptMap |
| `category` (Befundzeitpunkt) | Gruppe, in der das Feld steht: „Erste Messwerte und Befunde“ oder „Abschlussbefunde bei Transport“ |
| `effective[x]` | Antwort auf das Feld „Zeitpunkt Erstbefund“ beziehungsweise „Zeitpunkt Abschlussbefund“ derselben Gruppe |
| `subject`, `encounter` | Person und Einsatz aus dem Hauptskript |
| `status`, `meta.profile`, `category` (Art) | Konstanten des Moduls |
{:.grid}

Das Modul [Befunde](StructureMap-aktin-sm-prae-befunde.html) setzt diese Tabelle um. Sein Kern ist die Unterscheidung zwischen regulärem Wert und Sonderwert:

```
antwort.value : Coding as wertcode where (code != '-1' and code != '99') -> obs.value = create('CodeableConcept') as wert then {
  wertcode -> wert.coding = translate(wertcode, 'http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage', 'Coding') "snomed";
  wertcode -> wert.coding = wertcode "codeDerSpezifikation";
} "wert";

antwort.value : Coding as wertcode where (code = '-1' or code = '99') -> obs.dataAbsentReason = create('CodeableConcept') as grund then {
  wertcode -> grund.coding = translate(wertcode, 'http://aktin.org/fhir/ConceptMap/aktin-cm-prae-bewusstseinslage', 'Coding') "grund";
} "sonderwert";
```

**Das Beispiel Medikation.** Das Notfalleinsatzprotokoll dokumentiert ein Medikament mit einem Code, der Wirkstoff und Applikationsweg verbindet. `1001iv` steht für Fentanyl auf intravenösem Weg. Die Transformation trennt beide Aussagen.

{% include img.html img="Praeklinik-ConceptMap-Medikation.png" caption="Aus einem Code der Spezifikation werden über ConceptMaps Wirkstoff und Applikationsweg einer MedicationAdministration" width="80%" %}

Das Modul [Medikation](StructureMap-aktin-sm-prae-medikation.html) setzt das um. Der folgende Auszug zeigt den Kern: Je Antwort entsteht eine MedicationAdministration. Der Code der Spezifikation bleibt als Coding erhalten, die ConceptMaps [Wirkstoff](ConceptMap-aktin-cm-medikamente-wirkstoff.html) und [ATC](ConceptMap-aktin-cm-medikamente-atc.html) ergänzen den Wirkstoff in SNOMED CT und den ATC-Code, und die ConceptMap [Applikationsweg](ConceptMap-aktin-cm-medikamente-applikationsweg.html) liefert `dosage.route`.

```
antwort.value : Coding as code -> gabe.medication = create('CodeableConcept') as medikament then {
  code -> medikament.coding = code "codeDerSpezifikation";
  code -> medikament.coding = translate(code, 'http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-wirkstoff', 'Coding') "wirkstoff";
  code -> medikament.coding = translate(code, 'http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-atc', 'Coding') "atc";
} "medikament";

antwort -> gabe.dosage as dosierung then {
  antwort.value : Coding as code -> dosierung.route = create('CodeableConcept') as weg then {
    code -> weg.coding = translate(code, 'http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-applikationsweg', 'Coding') "applikationsweg";
  } "weg";
  eintrag.item as angabe where (linkId = 'MedikamentengabeDosis' or linkId = 'InfusionsgabeMenge') then {
    angabe.answer as wert then {
      wert.value as text -> dosierung.text = text "dosisText";
    } "dosisAntwort";
  } "dosisOderMenge";
} "dosierung";
```

**Dosis und Menge.** Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder. Dieser Leitfaden fasst sie je Gabe in einer wiederholbaren Gruppe zusammen, siehe [Korrektur der Modellierung](prehospital.html#korrektur). Die StructureMap liest Dosis oder Infusionsmenge deshalb aus derselben Gruppe wie das Medikament und schreibt sie nach `dosage.text`.

**Gabe im Einsatz oder Vorbehandlung.** Codes mit der Endung `xx` („vorbehandelt mit …“) bezeichnen keine Gabe im Einsatz, sondern eine Vorbehandlung, zum Beispiel eine Dauermedikation. Die StructureMap unterscheidet beide Fälle an der Endung des Codes.

| Antwort | Ressource | Profil |
|---|---|---|
| Code ohne die Endung `xx`, zum Beispiel `1001iv` | MedicationAdministration | [aktin-pr-prae-medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.html) |
| Code mit der Endung `xx`, zum Beispiel `1097xx` | MedicationStatement | [aktin-pr-prae-vorbehandlung](StructureDefinition-aktin-pr-prae-vorbehandlung.html) |
{:.grid}

Bei der Vorbehandlung gibt es keinen Applikationsweg und keinen dokumentierten Zeitpunkt. Die StructureMap setzt deshalb `effective[x]` mit der Extension data-absent-reason.

**Sonderwerte.** Dasselbe Verfahren löst die Sonderwerte der Spezifikation auf. Aus einer Herzfrequenz mit dem Wert `-1` wird eine Observation ohne Wert mit `dataAbsentReason`. Die ConceptMaps der Präklinik führen die Sonderwerte kodierter Felder dafür in einer eigenen Gruppe.

**Zeitpunkt der Befunde.** Die Profile der Vitalparameter verlangen `effective[x]`, FHIR selbst schreibt den Zeitpunkt für Vitalparameter vor. Im Notfalleinsatzprotokoll ist der Zeitpunkt des Erstbefunds und des Abschlussbefunds optional. Die Transformation setzt deshalb eine Ersatzregel um: Ist der Zeitpunkt der Gruppe dokumentiert, steht er in `effective[x]`. Fehlt er, steht dort der Zeitpunkt der Dokumentation aus `QuestionnaireResponse.authored`. Dieser Wert ist eine obere Schranke für den Messzeitpunkt und kein gemessener Zeitpunkt. Die Profile nennen die Ersatzregel im Kommentar zu `effective[x]`.

**Stand.** Das [Hauptskript](StructureMap-aktin-sm-prae-episodenzusammenfassung.html) und vier Module liegen vor: [Vitalparameter](StructureMap-aktin-sm-prae-vitalparameter.html), [Befunde](StructureMap-aktin-sm-prae-befunde.html), [Verdachtsdiagnosen](StructureMap-aktin-sm-prae-verdachtsdiagnosen.html) und [Medikation](StructureMap-aktin-sm-prae-medikation.html). Je Abschnitt des Dokuments gibt es ein Modul. Das Hauptskript erzeugt die [präklinische Episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.html) mit Person, Einsatz, Standort und Notfallepisode und ruft die Module auf. Seinen Aufbau beschreibt die Seite [FHIR Mapping Language Module](fmlmodules.html#hauptskript). Der Abschnitt Verdachtsdiagnosen und die übrigen Befunde und Messwerte folgen. Bei der Medikation ist ein Punkt offen: Das Protokoll kennt keinen Zeitpunkt je Gabe. Die StructureMap setzt vorläufig den Zeitpunkt der Dokumentation.

Die weiteren Elemente der Priorität 1 folgen demselben Muster. Alle Module stehen auf der Seite [FHIR Mapping Language Module](fmlmodules.html). Die Übersicht der Elemente, Zielprofile und Prioritäten steht auf der Seite [Präklinische Notfalldokumentation](prehospital.html).

#### Terminologie-Auswahl

Bei vielen Beobachtungen sind LOINC-Codes vorgesehen, vor allem in den bekannten Bausteinen. So wird Atemfrequenz mit LOINC 9279-1 "Respiratory rate" annotiert. Im Zuge der Förderung der Nutzung von SNOMED-CT wird in den AKTIN-Profilen vielerorts ebenfalls fixe SNOMED-CT Codes zur Annotation genutzt, die sich regelhaft auch in den fachinhaltlichen ART-DECOR Definitionen als Terminologie-Assoziationen wiederfinden.

**SNOMED CT als Referenzterminologie.** SNOMED CT ist die Referenzterminologie der AKTIN Akte „Notfalldokumentation“. Neue Profile legen den Code einer Beobachtung und ihre kodierten Werte in SNOMED CT fest. Eine Ausnahme gilt für abgeleitete Profile: Gibt das Profil, von dem abgeleitet wird, LOINC als primären Code vor und sieht es SNOMED CT als weiteren Code vor oder lässt es ihn zu, dann bleibt LOINC der primäre Code. Das gilt zum Beispiel für die Vitalparameter nach ISiK, bei denen LOINC der Pflichtcode ist. In den neuen Profilen der Präklinik steht ein LOINC-Code als zusätzliches, optionales Coding neben dem SNOMED-CT-Code, wo ein passender Code vorliegt. Die Codes stammen aus dem LOINC-Panel 88677-0, das die DIVI für das MIND-Protokoll eingerichtet hat. Eine zweite Ausnahme gilt für kodierte Werte, für die SNOMED CT kein passendes Konzept führt und eine übernommene Vorgabe LOINC nutzt: Die Lichtreaktion der Pupille trägt die LOINC-Antwortcodes aus den Pupillenprofilen der Medizininformatik-Initiative (MII). SNOMED CT kennt für die Lichtreaktion keine Abstufung „prompt“ und „träge“. Eine dritte Ausnahme gilt, wo der Leitfaden eine Werteliste aus einem Vorbild unverändert übernimmt: Die Pupillenform trägt die LOINC-Antwortcodes der MII, obwohl SNOMED CT mit 421356009 „Pupil round“ und 79017007 „Deformed pupil“ passende Konzepte führt. So bleiben die Angaben mit denen der Intensivmedizin vergleichbar. Gibt es weder in SNOMED CT noch in LOINC einen passenden Code, führt das Code System [AKTIN-Codes für Beobachtungen ohne Standardcode](CodeSystem-aktin-cs-beobachtungen.html) einen eigenen Code.

{% include img.html img="TermAssocBeispiel.png" caption="Mehrere Terminologie-Assoziationen am Beispiel der Atemfrequenz" width="70%" %}

<a name="complieswithprofile"></a>

#### Ableitung, Profile nach Vorbild und `compliesWithProfile`

Ein Profil kann sich auf drei Arten auf ein anderes beziehen. Welche Art der Leitfaden wählt, hängt davon ab, ob das andere Profil eine Aussage des Datensatzes ausschließt.

**Ein abgeleitetes Profil darf nur verschärfen.** Ein Profil mit `baseDefinition` auf ein anderes Profil und `derivation = constraint` übernimmt alle Regeln des Basisprofils. Es kann Kardinalitäten einengen, Werte festlegen und Bindungen verschärfen, aber keine Vorgabe lockern. Ein Pflichtelement bleibt Pflicht, ein Typprofil bleibt bindend. Auch das Hinzufügen von Extensions gilt als Verschärfung, denn es schränkt die offene Liste `extension` des Basisprofils auf bestimmte Extensions ein. Jede Instanz eines abgeleiteten Profils ist damit auch eine gültige Instanz des Basisprofils.

**Zwei Extensions beschreiben Beziehungen ohne Ableitung.** Beide stehen an der StructureDefinition und verweisen auf ein anderes Profil.

* `structuredefinition-imposeProfile` verlangt, dass eine Instanz zusätzlich gegen das genannte Profil gültig ist. Der Validator prüft beide Profile. Die Extension verschärft also, ohne abzuleiten.
* `structuredefinition-compliesWithProfile` sichert zu, dass jede Instanz, die nach dem eigenen Profil gültig ist, auch nach dem genannten Profil gültig ist. Die Extension ist eine Behauptung über das ganze Profil, nicht über typische Instanzen. Sie hat im FHIR Extensions Pack den Status „draft“.

**Eine Transformation verbindet Daten, nicht Profile.** Eine StructureMap in der FHIR Mapping Language überführt Instanzen einer Struktur in Instanzen einer anderen. In diesem Leitfaden überführen die [FML-Module](fmlmodules.html) die QuestionnaireResponse des Notfalleinsatzprotokolls in Ressourcen nach den Profilen der Präklinik (siehe [Transformation mit der FHIR Mapping Language](#fml)). Über die Beziehung zwischen zwei Profilen sagt eine StructureMap nichts aus.

| Ziel | Mechanismus | Wirkung auf die Regeln |
|---|---|---|
| Vorgaben übernehmen und verschärfen, Extensions ergänzen | Ableitung (`baseDefinition`, `derivation = constraint`) | nur Verschärfung, jede Instanz ist auch nach dem Basisprofil gültig |
| Zwei Profile zugleich verbindlich machen | `imposeProfile` | beide Regelwerke gelten, der Validator prüft beide |
| Ohne Ableitung zusichern, dass jede Instanz auch das andere Profil erfüllt | `compliesWithProfile` | keine Regel wird übernommen, die Zusicherung muss für jede Instanz stimmen |
| Daten aus einer Struktur in eine andere überführen | StructureMap | betrifft Instanzen, nicht Profile |
{:.grid}

**Wie der Leitfaden die Mechanismen einsetzt.** Abgeleitet wird, wo das Vorbild keine Aussage des Datensatzes ausschließt. Das gilt für die meisten Profile auf Basis von ISiK. Wo eine Vorgabe des Vorbilds eine Aussage ausschließt, ist das Profil eigenständig: Es setzt auf dem FHIR-Basistyp auf, übernimmt die Festlegungen des Vorbilds und lockert nur die hinderliche Vorgabe. Ein Beispiel ist die Glasgow Coma Scale: Das Notfalleinsatzprotokoll kennt „nicht untersucht“, ISiKGCS verlangt einen Wert. Welche Profile eigenständig sind, nach welchem Vorbild und mit welcher Begründung, steht unter [Ableitung von ISiK und eigene Profile nach dem Vorbild von ISiK und MII](profiles.html#ableitung-von-isik-und-eigene-profile-nach-dem-vorbild-von-isik-und-mii).

**Die eigenständigen Profile tragen kein `compliesWithProfile`.** Die Extension würde zusichern, dass jede Instanz auch das Vorbild erfüllt. Für ein gelockertes Profil ist das falsch: Eine Glasgow Coma Scale ohne Wert ist nach dem eigenen Profil gültig, nach ISiKGCS nicht. Richtig ist die schwächere Aussage, die jedes dieser Profile in seinem Zweck (`purpose`) nennt: Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach dem Vorbild gültig. `imposeProfile` kommt ebenfalls nicht in Frage, denn es würde die gelockerte Vorgabe wieder verbindlich machen.

**Wo `compliesWithProfile` tragen würde.** Ein eigenständiges Profil, das nichts lockert, könnte seine Verträglichkeit mit der Extension maschinenlesbar erklären. Im Leitfaden 2.0.0 gibt es kein solches Profil. Vor dem ersten Einsatz ist zu prüfen, ob der IG Publisher die Zusicherung prüft.

**Die Abweichungen sind eine Rückmeldung.** Die Liste der eigenständigen Profile ist zugleich die Liste der begründeten Abweichungen von ISiK, der MII und den Deutschen Basisprofilen. Sie ist als Eingabe für deren Weiterentwicklung und für die kommenden Kernprofile gedacht.

