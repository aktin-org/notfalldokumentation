### Logical Models

FHIR Logical Models sind abstrakte Modelle, die in FHIR verwendet werden, um Datenstrukturen zu definieren und die Anforderungen an Datenstrukturen für Implementierungen zu dokumentieren. Sie sind nicht an eine bestimmte FHIR-Ressource oder ein bestimmtes Datentyp gebunden, sondern dienen als Grundlage für die Erstellung von FHIR-Profilen und Implementation Guides.

Die logischen Modelle sind direkt aus den modellierten ART-DECOR-Szenarien abgeleitet:

* Szenario [Registermeldung Transitionsversion](scenarios.html#notaufnahmeregister) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2026) und Datenelementen aus dem Datensatz **Notfalldokumentation**, zur Verwendung in der **Episodenzusammenfassung Notaufnahmeregister**. Die frühere Transaktion Notaufnahmeregister (2.16.840.1.113883.2.6.60.3.4.48) ist abgelöst.
* Szenario [Präklinische Notfalldokumentation](scenarios.html#praeklinik) mit den Transaktionen **Erfassung Notfalleinsatzprotokoll** und **MIND-Export** und Datenelementen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1**, Version 7.1.2 (7.1 R2).

Jedes logische Modell ist vollständig aus genau einer Transaktion abgeleitet: Elemente, Reihenfolge und Kardinalitäten entsprechen der Transaktion.

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for sd_hash in site.data.structuredefinitions | sort: "title" -%}
{%- assign sd = sd_hash[1] -%}
{%- if sd.kind == "logical" -%}
<tr>
  <td><a href="{{sd.path}}">{{sd.name}}</a></td>
  <td><strong>{{sd.title}}</strong><p></p>{{sd.description}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
</tbody>
</table>
### Mappings

Die Mappings enthalten den Zusammenhang zwischen den Elementen eines ART-DECOR Szenarios (hier auch aufgelistet als FHIR Logical Model) und den zugehörigen AKTIN FHIR Profilen und Elementen.

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>ART-DECOR Szenario / Logical Model</strong></td>
<td><strong>Mapping</strong></td>
</tr>
</thead>
<tbody>
  <tr>
  <td>Notaufnahmeregister Transitionsversion</td>
  <td><a href="ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.html">Concept Map</a></td>
	</tr>
</tbody>
</table>

### Bundle- und Composition-Profile

Eine **Composition** ist ein Satz  Informationen mit Gesundheitsbezug, die in einem einzigen logischen Dokument zusammengefasst sind, das eine einzige zusammenhängende Aussage enthält, seinen eigenen Kontext etabliert und über eine klinische Bestätigung hinsichtlich des Urhebers der Aussage verfügt. 

Eine Komposition definiert zwar die Struktur, enthält jedoch nicht den Inhalt selbst: Der vollständige Inhalt eines Dokuments ist vielmehr in einem **Bundle** enthalten, dessen erste enthaltene Ressource die Composition ist.

Hier finden sich die Dokument-Spezifikationen für die AKTIN-Akte Notfalldokumentation. Dieses Dokument ist im Prinzip eine Zusammenführung aller Informationen, die in der Akte für diesen Patienten und für diese Episode erfasst sind. Deswegen sprechen wir von einer Episodenzusammenfassung (siehe [Notaufnahme](emergencydepartment.html#episodenzusammenfassung-statt-registermeldung)). Das Dokument kommt im Prinzip einem Entlassbrief gleich. In diesem Zusammenhang wurden die europäischen Arbeiten zum Discharge Report berücksichtigt, obwohl diese zum jetzigen Zeitpunkt noch nicht ganz abgeschlossen sind. Das Verhältnis zum Hospital Discharge Report von HL7 Europe beschreibt die Seite [Notaufnahme](emergencydepartment.html#hdr).

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td>Typ</td>
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for sd_hash in site.data.structuredefinitions -%}
{%- assign sd = sd_hash[1] -%} 
{%- if sd.kind == "resource" and sd.type == "Bundle" -%}
<tr>
  <td>Bundle</td>
  <td><a href="{{sd.path}}">{{sd.name}}</a></td>
  <td><strong>{{sd.title}}</strong><p></p>{{sd.description}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
{% for sd_hash in site.data.structuredefinitions -%}
{%- assign sd = sd_hash[1] -%} 
{%- if sd.kind == "resource" and sd.type == "Composition" -%}
<tr>
  <td>Composition</td>
  <td><a href="{{sd.path}}">{{sd.name}}</a></td>
  <td><strong>{{sd.title}}</strong><p></p>{{sd.description}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
</tbody>
</table>

### Questionnaire-Profile

Die Questionnaire-Definitionen dienen den Registerauszügen (Exports) und werden aus den verfügbaren Daten der AKTIN-Akte Notfalldokumentation vorbefüllt (pre-populate) und können bei Bedarf interaktiv ergänzt werden. Das Questionnaire **Erfassung Notfalleinsatzprotokoll** gehört zum Szenario [Präklinische Notfalldokumentation](scenarios.html#praeklinik) und bildet die Erfassung im Primärsystem des Einsatzteams ab.

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for qq_hash in site.data.questionnaires -%} {%- assign qq = qq_hash[1] -%} 
<tr>
  <td><a href="{{qq.path}}"><strong>{{qq.name}}</strong></a></td>
  <td>{{qq.description}}</td>
</tr>
{%- endfor -%}
</tbody>
</table>

### Resource-Profile

Diese ist die Liste der AKTIN-spezifischen FHIR-Profile, die nicht oder nicht vollständig durch die existierenden Profile (bekannte Bausteine) abgedeckt werden.

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
<td><strong>Name</strong></td>
<td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for sd_hash in site.data.structuredefinitions -%} {%- assign sd = sd_hash[1] -%} 
{%- if sd.kind == "resource" and sd.abstract == false -%}
<tr>
  <td><a href="{{sd.path}}">{{sd.name}}</a></td>
  <td><strong>{{sd.title}}</strong><p></p>{{sd.description}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
</tbody>
</table>
### Modellierungsentscheidungen ab Version 2.0.0

Die folgenden Entscheidungen betreffen die Profile des Szenarios [Notaufnahme](emergencydepartment.html).

#### Ableitung von ISiK und eigene Profile nach dem Vorbild von ISiK und MII

**Abgeleitet wird, wo die Ableitung nichts ausschließt.** Wo die Informationssysteme im Krankenhaus (ISiK) ein passendes Profil bereitstellen und keine seiner Vorgaben eine Aussage des Datensatzes ausschließt, sind die AKTIN-Profile ab Version 2.0.0 davon abgeleitet. Eine Instanz, die einem solchen AKTIN-Profil entspricht, ist damit zugleich eine gültige ISiK-Instanz. Das betrifft:

* die Vitalparameter Atemfrequenz, Blutdruck, Herzfrequenz, Körperkerntemperatur und Sauerstoffsättigung,
* Diagnose, Allergie und Unverträglichkeit, Schwangerschaftsstatus, Aufenthalt und Versicherungsverhältnis,
* die Medikationsgabe und die Medikationsinformation,
* die ärztliche Rolle im Aufenthalt, abgeleitet von ISiKRolleImKrankenhaus.

**Wo eine Vorgabe eine Aussage des Datensatzes ausschließt, ist das Profil eigenständig.** Es setzt auf dem FHIR-Basistyp auf, übernimmt die Festlegungen des Vorbilds und lockert nur die hinderliche Vorgabe. Umgehungen über Extensions an leeren Elementen gibt es nicht.

| Profile | Vorbild | Abweichung | Begründung |
|---|---|---|---|
| Prozeduren der Diagnostik (CT Kopf, CT HWS, CT Thorax, CT Abdomen, CT- bzw. MR- bzw. DS-Angiographie, Röntgen-Thorax, Röntgen-Becken, Röntgen-Wirbelsäule, MRT und Röntgen allgemein) und die Isolation | ISiKProzedur | `performed[x]` ist 0..1 statt 1..1 und nur bei `completed` Pflicht | Der Datensatz kennt die Antworten „nein“ und „unbekannt“. Für sie gibt es keinen Durchführungszeitpunkt. |
| [Glasgow Coma Scale](StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.html) | ISiKGCS und ScoreDE_GCS der Deutschen Basisprofile | `value[x]` ist 0..1 statt 1..1, ohne Wert ist `dataAbsentReason` Pflicht | Das Notfalleinsatzprotokoll kennt die Angaben „nicht untersucht“ und „nicht beurteilbar“. |
| [Medikamenten- und Infusionsgabe (Präklinik)](StructureDefinition-aktin-pr-prae-medikationsgabe.html) | ISiKMedikationsVerabreichung | `dosage.dose` ohne das Typprofil MedicationQuantityDoseForm, das Wert, System und Code verlangt | Dosis und Infusionsmenge sind im Notfalleinsatzprotokoll Freitext oder fehlen. FHIR R4 verlangt eine Dosis, sobald der Applikationsweg angegeben ist. Ist keine Menge lesbar, trägt die Dosis deshalb die Angabe, dass der Wert unbekannt ist. |
| [Pupillenweite](StructureDefinition-aktin-pr-pupillenweite.html), [Pupillenreaktion](StructureDefinition-aktin-pr-pupillenreaktion.html), [Pupillensymmetrie (Präklinik)](StructureDefinition-aktin-pr-prae-pupillensymmetrie.html) und [Pupillenform (Präklinik)](StructureDefinition-aktin-pr-prae-pupillenform.html) | Pupillenprofile der MII, Modul Intensivmedizin: Pupillengröße, direkte Lichtreaktion, Pupillensymmetrie und Pupillenform | Der Wert darf neben dem Code der MII den Code des Datensatzes als weiteres Coding führen. `category` darf neben der Art der Beobachtung den Befundzeitpunkt tragen. | Der Code des Datensatzes soll nachvollziehbar bleiben. Die Präklinik unterscheidet Erstbefund und Abschlussbefund. Die Profile der MII schließen beides aus. Die Klammer aus neun Observations, die das MII-Profil „Pupillenbefund“ verlangt, ist nicht übernommen. |
{:.grid}

Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach dem Vorbild gültig: eine Prozedur mit Durchführungszeitpunkt, eine GCS mit Wert. Die Zusage gilt für diese Profile aber nicht mehr allgemein. Die Abweichungen sind auch als Rückmeldung für die Weiterentwicklung der deutschen Basisprofile und der kommenden Kernprofile gedacht.

Eigene Profile bleiben außerdem dort bestehen, wo ISiK kein Gegenstück bietet. Das gilt unter anderem für die Anforderungen (ServiceRequest), die Beschwerden bei Vorstellung nach CEDIS, die Allergie als Freitext, den Patienten sowie für Bundle und Composition.

#### Übernommene Vorgaben im Überblick

Wo eine Vorgabe bereits vorliegt, übernimmt dieser Leitfaden sie. Die Tabelle nennt, was aus welcher Vorgabe stammt.

| Vorgabe | Übernommen | Art der Übernahme |
|---|---|---|
| ISiK der gematik, Paket `de.gematik.isik` 6.0.0 | Vitalparameter, Diagnose, Allergie und Unverträglichkeit, Schwangerschaftsstatus, Aufenthalt, Versicherungsverhältnis, Medikationsgabe, Medikationsinformation, Rolle im Krankenhaus | Ableitung. Für Prozeduren, Glasgow Coma Scale und die Medikamentengabe der Präklinik eigenes Profil nach Vorbild, siehe oben. |
| Medizininformatik-Initiative (MII), Modul Intensivmedizin, Pupillenprofile im Paket `de.gematik.isik` 6.0.0 | Codes der Beobachtungen für Pupillengröße (363953003), direkte Lichtreaktion (45832002), Pupillensymmetrie (301942005) und Pupillenform (363954009). Werte der Pupillengröße in SNOMED CT (eng, mittel, weit), der Lichtreaktion und der Form als LOINC-Antwortcodes, der Symmetrie in SNOMED CT. Wertelisten für die Seitenangabe, die Symmetrie und die Form. | Eigenes Profil nach Vorbild. Die Wertelisten für Seitenangabe, Symmetrie und Form sind unverändert gebunden. |
| Deutsche Basisprofile, Paket `de.basisprofil.r4` 1.6.0 | ScoreDE_GCS als Vorbild der Glasgow Coma Scale. Namensräume und Code Systeme, zum Beispiel für den ATC-Index. | Eigenes Profil nach Vorbild, Verwendung der Namensräume |
| Hospital Discharge Report von HL7 Europe | Abschnittscodes der Episodenzusammenfassung, soweit sie passen | Übernahme der Codes, kein abgeleitetes Profil. Siehe [Verhältnis zum Hospital Discharge Report](emergencydepartment.html#hdr). |
| LOINC-Panel 88677-0 der DIVI für das MIND-Protokoll | LOINC-Codes als zusätzliches, optionales Coding an den Beobachtungen der Präklinik | Übernahme der Codes |
| LOINC-Codes aus NEMSIS | Dokumenttyp und Abschnittscodes der präklinischen Episodenzusammenfassung, wo der Inhalt nur im Rettungsdienst vorkommt | Übernahme der Codes |
{:.grid}

Quellen der ISiK-Festlegungen, auf die sich die Profile dieses Leitfadens stützen:

* gematik: ISiK, Paket `de.gematik.isik` in der Version 6.0.0, von dem die Profile abgeleitet sind
* [gematik: ISiK ICU, Stufe 5, Version 5.2.0, Festlegungen](https://simplifier.net/guide/isik-icu-stufe-5/Einfuehrung/Festlegungen?version=5.2.0)
* [gematik: ISiK ICU 6.0.0, Artefakte](https://gemspec.gematik.de/ig/fhir/isik/icu/6.0.0/artifacts-isik.html), darunter die Pupillenprofile der MII

#### Ja, nein und unbekannt bei durchgeführten Prozeduren

Der Datensatz fragt bei mehreren Untersuchungen, ob sie durchgeführt wurden, etwa „Wurde ein selektives Kopf-CT durchgeführt?“. Die Antwort wird über `Procedure.status` übermittelt, gebunden an das ValueSet [Status einer Prozedur (Ja / Nein / Unbekannt)](ValueSet-aktin-vs-prozedur-status.html):

| Antwort im Datensatz | `Procedure.status` | `Procedure.performed[x]` |
|---|---|---|
| ja | `completed` | Zeitpunkt oder Zeitraum der Durchführung |
| nein | `not-done` | entfällt |
| unbekannt | `unknown` | entfällt |
{:.grid}

Die Antwort „nein“ wird bei durchgeführten Prozeduren ausdrücklich übermittelt und nicht aus dem Fehlen einer Ressource geschlossen. Eine fehlende Procedure kann sonst sowohl „nicht durchgeführt“ als auch „nicht übertragen“ bedeuten. Eine fehlende Procedure gilt daher als „nicht dokumentiert“.

`performed[x]` ist optional. Bei `not-done` und `unknown` gibt es keinen Durchführungszeitpunkt, das Element entfällt. Eine Invariante sichert die Regel ab:

* **aktin-proc-1**: Bei `completed` muss `performed[x]` einen Wert haben.

Die Beispiel-Instanz [Kopf-CT nicht durchgeführt](Procedure-BeispielCTKopfNichtDurchgefuehrt.html) zeigt die Antwort „nein“.

Für die Isolation gilt dieselbe Abbildung. Der Grund der Isolation ist verpflichtend, außer bei `not-done` oder `unknown` (Invariante **aktin-iso-1**). Das [Beispiel zu Storyboard 2](Bundle-aktin-beispiel-transitionsversion-storyboard2.html) enthält eine nicht durchgeführte Isolation.

#### Anforderungen

Für Anforderungen (ServiceRequest, etwa EKG, BGA, Sonographie, Mikrobiologie und Röntgen-Thorax) gilt eine andere Regel: Eine vorhandene ServiceRequest bedeutet „angefordert“, eine fehlende ServiceRequest bedeutet „nicht angefordert“. Ein ausdrückliches „nein“ ist hier nicht vorgesehen.

### Prototypen-Profile

*AKTIN-spezifische Profile, für spätere Nutzung*

**Hinweis**: Diese Profile gehören noch nicht zu diesem Implementerungsleitfaden und sind nicht dazu gedacht, implementiert zu werden. Sie machen deutlich, welche weiteren AKTIN-spezifischen Profile vorbereitet sind. Sie fußen zum Teil auf den bekannten Bausteinen wie ISiKProzedur etc.).

Sie dienen dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung der Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten. Die Profile können in zukünftigen Leitfäden formal aufgenommen werden.

<table style="border-collapse: collapse; width: 100%" border="1" >
<thead>
<tr style="text-align: left;">
  <td><strong>Name</strong></td>
  <td><strong>Beschreibung</strong></td>
</tr>
</thead>
<tbody>
{% for sd_hash in site.data.structuredefinitions -%} {%- assign sd = sd_hash[1] -%} 
{%- if sd.kind == "resource" and sd.abstract == true -%}
<tr>
  <td><a href="{{sd.path}}">{{sd.name}}</a></td>
  <td><strong>{{sd.title}}</strong><p></p>{{sd.description}}</td>
</tr>
{%- endif -%}
{%- endfor -%}
</tbody>
</table>

### Beispiele

Storyboards und Beispiel-Instanzen stehen auf der Seite [Beispiele](examples.html).
