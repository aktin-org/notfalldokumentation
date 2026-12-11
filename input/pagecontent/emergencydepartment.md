### Notaufnahme: Hintergrund und Umsetzung

Diese Seite fasst zusammen, was der Leitfaden zur Dokumentation in der Notaufnahme sagt: die Herkunft des Datensatzes, den Stand der Implementierungen, den Weg von den CDA-Leitfäden zu FHIR und die Transaktion des Szenarios. Die Datenelemente der Transaktion stehen auf der Seite [Datenmodelle und Szenarien](scenarios.html#notaufnahme). Das zweite Szenario des Leitfadens beschreibt die Seite [Präklinische Notfalldokumentation](prehospital.html).

#### Der Datensatz Notaufnahme und seine Geschichte

Der Datensatz **Notaufnahme** mit seinen abgeleiteten Szenarios hat eine lange Geschichte. Als Papierbögen wurde der Kerndatensatz mit den Modulen Basis, Überwachung, Konsil und Trauma entworfen und 2010 durch das Präsidium der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI) konsentiert.

Im bereits erwähnten AKTIN-Projekt wurden ab 2013 *digitale Dokumentationsmodule* für das Nationale Notaufnahmeregister entwickelt.

Neben dem **Datensatz** für das Basismodul und das Traumamodul wurden auch **semantische Annotationen** vorgenommen. Die semantische Kodierung erfolgte mit LOINC, ICD10, OPS etc. sowie proprietären Codes. Während der Laufzeit des Projekts konnte die Eignung von SNOMED CT mit einer "Forschungslizenz" evaluiert werden. Da bis zum Ende des Projekts aber noch keine Mitgliedschaft Deutschlands bei SNOMED International bestand, mussten die SNOMED CT Codes zunächst wieder "auf Eis" gelegt und durch andere Codes ersetzt werden.

Seinerzeit wurden schließlich **Leitfäden auf der Basis der HL7 Clinical Document Architecture Release 2 (CDA)** definiert, abgestimmt und veröffentlicht. Der entwickelte HL7-CDA Implementierungsleitfaden für das Basismodul wurde in einem öffentlichen Abstimmungsverfahren im Interoperabilitätsforum positiv bewertet und erstmals im November 2015 veröffentlicht. Im Mai 2017 wurde auch das HL7-CDA des Traumamodul im Abstimmungsverfahren positiv bewertet und veröffentlicht.

{% include img.html img="Aktinhistory.png" caption="Bisherige Datensätze, Szenarien und Leitfäden (Basis der HL7 Clinical Document Architecture CDA)" width="70%" %}

#### Heutige Implementierungen und Infrastrukturen

