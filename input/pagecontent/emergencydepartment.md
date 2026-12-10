### Notaufnahme: Hintergrund und Umsetzung

Diese Seite fasst zusammen, was der Leitfaden zur Dokumentation in der Notaufnahme sagt: die Herkunft des Datensatzes, den Stand der Implementierungen, den Weg von den CDA-Leitfäden zu FHIR und die Transaktion des Szenarios. Die Datenelemente der Transaktion stehen auf der Seite [Datenmodelle und Szenarien](scenarios.html#notaufnahme). Das zweite Szenario des Leitfadens beschreibt die Seite [Präklinische Notfalldokumentation](prehospital.html).

#### Der Datensatz Notaufnahme und seine Geschichte

Der Datensatz **Notaufnahme** mit seinen abgeleiteten Szenarios hat eine lange Geschichte. Als Papierbögen wurde der Kerndatensatz mit den Modulen Basis, Überwachung, Konsil und Trauma entworfen und 2010 durch das Präsidium der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI) konsentiert.

Im bereits erwähnten AKTIN-Projekt wurden ab 2013 *digitale Dokumentationsmodule* für das Nationale Notaufnahmeregister entwickelt.

Neben dem **Datensatz** für das Basismodul und das Traumamodul wurden auch **semantische Annotationen** vorgenommen. Die semantische Kodierung erfolgte mit LOINC, ICD10, OPS etc. sowie proprietären Codes. Während der Laufzeit des Projekts konnte die Eignung von SNOMED CT mit einer "Forschungslizenz" evaluiert werden. Da bis zum Ende des Projekts aber noch keine Mitgliedschaft Deutschlands bei SNOMED International bestand, mussten die SNOMED CT Codes zunächst wieder "auf Eis" gelegt und durch andere Codes ersetzt werden.

Seinerzeit wurden schließlich **Leitfäden auf der Basis der HL7 Clinical Document Architecture Release 2 (CDA)** definiert, abgestimmt und veröffentlicht. Der entwickelte HL7-CDA Implementierungsleitfaden für das Basismodul wurde in einem öffentlichen Abstimmungsverfahren im Interoperabilitätsforum positiv bewertet und erstmals im November 2015 veröffentlicht. Im Mai 2017 wurde auch das HL7-CDA des Traumamodul im Abstimmungsverfahren positiv bewertet und veröffentlicht.

{% include img.html img="Aktinhistory.png" caption="Bisherige Datensätze, Szenarien und Leitfäden (Basis der HL7 Clinical Document Architecture CDA)" width="70%" %}

#### Heutige Implementierungen und Infrastrukturen

Die Spezifikationen sind mittlerweile in etwa 60 universitären und nicht-universitären Notaufnahmen im gesamten Bundesgebiet implementiert. Im Rahmen des Netzwerk Universitätsmedizin (NUM) AKTIN2.0 Vorhabens sind weitere Anbindungen von Notaufnahmen ab 2025 geplant, mit der die Zahl auf über 70-90 angebundene Notaufnahmen ansteigen soll.

{% include img.html img="Aktinkarte.png" caption="Übersicht über die an AKTIN angeschlossenen universitären und nicht-universitären Notaufnahmen im gesamten Bundesgebiet" width="50%" %}

