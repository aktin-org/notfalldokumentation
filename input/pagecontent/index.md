### AKTIN Notfalldokumentation

Dieser Implementierungsleitfaden und die Sammlung von weiteren FHIR-Artefakten ist im Rahmen des "AKTIN e.V. - Aktionsbündnis zur Verbesserung der Kommunikations- und Informationstechnologie in der Intensiv- und Notfallmedizin" (AKTIN) zusammengestellt. Das übergeordnete Ziel ist, für die Verbesserung der Dokumentation in der Notfallmedizin FHIR-Profile zur Verwendung im Versorgungskontext zur Verfügung zu stellen. Dieser Leitfaden fokussiert zunächst auf die **AKTIN Akte „Notfalldokumentation“**, die als Episodenzusammenfassung der Notfallbehandlung in der Notaufnahme fungiert und einen ersten Bestandteil der AKTIN Akte darstellt. Neben diesem ersten Dokument kann man sich in der AKTIN Akte in Zukunft weitere Dokumente, granulare Ressourcen-Netzwerke, Operatoren usw. vorstellen.

Die [Einleitung](introduction.html) gibt Aufschluss über das Rationale der AKTIN-Initiative.

Der [Technische Hintergrund](technicalbackground.html) erläutert die momentane Zielsetzung dieses Implementierungsleitfadens und der Sammlung von weiteren FHIR-Artefakten.

Der Leitfaden umfasst zwei Szenarien. Die Seite [Notaufnahme](emergencydepartment.html) beschreibt Hintergrund und Umsetzung für die Notaufnahme, die Seite [Präklinische Notfalldokumentation](prehospital.html) für das DIVI-Notfalleinsatzprotokoll und den MIND. Die Datenelemente der Transaktionen beider Szenarien stehen unter [Datenmodelle und Szenarien](scenarios.html).

Schließlich finden sich die technischen Artefakte, also [Profile und Beispiele](profiles.html), [Extensions](extensions.html), [Registermeldungen nebst Beispielen](registrymessages.html) und [Terminologien](terminology.html) auf weiteren zusammenfassenden Seiten.

<div class="note-to-balloters">
Im Vorfeld dieses Kommentierungsverfahrens gab es zahlreichen Input von verschiedener Seite zu den "Previews" der AKTIN Akte Notfalldokumentation und FHIR Profilen sowie Terminologien. Dafür danken wir allen Kommentatoren. Die Diskussionen hierzu finden sich im Ballotportal von HL7 Deutschland.
<p/>
Dies ist das zweite Kommentierungsverfahren auf der Basis des komplett definierten FHIR Dokuments <strong>Episodenzusammenfassung Notfalldokumentation</strong> und den aufgeführten <strong>Registermeldungen</strong> <i>Ersteinschätzung</i> und <i>NoKeda</i>.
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

**Download**: You can download this implementation guide in the [NPM package](https://confluence.hl7.org/display/FHIR/NPM+Package+Specification) format from [here](package.tgz).

### Intellectual Property Statements und Lizenzen

This document is licensed under Creative Commons "No Rights Reserved" ([CC0](https://creativecommons.org/publicdomain/zero/1.0/)).

HL7®, HEALTH LEVEL SEVEN®, FHIR® and the FHIR <img src="icon-fhir-16.png" style="float: none; margin: 0px; padding: 0px; vertical-align: bottom"/>&reg; are trademarks owned by Health Level Seven International, registered with the United States Patent and Trademark Office.

This implementation guide contains and references intellectual property owned by third parties ("Third Party IP"). Acceptance of these License Terms does not grant any rights with respect to Third Party IP. The licensee alone is responsible for identifying and obtaining any necessary licenses or authorizations to utilize Third Party IP in connection with the specification or otherwise.

Die Lesesicht der Szenarien auf der Seite [Szenarien](scenarios.html) verwendet Symbole aus den [Material Design Icons](https://pictogrammers.com/library/mdi/) von Pictogrammers (Version 7.4.47, npm-Paket @mdi/js). Die Symbole stehen unter der [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

{% include ip-statements.xhtml %}

<p> </p>