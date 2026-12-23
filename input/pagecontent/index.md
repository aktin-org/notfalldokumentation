### AKTIN Notfalldokumentation

Dieser Implementierungsleitfaden und die Sammlung von weiteren FHIR-Artefakten ist im Rahmen des "AKTIN e.V. - Aktionsbündnis zur Verbesserung der Kommunikations- und Informationstechnologie in der Intensiv- und Notfallmedizin" (AKTIN) zusammengestellt. Das übergeordnete Ziel ist, für die Verbesserung der Dokumentation in der Notfallmedizin FHIR-Profile zur Verwendung im Versorgungskontext zur Verfügung zu stellen. Dieser Leitfaden fokussiert zunächst auf die **AKTIN Akte „Notfalldokumentation“**, die als Episodenzusammenfassung der Notfallbehandlung in der Notaufnahme fungiert und einen ersten Bestandteil der AKTIN Akte darstellt. Neben diesem ersten Dokument kann man sich in der AKTIN Akte in Zukunft weitere Dokumente, granulare Ressourcen-Netzwerke, Operatoren usw. vorstellen.

Die [Einleitung](introduction.html) gibt Aufschluss über das Rationale der AKTIN-Initiative.

Der [Technische Hintergrund](technicalbackground.html) erläutert die momentane Zielsetzung dieses Implementierungsleitfadens und der Sammlung von weiteren FHIR-Artefakten.

Der Leitfaden umfasst zwei Szenarien. Die Seite [Notaufnahme](emergencydepartment.html) beschreibt Hintergrund und Umsetzung für die Notaufnahme, die Seite [Präklinische Notfalldokumentation](prehospital.html) für das DIVI-Notfalleinsatzprotokoll und den MIND. Die Datenelemente der Transaktionen beider Szenarien stehen unter [Datenmodelle und Szenarien](scenarios.html).

Schließlich finden sich die technischen Artefakte, also [Profile](profiles.html), [Beispiele](examples.html), [Extensions](extensions.html), [Registermeldungen nebst Beispielen](registrymessages.html) und [Terminologien](terminology.html) auf weiteren zusammenfassenden Seiten.

<div class="alert alert-danger" role="alert" markdown="1">
**Hinweis für Kommentierende**

Dieser Leitfaden ist Gegenstand des Kommentierungsverfahrens Notfalldokumentation 2026/2027, Teil 5, von HL7 Deutschland. Es umfasst das Update des FHIR-Implementierungsleitfadens zur Transitionsversion 2026 für das Notaufnahmeregister, die Registermeldungen und, neu, die FHIR-Spezifikationen zur präklinischen Notfallversorgung.

Vorausgegangen sind Kommentierungsverfahren zum fachinhaltlichen Szenario Notaufnahmeregister mit den erweiterten Datensatzdefinitionen, zum CDA-Implementierungsleitfaden Notaufnahmeregister Transitionsversion und zum FHIR-Implementierungsleitfaden mit demselben fachlichen Inhalt als FHIR-Dokument. Daran schließen sich nun das Update dieses FHIR-Leitfadens und die Ergänzung um die präklinische Notfallversorgung an.