> **Auszug aus "Betrieb einer AKTIN-Infrastruktur und des Notaufnahmeregisters" AKTIN@NUM**
>
> In der AKTIN-Infrastruktur werden Daten aus den jeweiligen Dokumentationssystemen über eine standardisierte Schnittstelle (HL7 CDA) kontinuierlich an ein lokales Data-Warehouse (DWH) übertragen. Im DWH gespeichert, stehen die Daten für die verschiedenen Anwendungen zur Verfügung und bleiben dabei primär im Verantwortungsbereich und unter der Kontrolle der jeweiligen Einrichtung. Anfragen zu spezifischen Forschungsfragen werden den DWHs über einen Broker zur Verfügung gestellt. Gibt die Einrichtung ihre Daten für eine spezifische Anfrage frei, werden diese in einem Aggregator gesammelt erfasst und im Trusted Research Environment aufgearbeitet.“
>
> – aus [AKTIN@NUM](https://www.netzwerk-universitaetsmedizin.de/projekte/aktinnum) – Betrieb einer AKTIN-Infrastruktur und des Notaufnahmeregisters.

Die resultierenden Routinedaten dienen der Qualitätssicherung, Public Health Surveillance und Versorgungsforschung in der Akut- und Notfallmedizin, Echtzeitforschung mit dem AKTIN-Register, für Pandemieradar und Notaufnahmeberichte, um nur einige Aspekte zu nennen. Schließlich kann auch die Gesundheitspolitik Nutzen für eine moderne und bedarfsgerechte Krankenhausversorgung daraus ziehen.

Mittlerweile stellt AKTIN@NUM eine Infrastruktur für Echtzeitforschung und Überwachung im Gesundheitswesen dar, speziell in der Notfall- und Akutmedizin. Die Entwicklung und Pflege von Dokumentations- und Interoperabilitätsstandards im Bereich der Akut- und Notfallmedizin sowie eine technische und organisatorische Plattform auf Basis dieser Standards wird weiter vorangetrieben.

Weitere Informationen zur Forschungsinfrastruktur AKTIN@NUM, zur Umsetzung und dem Projekt-Setup sowie den resultierenden Mehrwerten finden sich auf den Seiten des Netzwerks Universitätsmedizin. 

Näheres findet sich auch auf den Webseiten des AKTIN e. V., insbesondere die bisherige Umsetzung und der bei Sektion Notfalldokumentation der DIVI.

#### Weiterentwicklungen

Die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI) hat in vergangenen Jahren den zugrundeliegende Datensatz konsolidiert und mit dem Datensatz für Notaufnahme-Dokumentationssysteme Stand November 2019 eine weitere Version als **Notaufnahmeprotokoll V2020** veröffentlicht, die weitere Aspekte der Notfallversorgung definitorisch aufgenommen hat.

Die neue **Notfalldokumentation 2025** der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin (DIVI) e.V. und des Aktionsbündnis Informations- und Kommunikations-Technologie in Intensiv- und Notfallmedizin (AKTIN) e. V. beschreibt die Notfallaufnahme einschließlich Weiterbehandlung beziehungsweise Verbleib der Patientinnen und Patienten. Den präklinischen Bereich enthält sie noch nicht. Er ist im harmonisierten Datensatz DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1 beschrieben, siehe [Präklinische Notfalldokumentation](prehospital.html). Beide Datensätze werden vorerst getrennt geführt. Mit der Fortschreibung zur **Notfalldokumentation 2030** wird der präklinische Bereich aufgenommen, sodass ein umfassender Datensatz für Notfallbehandlungen entsteht. Dieser Leitfaden behandelt beide Bereiche schon jetzt so, als stammten sie aus einem einzigen Datensatz. Bis 2030 sind weitere fachinhaltliche Konsolidierungen geplant.

Als ersten wichtigen Schritt, die Notfalldokumentation 2025 in der Fläche zum Einsatz zu bringen, ist die Bereitstellung der Interoperabilitätsstandards für Datenformate mit den zugehörigen Terminologien

- für das **Szenario Notaufnahmeregister** als **Episodenzusammenfassung Notaufnahme** als FHIR Document Bundle sowie
- die aus dem *Szenario Notaufnahmeregister* als **Szenario Nokeda** abgeleitete **Registermeldung Nokeda** für das RKI als Questionnaire/QuestionnaireResponse sowie 
- eine ebenfalls aus dem *Szenario Notaufnahmeregister* abgeleitete Questionnaire/QuestionnaireResponse zur **Ersteinschätzung**, die zunächst eher eine lehrenden Character hat. 

Es ist geplant, dass die Episodenzusammenfassung Notaufnahme erweitert wird und in den kommenden Monaten und Jahren weitere Registermeldungen folgen.

#### Vom CDA-Leitfaden zu den FHIR-Definitionen