Die Spezifikationen sind mittlerweile in 102 universitären und nicht-universitären Notaufnahmen implementiert, die an die AKTIN-Infrastruktur angeschlossen sind. 75 von ihnen stellen Daten für Forschungszwecke zur Verfügung. Mit Ausnahme von Brandenburg, Hamburg und Bremen sind Kliniken aus allen Bundesländern im AKTIN-Notaufnahmeregister vertreten. Der Anschluss weiterer Kliniken ist geplant ([Netzwerk Universitätsmedizin: Wer ist schon dabei?](https://www.netzwerk-universitaetsmedizin.de/forschung/aktin/notaufnahmen/wer-ist-schon-dabei), abgerufen am 11.12.2026).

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

{% include img.html img="CDA-Dokument-Aufbau.png" caption="Aufbau des CDA-Dokuments und Sektionen der Transitionsversion" width="80%" %}

{% include img.html img="Transitionsversion-CDA-Generationen.png" caption="Die Transitionsversion verbindet Sektionen aus CDA Basis 2017 mit Ergänzungen aus der Episodenzusammenfassung" width="80%" %}

#### Episodenzusammenfassung statt Registermeldung

Der [Technische Hintergrund](technicalbackground.html#registermeldung-vs-episodenzusammenfassung) unterscheidet die klassische Registermeldung von der Zusammenfassung einer Versorgungsepisode. Für das Notaufnahmeregister gilt:

Tatsächlich kommt im Fall des hier fokussierten Szenarios "Notaufnahmeregister" wegen des bereits erwähnten Konzepts, dass die Informationen so wie in der Versorgung entstanden in einem lokalen Data Warehouse (DWH) abgespeichert und zu gegebener Zeit lokal ausgewertet werden, eher einer **Zusammenfassung einer Versorgungsepisode** gleich, wie beispielsweise eine *Arztbrief* oder ein *Entlassbrief*. Daher zielen die Leitfäden für das Notaufnahmeregister auf eine **Episodenzusammenfassung** für das Notaufnahmeregister ab.

<a name="hdr"></a>
#### Verhältnis zum Hospital Discharge Report von HL7 Europe

Die Episodenzusammenfassung kommt einem Entlassbrief gleich. HL7 Europe erarbeitet mit dem [Hospital Discharge Report (HDR)](https://build.fhir.org/ig/hl7-eu/hdr/) einen Leitfaden für Entlassberichte im europäischen Rahmen. Er beruht auf den logischen Modellen von Xt-EHR und soll eine Grundlage des European EHR Exchange Format für Entlassberichte nach der EHDS-Verordnung bilden. Der HDR liegt als Version 1.0.0 mit dem Status „trial-use“ vor und wird weiter fortgeschrieben. Die folgende Einordnung bezieht sich auf den Stand vom Oktober 2026.

**Gemeinsamkeiten.** Beide Spezifikationen beschreiben ein FHIR-Dokument auf der Grundlage von FHIR R4: ein Bundle, dessen erste Ressource eine Composition ist. Beide verlangen genau eine Patientin oder einen Patienten und genau einen Aufenthalt, und beide gliedern den Inhalt in Abschnitte mit LOINC-Codes. Sechs Abschnitte tragen in beiden Spezifikationen denselben Code.

**Unterschiede.** Die Episodenzusammenfassung ist kein abgeleitetes Profil des HDR, sondern ein spezieller Entlassbrief für die Notaufnahme.

* Der Dokumenttyp ist verschieden: LOINC 97663-9 (Emergency department Discharge summary) gegenüber LOINC 34105-7 (Hospital Discharge summary). Das ist gewollt und kennzeichnet den speziellen Entlassbrief.
* Der HDR verlangt einen der Abschnitte „Discharge summary“ (18842-5) oder „Hospital course“ (8648-8). Die Episodenzusammenfassung kennt keinen der beiden.
* Die Einträge des HDR verweisen auf die europäischen Basisprofile von HL7 Europe. Die Profile dieses Leitfadens sind dagegen von ISiK abgeleitet und nicht von den europäischen Basisprofilen. Nach Aussage der gematik werden perspektivisch alle ISiK-Profile an die europäischen Profile angeglichen. Damit nähern sich auch die Profile dieses Leitfadens den europäischen Profilen an.
* Der HDR richtet sich auf die Entlassung aus dem Krankenhaus. Abschnitte für Zuweisung, Transportmittel und Ersteinschätzung, die für die Notaufnahme kennzeichnend sind, gibt es dort nicht. Das steht einer Überführung nicht entgegen: Die Abschnitte des HDR sind offen geschnitten, weitere Abschnitte sind also erlaubt.

| Abschnitt der Episodenzusammenfassung | LOINC | Entsprechung im HDR | LOINC | Verhältnis |
|---|---|---|---|---|
| Vitalparameter und Scores | 8716-3 | Vital signs | 8716-3 | gleicher Code |
| Allergien | 48765-2 | Allergies and intolerances | 48765-2 | gleicher Code |
| Tetanusschutz | 11369-6 | Immunizations | 11369-6 | gleicher Code, enger gefasst |
| Diagnostik | 30954-2 | Significant medical test results | 30954-2 | gleicher Code |
| Weiteres Procedere | 18776-5 | Plan of care | 18776-5 | gleicher Code |
| Medikamentöse Therapie | 87232-5 | Pharmacotherapy | 87232-5 | gleicher Code, ab Version 2.0.0 |
| Abschlussdiagnosen | 11300-1 | Diagnostic summary | 11535-2 | inhaltlich entsprechend, anderer Code |
| Prozeduren und Maßnahmen | 29554-3 | Significant procedures | 10185-7 | inhaltlich entsprechend, anderer Code |
| Notfallanamnese | 10164-2 | Hospital admission evaluation, Patient health history | 67851-6, 11329-0 | teilweise entsprechend |
| Verlegung und Entlassung | 67661-9 | Discharge details | 8650-4 | teilweise entsprechend |
| Schwangerschaft | 10162-6 | keine eigene Entsprechung | | |
| Zuweisung | 11293-8 | keine | | nur Notaufnahme |
| Transportmittel | 11459-5 | keine | | nur Notaufnahme |
| Ersteinschätzung | 11283-9 | keine | | nur Notaufnahme |
| Addendum | 55107-7 | keine | | |
{:.grid}

Nur der HDR kennt eigene Abschnitte für Warnhinweise, den funktionellen Status, körperliche Befunde, Medizinprodukte und Implantate, die Problemliste, die Entlassmedikation, die Synthese und Anhänge. Die modifizierte Rankin-Skala, im HDR ein Fall für den funktionellen Status, steht in der Episodenzusammenfassung bei den Vitalparametern und Scores.

**Abschnittscodes.** Für den Abschnitt „Medikamentöse Therapie“ übernimmt die Episodenzusammenfassung ab Version 2.0.0 den Code des HDR: 87232-5 (Medication administration.brief) statt bisher 29549-3 (Medication administered Narrative). Das ist eine Änderung gegenüber der Version 1.0.0. Implementierungen, die diesen Abschnitt bereits erzeugen oder auswerten, müssen den Code anpassen.

Zwei Abschnitte behalten bewusst ihren eigenen Code.

| Abschnitt | Code der Episodenzusammenfassung | Code im HDR | Begründung |
|---|---|---|---|
| Abschlussdiagnosen | 11300-1 (ED diagnosis) | 11535-2 (Diagnostic summary) | Der eigene Code benennt die Diagnose der Notaufnahme und ist damit genauer als der HDR-Code, der für die Diagnosen bei Entlassung aus dem Krankenhaus steht. |
| Prozeduren und Maßnahmen | 29554-3 (Procedure Narrative) | 10185-7 (Hospital discharge procedures Narrative) | Der HDR-Code bezieht sich dem Wortlaut nach auf die Entlassung aus dem Krankenhaus und passt nicht zu einer ambulanten Episode in der Notaufnahme. Der eigene Code benennt Prozeduren ohne diesen Bezug und bleibt gegenüber der Version 1.0.0 unverändert. |
{:.grid}

Beide Abschnitte sind im HDR nicht verpflichtend (Kardinalität 0..1), und die Abschnitte des HDR sind offen geschnitten. Die abweichenden Codes stehen einer Überführung deshalb nicht entgegen. In einem HDR gelten die beiden Abschnitte allerdings als zusätzliche Abschnitte und nicht als „Diagnostic summary“ beziehungsweise „Significant procedures“. Ein System, das Diagnosen oder Prozeduren nur unter dem HDR-Code sucht, findet sie dort nicht.

**Folgerung.** Eine Episodenzusammenfassung lässt sich in einen HDR überführen, ist aber nicht ohne Weiteres konform dazu. Für eine formale Konformität sind zwei Schritte nötig: ein Abschnitt zum Verlauf, den der HDR verlangt, und die Vereinbarkeit der Eintragsprofile mit den europäischen Basisprofilen, die mit der Angleichung von ISiK zu erwarten ist. Dazu kommt der Dokumenttyp, der als Kennzeichen des speziellen Entlassbriefs bewusst abweicht. Diese Schritte sind sinnvoll, sobald der HDR abgeschlossen ist und feststeht, wie Deutschland ihn umsetzt.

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

#### Quellen

**Datensatz und Register**

* Walcher F, Kulla M, Klinger S, Röhrig R, Wyen H, Bernhard M et al.: Standardized documentation in emergency departments with the core dataset of the DIVI (Artikel in deutscher Sprache). Unfallchirurg 2012;115(5):457-463. [doi:10.1007/s00113-012-2220-1](https://doi.org/10.1007/s00113-012-2220-1)
* Brammen D, Greiner F, Kulla M, Otto R, Schirrmeister W, Thun S et al.: AKTIN – The German Emergency Department Data Registry – real-time data from emergency medicine. Implementation and first results from 15 emergency departments with focus on Federal Joint Committee's guidelines on acuity assessment (Artikel in deutscher Sprache). Med Klin Intensivmed Notfmed 2022;117(1):24-33. [doi:10.1007/s00063-020-00764-2](https://doi.org/10.1007/s00063-020-00764-2)
* Hörster AC, Kulla M, Brammen D, Lefering R: Potential for the survey of quality indicators based on a national emergency department registry. A systematic literature search (Artikel in deutscher Sprache). Med Klin Intensivmed Notfmed 2018;113(5):409-417. [doi:10.1007/s00063-016-0180-x](https://doi.org/10.1007/s00063-016-0180-x)
* Reng M, Koster J, Schunk D, Fabrizio M, Bonigut M, Dittmar MS, Prückner S, Bax SN, Walcher F, Blaschke S: Einheitliche Präklinische Notfalldokumentation in Deutschland und Herstellung der Interoperabilität zum Datensatz Notaufnahme. DIVI Notfalleinsatzprotokoll und MIND Version 7.0. Notfall + Rettungsmedizin 2026. [doi:10.1007/s10049-026-01792-9](https://doi.org/10.1007/s10049-026-01792-9)
* [HL7 Europe: Hospital Discharge Report, Version 1.0.0 (trial-use), laufende Fassung](https://build.fhir.org/ig/hl7-eu/hdr/)
* [AKTIN publications website](https://aktin.art-decor.pub): Datensätze, Szenarien und CDA-Leitfäden der AKTIN Notfalldokumentation aus ART-DECOR

**Infrastruktur und Umsetzung**

* Kombeiz A, Hoy W, Hüning S, Heidemeyer H, Triefenbach L, Sacic N, Schirrmeister W, Walcher F, Brammen D, Röhrig R, Majeed RW, Bienzeisler J: Implementation report of the AKTIN Software Framework for federated health data networks in emergency care. NPJ Digit Med 2026;9(1), online veröffentlicht am 09.12.2026. [doi:10.1038/s41746-026-03527-z](https://doi.org/10.1038/s41746-026-03527-z)
* Blasini R, Majeed RW, Beck J, Michel-Backofen A: Design and Implementation of a FHIR-Based Data Infrastructure from Hospital Information Systems to the German Emergency Department Data Admission Registry AKTIN. Stud Health Technol Inform 2025;327:693-697. [doi:10.3233/SHTI250437](https://doi.org/10.3233/SHTI250437)
* Kombeiz A, Bienzeisler J, Ehrentreich S, Röhrig R, Majeed RW: Local Approval Processes in a Federated and Distributed Research Infrastructure – Lessons Learned from the AKTIN-Project. Stud Health Technol Inform 2023;302:362-363. [doi:10.3233/SHTI230141](https://doi.org/10.3233/SHTI230141)
* [AKTIN@NUM: Betrieb einer AKTIN-Infrastruktur und des Notaufnahmeregisters](https://www.netzwerk-universitaetsmedizin.de/projekte/aktinnum), Netzwerk Universitätsmedizin
* [AKTIN im Netzwerk Universitätsmedizin: Wer ist schon dabei?](https://www.netzwerk-universitaetsmedizin.de/forschung/aktin/notaufnahmen/wer-ist-schon-dabei), Stand der angeschlossenen Notaufnahmen, abgerufen am 11.12.2026

**Nutzung der Registerdaten, Beispiele**

* Otto R, Blaschke S, Schirrmeister W, Drynda S, Walcher F, Greiner F: Length of stay as quality indicator in emergency departments: analysis of determinants in the German Emergency Department Data Registry (AKTIN registry). Intern Emerg Med 2022;17(4):1199-1209. [doi:10.1007/s11739-021-02919-1](https://doi.org/10.1007/s11739-021-02919-1)
* Boender TS, Cai W, Schranz M, Kocher T, Wagner B, Ullrich A et al.: Using routine emergency department data for syndromic surveillance of acute respiratory illness, Germany, week 10 2017 until week 10 2021. Euro Surveill 2022;27(27). [doi:10.2807/1560-7917.ES.2022.27.27.2100865](https://doi.org/10.2807/1560-7917.ES.2022.27.27.2100865)
* Schranz M, Rupprecht M, Aigner A, Benning L, Schlump C, Charfeddine N et al.: Establishing Syndromic Surveillance of Acute Coronary Syndrome, Myocardial Infarction, and Stroke: Registry Study Based on Routine Data From German Emergency Departments. JMIR Public Health Surveill 2025;11:e66218. [doi:10.2196/66218](https://doi.org/10.2196/66218)

<p> </p>