Den FHIR-Spezifikationen zur präklinischen Notfallversorgung liegt der harmonisierte Datensatz MIND und DIVI-Notfalleinsatzprotokoll 7.1 zugrunde, der seit September 2026 vorliegt. Er ist das Ergebnis der Zusammenarbeit zwischen MIND und der DIVI und ist abgestimmt mit dem TraumaRegister DGU, dem Reanimationsregister und dem Notfallregister Bayern. Die formale Modellierung des DIVI/MIND Datensatzes 7.1.2 (7.1 R2) wurde in diesem Leitfaden ausdrücklich angepasst, zur Begründung siehe [Korrekturen am originalen DIVI/MIND-Datensatz und an seinen Wertelisten](prehospital.html#korrektur).

Die Fachinhalte sind als FHIR-Questionnaires abgebildet. Hinzu kommen mögliche Extraktionen der klinisch relevanten Daten als FHIR-Ressourcen mit der FHIR Mapping Language (FML) und mit ConceptMaps. Die Ressourcen sind für die AKTIN Akte „Notfalldokumentation“ und für das jeweilige Krankenhausinformationssystem bestimmt. In diesem Kommentierungsdurchgang sind die klinisch relevanten Daten der Priorität 1 als FHIR-Ressourcen entsprechend umgesetzt und zum Teil sind die FML-Dateien hinterlegt. Die weiteren Prioritätsstufen erfolgen nach der fünften Kommentierungswelle.

Das Verfahren richtet sich auf die technische Spezifikation der Notfalldokumentation und die zugehörigen Terminologien. Zur Kommentierung dieses eher technischen Teils ist jede und jeder aufgerufen. Technische Expertinnen und Experten sind ausdrücklich eingeladen.

**Terminologische Expertise ist besonders gefragt.** Die Profile der präklinischen Notfallversorgung ordnen die Codes der Spezifikation Konzepten aus SNOMED CT zu. Diese Zuordnungen sind fachlich vorgeprüft und stehen in diesem Verfahren zum Peer-Review. Kommentare von Terminologie-Expertinnen und -Experten zu den [Zuordnungen nach SNOMED CT](prehospital.html#snomed-zuordnungen) und den zugehörigen ConceptMaps sind deshalb ausdrücklich erbeten.

</div>




### Autoren

#### Fachinhaltliche Modelle

{% include authors.html img="Aktin-logo.png" caption="AKTIN e.V. - Aktionsbündnis zur Verbesserung der Kommunikations- und Informationstechnologie in der Intensiv- und Notfallmedizin, c/o Uniklinik RWTH Aachen, Institut für Medizinische Informatik, Aachen" %}

{% include authors.html img="Divi-logo.png" caption="Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI), Berlin" %}

{% include authors.html img="Dgina-logo.png" caption="Deutsche Gesellschaft Interdisziplinäre Notfall- und Akutmedizin e. V. (DGINA), Berlin" %}

#### Datenmodellierung ART-DECOR, Terminologien und FHIR Profilierung

Dr. Kai Heitmann, Heitman Consulting and Services, Beelitz

#### Unterstützende Organisationen 

{% include authors.html img="Hl7neu-logo.png" caption="HL7 Deutschland e. V., Berlin, Köln" %}

{% include authors.html img="Adot-logo.jpg" caption="ART-DECOR Open Tools GmbH, Berlin" %}

### Dependency Table

{% include dependency-table.xhtml %}

### Globals Table

{% include globals-table.xhtml %}

### Cross Version Analysis

{% include cross-version-analysis.xhtml %}

### Source and Download

[GitHub Repository](https://github.com/aktin-org/notfalldokumentation)

**Download**: You can download this implementation guide in the [NPM package](https://confluence.hl7.org/display/FHIR/NPM+Package+Specification) format from [here](../package.tgz). All files are listed on the [Downloads](downloads.html) page.

### Intellectual Property Statements und Lizenzen

This document is licensed under Creative Commons "No Rights Reserved" ([CC0](https://creativecommons.org/publicdomain/zero/1.0/)).

HL7®, HEALTH LEVEL SEVEN®, FHIR® and the FHIR <img src="icon-fhir-16.png" style="float: none; margin: 0px; padding: 0px; vertical-align: bottom"/>&reg; are trademarks owned by Health Level Seven International, registered with the United States Patent and Trademark Office.

This implementation guide contains and references intellectual property owned by third parties ("Third Party IP"). Acceptance of these License Terms does not grant any rights with respect to Third Party IP. The licensee alone is responsible for identifying and obtaining any necessary licenses or authorizations to utilize Third Party IP in connection with the specification or otherwise.

Die Lesesicht der Szenarien auf der Seite [Szenarien](scenarios.html) verwendet Symbole aus den [Material Design Icons](https://pictogrammers.com/library/mdi/) von Pictogrammers (Version 7.4.47, npm-Paket @mdi/js). Die Symbole stehen unter der [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

{% include ip-statements.xhtml %}

<p> </p>