Bereits Anfang des Jahres 2024 wurde ein Kommentierungsverfahren zum **Szenario Notaufnahmeregister** mit den erweiterten Datensatzdefinitionen durchgeführt, welches vor allem von den fachlich-inhaltlichen Expertinnen und Experten begleitet wurde.

Seit August 2024 liegt nun die **technische Umsetzung mit Datenformaten und Terminologien** mit folgender Sammlungen von Artefakten vor:

- das Update des Implementierungsleitfadens der Spezifikation für das **Notaufnahmeregister 2025 CDA** **Episodenzusammenfassung Notaufnahmeregister** auf der Basis der Clinical Document Architecure (CDA) als natürliche Fortschreibung der bestehenden CDA-Implementierungen für den vereinfachten Übergang zur ergänzten Spezifikation,
- die zugehörigen Updates zu den zu verwendeten **Terminologien** (Value Sets, Code Systeme) zum Einsatz für Implementierungen des Notaufnahmeregisters 2025.

Mit dem hier vorgelegten **FHIR-Implementierungsleitfaden** wird eine Sammlung der Fast Healthcare Interoperability Resources **FHIR-Profile** für das Notaufnahmeregister zur Kommentierung bereitgestellt. Diese Profile sind nun in eine erste umfassende Version des FHIR Implementierungsleitfaden eingebunden, können für neue Implementierungen genutzt werden und stellen die Migration in die FHIR-Welt dar.

#### Episodenzusammenfassung statt Registermeldung

Der [Technische Hintergrund](technicalbackground.html#registermeldung-vs-episodenzusammenfassung) unterscheidet die klassische Registermeldung von der Zusammenfassung einer Versorgungsepisode. Für das Notaufnahmeregister gilt:

Tatsächlich kommt im Fall des hier fokussierten Szenarios "Notaufnahmeregister" wegen des bereits erwähnten Konzepts, dass die Informationen so wie in der Versorgung entstanden in einem lokalen Data Warehouse (DWH) abgespeichert und zu gegebener Zeit lokal ausgewertet werden, eher einer **Zusammenfassung einer Versorgungsepisode** gleich, wie beispielsweise eine *Arztbrief* oder ein *Entlassbrief*. Daher zielen die Leitfäden für das Notaufnahmeregister auf eine **Episodenzusammenfassung** für das Notaufnahmeregister ab.

#### Transaktion Notaufnahmeregister Transitionsversion

Das Szenario Notaufnahme enthält in diesem Leitfaden die Transaktion **Notaufnahmeregister Transitionsversion** (2026) auf Grundlage des Datensatzes Notfalldokumentation. Sie löst die frühere Transaktion Notaufnahmeregister der Gruppe Registermeldungen ab.

* Die Datenelemente mit Kardinalität und Konformanz zeigt die [Lesesicht der Transaktion](scenarios.html#notaufnahmeregister).
* Aus der Transaktion ist das logische Modell [Notaufnahmeregister Transitionsversion 2026](StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.html) abgeleitet.
* Die [ConceptMap](ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.html) ordnet jedes Element den Profilen zu.
* Das Dokument selbst beschreiben die [Bundle- und Composition-Profile](profiles.html#bundle--und-composition-profile).

#### Profile, Modellierungsentscheidungen und Beispiele

Die Profile des Szenarios stehen unter [Profile und Beispiele](profiles.html). Dort sind auch die [Modellierungsentscheidungen ab Version 2.0.0](profiles.html#modellierungsentscheidungen-ab-version-200) beschrieben: die Ableitung von ISiK, die Abbildung von ja, nein und unbekannt bei durchgeführten Prozeduren und die Regel für Anforderungen. Zwei Storyboards und das Beispiel zur Transitionsversion finden sich bei den [Beispiel-Instanzen](profiles.html#beispiel-instanzen).

#### Registermeldungen

Aus den Daten der Notaufnahme werden Registermeldungen als Questionnaires abgeleitet, zum Beispiel die Registermeldung NoKeda. Sie stehen unter [Registermeldungen](registrymessages.html).

<p> </p>
