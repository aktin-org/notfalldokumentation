# Profile und Beispiele - AKTIN Notfalldokumentation v2.0.0

## Profile und Beispiele

### Logical Models

FHIR Logical Models sind abstrakte Modelle, die in FHIR verwendet werden, um Datenstrukturen zu definieren und die Anforderungen an Datenstrukturen für Implementierungen zu dokumentieren. Sie sind nicht an eine bestimmte FHIR-Ressource oder ein bestimmtes Datentyp gebunden, sondern dienen als Grundlage für die Erstellung von FHIR-Profilen und Implementation Guides.

Die logischen Modelle sind direkt aus den modellierten ART-DECOR-Szenarien abgeleitet:

* Szenario [Registermeldung Transitionsversion](scenarios.md#notaufnahmeregister) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2026) und Datenelementen aus dem Datensatz **Notfalldokumentation**, zur Verwendung in der **Episodenzusammenfassung Notaufnahmeregister**. Die frühere Transaktion Notaufnahmeregister (2.16.840.1.113883.2.6.60.3.4.48) ist abgelöst.
* Szenario [Präklinische Notfalldokumentation](scenarios.md#praeklinik) mit den Transaktionen **Erfassung Notfalleinsatzprotokoll** und **MIND-Export** und Datenelementen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1**, Version 7.1.2 (7.1 R2).

Jedes logische Modell ist vollständig aus genau einer Transaktion abgeleitet: Elemente, Reihenfolge und Kardinalitäten entsprechen der Transaktion.

| | |
| :--- | :--- |
| **Name** | **Beschreibung** |
| [AKTIN_LM_Erfassung_Notfalleinsatzprotokoll](StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.md) | **Erfassung Notfalleinsatzprotokoll 7.1 (Logisches Modell)**Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) und allen 262 Datenelementen in 18 Gruppen und 3 Untergruppen aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Felder mit Sonderwerten im Wertebereich behalten den Datentyp des Messwerts. Die Untergruppen Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang sind eine Ergänzung der Modellierung: Sie halten zusammengehörige Angaben zusammen, die in der Spezifikation getrennte Mehrfachfelder sind. |
| [AKTIN_LM_MIND_Export](StructureDefinition-aktin-lm-mind-export.md) | **MIND-Export 7.1 (Logisches Modell)**Szenario Präklinische Notfalldokumentation (ART-DECOR-Szenario DIVI-Notfalleinsatzprotokoll und MIND, Transaktionsgruppe 2.16.840.1.113883.2.6.60.9.4.12) mit der Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) und den 123 Datenelementen der MIND-Sicht aus dem Datensatz **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3), Version 7.1.2 (7.1 R2). Die Elementnamen sind die Feldnamen der Spezifikation. Im Export ist jedes Feld befüllt, deshalb haben alle Elemente die Mindestkardinalität 1. Medikamente und Infusionen stehen in den Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe. |
| [AKTIN_LM_Notaufnahmeregister_Transitionsversion](StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.md) | **Notaufnahmeregister Transitionsversion 2026 (Logisches Modell)**Szenario Registermeldung Transitionsversion (Transaktionsgruppe 2.16.840.1.113883.2.6.60.3.4.61) mit der Transaktion **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60) und Datenelementen aus dem Datensatz **Notfalldokumentation**. Die Meldung an das Notaufnahmeregister entsteht zunächst als Dokument (CDA-Template 1.2.276.0.76.3.1.195.10.93, als FHIR-Dokument die Episodenzusammenfassung Notaufnahmeregister). |

### Mappings

Die Mappings enthalten den Zusammenhang zwischen den Elementen eines ART-DECOR Szenarios (hier auch aufgelistet als FHIR Logical Model) und den zugehörigen AKTIN FHIR Profilen und Elementen.

| | |
| :--- | :--- |
| **ART-DECOR Szenario / Logical Model** | **Mapping** |
| Notaufnahmeregister Transitionsversion | [Concept Map](ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.md) |

### Bundle- und Composition-Profile

Eine **Composition** ist ein Satz Informationen mit Gesundheitsbezug, die in einem einzigen logischen Dokument zusammengefasst sind, das eine einzige zusammenhängende Aussage enthält, seinen eigenen Kontext etabliert und über eine klinische Bestätigung hinsichtlich des Urhebers der Aussage verfügt.

Eine Komposition definiert zwar die Struktur, enthält jedoch nicht den Inhalt selbst: Der vollständige Inhalt eines Dokuments ist vielmehr in einem **Bundle** enthalten, dessen erste enthaltene Ressource die Composition ist.

Hier finden sich die Dokument-Spezifikationen für die AKTIN-Akte Notfalldokumentation. Dieses Dokument ist im Prinzip eine Zusammenführung aller Informationen, die in der Akte für diesen Patienten und für diese Episode erfasst sind. Deswegen sprechen wir von einer Episodenzusammenfassung (siehe [Notaufnahme](emergencydepartment.md#episodenzusammenfassung-statt-registermeldung)). Das Dokument kommt im Prinzip einem Entlassbrief gleich. In diesem Zusammenhang wurden die europäischen Arbeiten zum Discharge Report berücksichtigt, obwohl diese zum jetzigen Zeitpunkt noch nicht ganz abgeschlossen sind. Das Verhältnis zum Hospital Discharge Report von HL7 Europe beschreibt die Seite [Notaufnahme](emergencydepartment.md#hdr).

| | | |
| :--- | :--- | :--- |
| Typ | **Name** | **Beschreibung** |
| Bundle | [AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister](StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.md) | **Bundle (Episodenzusammenfassung Notaufnahmeregister)**Bundle für Informationen zu einer Behandlungsepisode in der Notaufnahme. |
| Bundle | [AKTIN_PR_prae_bundle_episodenzusammenfassung](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md) | **Bundle (Präklinische Episodenzusammenfassung)**Dokument-Bundle der präklinischen Episodenzusammenfassung. Erste Ressource ist die Composition. |
| Composition | [AKTIN_PR_episodenzusammenfassung_notaufnahmeregister](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) | **Composition (Episodenzusammenfassung Notaufnahmeregister)**Informationen zu einer Behandlungsepisode in der Notaufnahme. Zusammenfassung im Rahmen des Notaufnahmeregisters von AKTIN als FHIR Dokument. |
| Composition | [AKTIN_PR_prae_episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md) | **Composition (Präklinische Episodenzusammenfassung)**Klinisch relevante Angaben aus einem Notfalleinsatz des Rettungsdienstes als FHIR-Dokument. Die präklinische Episodenzusammenfassung ist das Ergebnis der Transformation einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll. Sie umfasst vorerst die Elemente der Priorität 1. |

### Questionnaire-Profile

Die Questionnaire-Definitionen dienen den Registerauszügen (Exports) und werden aus den verfügbaren Daten der AKTIN-Akte Notfalldokumentation vorbefüllt (pre-populate) und können bei Bedarf interaktiv ergänzt werden. Das Questionnaire **Erfassung Notfalleinsatzprotokoll** gehört zum Szenario [Präklinische Notfalldokumentation](scenarios.md#praeklinik) und bildet die Erfassung im Primärsystem des Einsatzteams ab.

| | |
| :--- | :--- |
| **Name** | **Beschreibung** |
| [**AKTIN_Erfassung_Notfalleinsatzprotokoll**](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md) | Erfassung aller 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Datensatz: DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Abgeleitet aus der ART-DECOR-Transaktion „Erfassung Notfalleinsatzprotokoll“ (2.16.840.1.113883.2.6.60.9.4.13). |
| [**Beispiel_Registermeldung_Ersteinschatzung**](Questionnaire-aktin-qq-ersteinschatzung.md) | AKTIN Registermeldung als Questionnaire: Ersteinschätzung, Beispiel nicht zur Implementierung. Szenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) als kleine Beispiel-Registermeldung. Entwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und Kommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg und dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland. |
| [**AKTIN_Registermeldung_NoKeda**](Questionnaire-aktin-qq-nokeda.md) | AKTIN Registermeldung als Questionnaire: NoKeda. Szenario mit Datenelementen aus dem Datensatz Notfalldokumentation (2025) zur Übermittlung der Daten für NoKeda. Entwickelt durch die Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI), das Aktionsbündnis für Informations- und Kommunikationstechnologie in Intensiv- und Notfallmedizin (AKTIN), die Universität Magdeburg und dem RWTH Aachen, dem Robert-Koch-Institut (RKI) und HL7 Deutschland. |

### Resource-Profile

Diese ist die Liste der AKTIN-spezifischen FHIR-Profile, die nicht oder nicht vollständig durch die existierenden Profile (bekannte Bausteine) abgedeckt werden.

| | |
| :--- | :--- |
| **Name** | **Beschreibung** |
| [AKTIN_PR_kostentrager](StructureDefinition-aktin-kostentrager.md) | **Kostenträger (AKTIN)**Hauptkostenträger des Falles bei gesetzlicher Krankenversicherung, auf Basis von ISiKVersicherungsverhaeltnisGesetzlich |
| [AKTIN_PR_abschlussdiagnose](StructureDefinition-aktin-pr-abschlussdiagnose.md) | **Abschlussdiagnose (AKTIN)**Abschlussdiagnose der Notaufnahme auf Basis von ISiKDiagnose (ISiK 6.0.0) |
| [AKTIN_PR_allergie](StructureDefinition-aktin-pr-allergie.md) | **Allergie (AKTIN)**Allergie oder Unverträglichkeit des Patienten als Freitext mit optional codiertem Agens |
| [AKTIN_PR_antibiotikaallergie](StructureDefinition-aktin-pr-antibiotikaallergie.md) | **Antibiotikaallergie (AKTIN)**Abgeleitete Angabe, ob eine Allergie gegen Antibiotika besteht (Datenelement 21598) |
| [AKTIN_PR_aufenthalt](StructureDefinition-aktin-pr-aufenthalt.md) | **Aufenthalt (AKTIN)**Aufenthalt in der Notaufnahme. |
| [AKTIN_PR_beschwerden_bei_vorstellung_cedis](StructureDefinition-aktin-pr-beschwerden-bei-vorstellung-cedis.md) | **Beschwerden bei Vorstellung CEDIS (AKTIN)**Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. Version CEDIS-PCL Version 5.1 |
| [AKTIN_PR_bga_angefordert](StructureDefinition-aktin-pr-bga-angefordert.md) | **BGA angefordert (AKTIN)**Wurde eine BGA angefordert? |
| [AKTIN_PR_bundle_episodenzusammenfassung_notaufnahmeregister](StructureDefinition-aktin-pr-bundle-episodenzusammenfassung-notaufnahmeregister.md) | **Bundle (Episodenzusammenfassung Notaufnahmeregister)**Bundle für Informationen zu einer Behandlungsepisode in der Notaufnahme. |
| [AKTIN_PR_ct_abdomen_durchgefuhrt](StructureDefinition-aktin-pr-ct-abdomen-durchgefuhrt.md) | **CT Abdomen durchgeführt (AKTIN)**Wurde ein selektives CT des Abdomens durchgführt? |
| [AKTIN_PR_ct_bzw_mr_bzw_dsangiographie](StructureDefinition-aktin-pr-ct-bzw-mr-bzw-dsangiographie.md) | **CT- bzw. MR- bzw. DS-Angiographie (AKTIN)**Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden? |
| [AKTIN_PR_ct_hws_durchgefuhrt](StructureDefinition-aktin-pr-ct-hws-durchgefuhrt.md) | **CT HWS durchgeführt (AKTIN)**Wurde ein selektives CT der Halswirbelsäule durchgeführt? |
| [AKTIN_PR_ct_kopf_durchgefuhrt](StructureDefinition-aktin-pr-ct-kopf-durchgefuhrt.md) | **CT Kopf durchgeführt (AKTIN)**Wurde ein selektives Kopf-CT durchgeführt? |
| [AKTIN_PR_ct_thorax_durchgefuhrt](StructureDefinition-aktin-pr-ct-thorax-durchgefuhrt.md) | **CT Thorax durchgeführt (AKTIN)**Wurde ein CT des Thorax durchgeführt? |
| [AKTIN_PR_direkter_arztkontakt](StructureDefinition-aktin-pr-direkter-arztkontakt.md) | **Direkter Arztkontakt (AKTIN)**Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist? |
| [AKTIN_PR_dokumentverweis_praeklinik](StructureDefinition-aktin-pr-dokumentverweis-praeklinik.md) | **Verweis auf das Notfalleinsatzprotokoll (AKTIN)**Verweis der Episodenzusammenfassung der Notaufnahme auf die präklinische Episodenzusammenfassung oder das Notfalleinsatzprotokoll des Rettungsdienstes. Die Notaufnahme wiederholt die präklinischen Angaben nicht, sie verweist auf das Dokument. |
| [AKTIN_PR_edis](StructureDefinition-aktin-pr-edis.md) | **EDIS (AKTIN)**Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system) sowie Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS; wenn keine ED-Spezialanwendung verwendet wird: KIS. |
| [AKTIN_PR_ekg_angefordert](StructureDefinition-aktin-pr-ekg-angefordert.md) | **EKG angefordert (AKTIN)**Wurde ein 12-Kanal-EKG angefordert? |
| [AKTIN_PR_episodenzusammenfassung_notaufnahmeregister](StructureDefinition-aktin-pr-episodenzusammenfassung-notaufnahmeregister.md) | **Composition (Episodenzusammenfassung Notaufnahmeregister)**Informationen zu einer Behandlungsepisode in der Notaufnahme. Zusammenfassung im Rahmen des Notaufnahmeregisters von AKTIN als FHIR Dokument. |
| [AKTIN_PR_ergebnis_der_ersteinschatzung](StructureDefinition-aktin-pr-ergebnis-der-ersteinschatzung.md) | **Ergebnis der Ersteinschätzung (AKTIN)**Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System |
| [AKTIN_PR_esitriage](StructureDefinition-aktin-pr-esitriage.md) | **ESI-Triage (AKTIN)**Triage nach Emergency severity index [ESI] |
| [AKTIN_PR_fahrzeug_des_verunfallten](StructureDefinition-aktin-pr-fahrzeug-des-verunfallten.md) | **Fahrzeug des Verunfallten (AKTIN)**Welches Fahrzeug hat die verunfallte Person gefahren |
| [AKTIN_PR_herkunft_praeklinik](StructureDefinition-aktin-pr-herkunft-praeklinik.md) | **Herkunft aus der Präklinik (AKTIN)**Herkunftsangabe für Ressourcen der Notaufnahme, die aus der präklinischen Dokumentation übernommen wurden. Übernimmt die Notaufnahme eine präklinische Angabe in ihre eigene Dokumentation, zum Beispiel eine Vormedikation, dann entsteht eine eigene Ressource. Die Provenance nennt deren Quelle. |
| [AKTIN_PR_isolation](StructureDefinition-aktin-pr-isolation.md) | **Isolation (AKTIN)**Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden. |
| [AKTIN_PR_kontrastmittelallergie](StructureDefinition-aktin-pr-kontrastmittelallergie.md) | **Kontrastmittelallergie (AKTIN)**Abgeleitete Angabe, ob eine Allergie gegen Kontrastmittel besteht (Datenelement 21599) |
| [AKTIN_PR_manchester_triage_system](StructureDefinition-aktin-pr-manchester-triage-system.md) | **Manchester Triage System (AKTIN)**Triage nach Manchester Triage System |
| [AKTIN_PR_medizinische_begleitung](StructureDefinition-aktin-pr-medizinische-begleitung.md) | **Medizinische Begleitung (AKTIN)**Mit welcher medizinischen Begleitung war das Transportmittel des Gesundheitswesen besetzt |
| [AKTIN_PR_mikrobiologie_angefordert](StructureDefinition-aktin-pr-mikrobiologie-angefordert.md) | **Mikrobiologie angefordert (AKTIN)**Wurde ein Mikrobiologische Untersuchung angefordert? |
| [AKTIN_PR_modified_rankin_scale](StructureDefinition-aktin-pr-modified-rankin-scale.md) | **Modified Rankin Skala (AKTIN)**Score der modifizierten Rankin-Skala (Datenelement 114) |
| [AKTIN_PR_mrt](StructureDefinition-aktin-pr-mrt.md) | **Magnetresonanztomographie (AKTIN)**Durchgeführte Magnetresonanztomographie mit Untersuchungsregion (Datenelemente 20727 und 20726) |
| [AKTIN_PR_notfallepisode](StructureDefinition-aktin-pr-notfallepisode.md) | **Notfallepisode (AKTIN)**Notfallepisode von der präklinischen Versorgung bis zur Notaufnahme. Der Einsatz des Rettungsdienstes und der Aufenthalt in der Notaufnahme verweisen auf dieselbe Episode. Gemeinsamer Schlüssel ist die Einsatznummer. |
| [AKTIN_PR_patient](StructureDefinition-aktin-pr-patient.md) | **Patient (AKTIN)**Demografische Informationen zum Patienten in der Notaufnahme sowie im Notarzt- und Rettungsdiensteinsatz |
| [AKTIN_PR_practitioner_role_physician](StructureDefinition-aktin-pr-practitioner-role-physician.md) | **Rolle (nur Arzt)**Rolle des Gesundheitsdienstleistenden in der Notaufnahme, hier: nur vom Typ Arzt |
| [AKTIN_PR_prae_alter](StructureDefinition-aktin-pr-prae-alter.md) | **Alter (Präklinik)**Alter der Patientin oder des Patienten zum Zeitpunkt des Einsatzes |
| [AKTIN_PR_prae_atmung](StructureDefinition-aktin-pr-prae-atmung.md) | **Atmung (klinisch) (Präklinik)**Klinischer Befund der Atmung im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_bewusstseinslage](StructureDefinition-aktin-pr-prae-bewusstseinslage.md) | **Bewusstseinslage (Präklinik)**Bewusstseinslage im Erstbefund oder Abschlussbefund des Notfalleinsatzes |
| [AKTIN_PR_prae_blutzucker](StructureDefinition-aktin-pr-prae-blutzucker.md) | **Blutzucker (Präklinik)**Blutzuckermessung im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_bundle_episodenzusammenfassung](StructureDefinition-aktin-pr-prae-bundle-episodenzusammenfassung.md) | **Bundle (Präklinische Episodenzusammenfassung)**Dokument-Bundle der präklinischen Episodenzusammenfassung. Erste Ressource ist die Composition. |
| [AKTIN_PR_prae_einsatz](StructureDefinition-aktin-pr-prae-einsatz.md) | **Notfalleinsatz (Präklinik)**Notfalleinsatz des Rettungsdienstes als Bezugspunkt der präklinischen Befunde, Diagnosen und Medikationsgaben |
| [AKTIN_PR_prae_ekg_befund](StructureDefinition-aktin-pr-prae-ekg-befund.md) | **EKG-Befund (Präklinik)**EKG-Befund im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_episodenzusammenfassung](StructureDefinition-aktin-pr-prae-episodenzusammenfassung.md) | **Composition (Präklinische Episodenzusammenfassung)**Klinisch relevante Angaben aus einem Notfalleinsatz des Rettungsdienstes als FHIR-Dokument. Die präklinische Episodenzusammenfassung ist das Ergebnis der Transformation einer QuestionnaireResponse zum Questionnaire Erfassung Notfalleinsatzprotokoll. Sie umfasst vorerst die Elemente der Priorität 1. |
| [AKTIN_PR_prae_etco2](StructureDefinition-aktin-pr-prae-etco2.md) | **etCO₂ unter Beatmung (Präklinik)**Endtidaler CO₂-Partialdruck unter Beatmung im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_extremitaetenbewegung](StructureDefinition-aktin-pr-prae-extremitaetenbewegung.md) | **Kraft der Extremität (Präklinik)**Kraft der Extremitätenbewegung je Extremität im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_hautbefund](StructureDefinition-aktin-pr-prae-hautbefund.md) | **Hautbefund (Präklinik)**Hautbefund im Erstbefund |
| [AKTIN_PR_prae_herzrhythmus](StructureDefinition-aktin-pr-prae-herzrhythmus.md) | **Herzaktion rhythmisch (Präklinik)**Regelmäßigkeit der Herzaktion im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_medikationsgabe](StructureDefinition-aktin-pr-prae-medikationsgabe.md) | **Medikamenten- und Infusionsgabe (Präklinik)**Im Notfalleinsatz verabreichtes Medikament oder verabreichte Infusion nach dem Vorbild von ISiKMedikationsVerabreichung (ISiK 6.0.0) |
| [AKTIN_PR_prae_neurologische_auffaelligkeit](StructureDefinition-aktin-pr-prae-neurologische-auffaelligkeit.md) | **Neurologische Auffälligkeit (Präklinik)**Akute neurologische Auffälligkeit (sNIHSS-EMS, BEFAST) im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_news2](StructureDefinition-aktin-pr-prae-news2.md) | **NEWS2-Score (Präklinik)**NEWS2-Score zu Beginn des Einsatzes |
| [AKTIN_PR_prae_psychischer_zustand](StructureDefinition-aktin-pr-prae-psychischer-zustand.md) | **Psychischer Zustand (Präklinik)**Psychischer Zustand im Erstbefund oder Abschlussbefund |
| [AKTIN_PR_prae_pupillenform](StructureDefinition-aktin-pr-prae-pupillenform.md) | **Pupillenform (Präklinik)**Form der Pupille rechts oder links im Erstbefund des Notfalleinsatzes: entrundet |
| [AKTIN_PR_prae_pupillensymmetrie](StructureDefinition-aktin-pr-prae-pupillensymmetrie.md) | **Pupillensymmetrie (Präklinik)**Seitenvergleich der Pupillen im Erstbefund des Notfalleinsatzes: Anisokorie |
| [AKTIN_PR_prae_qsofa](StructureDefinition-aktin-pr-prae-qsofa.md) | **qSOFA-Score (Präklinik)**qSOFA-Score zu Beginn des Einsatzes |
| [AKTIN_PR_prae_rekapillarisierungszeit](StructureDefinition-aktin-pr-prae-rekapillarisierungszeit.md) | **Rekapillarisierungszeit (Präklinik)**Rekapillarisierungszeit in Sekunden im Erstbefund |
| [AKTIN_PR_prae_schmerz_tolerabel](StructureDefinition-aktin-pr-prae-schmerz-tolerabel.md) | **Schmerz tolerabel (Präklinik)**Subjektiver Bedarf nach einer Schmerztherapie: Schmerz tolerabel oder nicht tolerabel |
| [AKTIN_PR_prae_spo2_raumluft](StructureDefinition-aktin-pr-prae-spo2-raumluft.md) | **SpO₂ bei Raumluft gemessen (Präklinik)**Angabe, ob die Sauerstoffsättigung bei Raumluft oder unter Sauerstoffgabe gemessen wurde |
| [AKTIN_PR_prae_standort](StructureDefinition-aktin-pr-prae-standort.md) | **Standort des Rettungsmittels (Präklinik)**Standort, dem das dokumentierende Rettungsmittel zugeordnet ist, zum Beispiel eine Rettungswache oder ein Notarztstandort. Der Standort ist Autor der präklinischen Episodenzusammenfassung, wenn keine dokumentierende Person genannt ist. |
| [AKTIN_PR_prae_verdachtsdiagnose](StructureDefinition-aktin-pr-prae-verdachtsdiagnose.md) | **Verdachtsdiagnose (Präklinik)**Einsatzrelevante Verdachtsdiagnose des Notfalleinsatzes auf Basis von ISiKDiagnose (ISiK 6.0.0) |
| [AKTIN_PR_prae_vorbehandlung](StructureDefinition-aktin-pr-prae-vorbehandlung.md) | **Vorbehandlung mit Medikament oder Infusion (Präklinik)**Medikament oder Infusion, mit dem die Patientin oder der Patient vor dem Einsatz behandelt wurde (Dauermedikation, Gabe durch Dritte), auf Basis von ISiKMedikationsInformation (ISiK 6.0.0) |
| [AKTIN_PR_pupillenreaktion](StructureDefinition-aktin-pr-pupillenreaktion.md) | **Pupillenreaktion (AKTIN)**Direkte Lichtreaktion der Pupille rechts oder links (Datenelemente 19 und 20019) |
| [AKTIN_PR_pupillenweite](StructureDefinition-aktin-pr-pupillenweite.md) | **Pupillenweite (AKTIN)**Pupillenweite rechts oder links (Datenelemente 18 und 20018) |
| [AKTIN_PR_roentgen](StructureDefinition-aktin-pr-roentgen.md) | **Röntgen (AKTIN)**Durchgeführte Röntgenuntersuchung mit Untersuchungsregion (Datenelemente 20728 und 20729) |
| [AKTIN_PR_rontgenbecken_durchgefuhrt](StructureDefinition-aktin-pr-rontgenbecken-durchgefuhrt.md) | **Röntgen-Becken durchgeführt (AKTIN)**Wurde ein Röntgen-Becken durchgeführt? |
| [AKTIN_PR_rontgenthorax_angefordert](StructureDefinition-aktin-pr-rontgenthorax-angefordert.md) | **Röntgenthorax angefordert (AKTIN)**Wurde ein Röntgenthorax angefordert? |
| [AKTIN_PR_rontgenthorax_durchgefuhrt](StructureDefinition-aktin-pr-rontgenthorax-durchgefuhrt.md) | **Röntgen-Thorax durchgeführt (AKTIN)**Wurde ein Röntgen-Thorax durchgeführt? |
| [AKTIN_PR_rontgenwirbelsaule_durchgefuhrt](StructureDefinition-aktin-pr-rontgenwirbelsaule-durchgefuhrt.md) | **Röntgen-Wirbelsäule durchgeführt (AKTIN)**Wurde ein Röntgen der Wirbelsäule durchgeführt? |
| [AKTIN_PR_schwangerschaftsstatus](StructureDefinition-aktin-pr-schwangerschaftsstatus.md) | **Schwangerschaftsstatus (AKTIN)**Schwangerschaft der Patientin (Datenelement 5) |
| [AKTIN_PR_sonographie_angefordert](StructureDefinition-aktin-pr-sonographie-angefordert.md) | **Sonographie angefordert (AKTIN)**Wurde eine Sonographie angefordert? |
| [AKTIN_PR_tetanusschutz](StructureDefinition-aktin-pr-tetanusschutz.md) | **Tetanusschutz (AKTIN)**Besteht ein Tetanusschutz? (Datenelement 6) |
| [AKTIN_PR_transportmittel](StructureDefinition-aktin-pr-transportmittel.md) | **Transportmittel (AKTIN)**Mit welchem Transportmittel des Gesundheitswesens wird der Patient in die Notaufnahme transportiert |
| [AKTIN_PR_unfallart_trauma_register](StructureDefinition-aktin-pr-unfallart-trauma-register.md) | **Unfallart TraumaRegister (AKTIN)**Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation. |
| [AKTIN_PR_unfallkinetik](StructureDefinition-aktin-pr-unfallkinetik.md) | **Unfallkinetik (AKTIN)**Unfallkinetik |
| [AKTIN_PR_unfallursache](StructureDefinition-aktin-pr-unfallursache.md) | **Unfallursache (AKTIN)**Ursache des Unfalles |
| [AKTIN_PR_verdacht_auf_alkohol_drogen_medikamenteneinfluss](StructureDefinition-aktin-pr-verdacht-auf-alkohol-drogen-medikamenteneinfluss.md) | **Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? (AKTIN)**Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? |
| [AKTIN_PR_vitalsigns_atemfrequenz](StructureDefinition-aktin-pr-vitalsigns-atemfrequenz.md) | **Atemfrequenz**Atemzüge des Patienten pro Minute |
| [AKTIN_PR_vitalsigns_blutdruck](StructureDefinition-aktin-pr-vitalsigns-blutdruck.md) | **Blutdruck**Datenelemente des Blutdrucks |
| [AKTIN_PR_vitalsigns_glasgow_coma_scale](StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.md) | **Glasgow Coma Scale (GCS)**Glasgow Coma Scale (GCS) mit Summe und Einzelwerten, für Notaufnahme und Präklinik |
| [AKTIN_PR_vitalsigns_herzfrequenz](StructureDefinition-aktin-pr-vitalsigns-herzfrequenz.md) | **Herzfrequenz**Herzfrequenz des Patienten [Schläge/min] per EKG abgeleitet |
| [AKTIN_PR_vitalsigns_korperkerntemperatur](StructureDefinition-aktin-pr-vitalsigns-korperkerntemperatur.md) | **Körperkerntemperatur**Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C] |
| [AKTIN_PR_vitalsigns_pulsfrequenz](StructureDefinition-aktin-pr-vitalsigns-pulsfrequenz.md) | **Pulsfrequenz**Pulsfrequenz des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen |
| [AKTIN_PR_vitalsigns_pulsoximetrische_sauerstoffsattigung](StructureDefinition-aktin-pr-vitalsigns-pulsoximetrische-sauerstoffsattigung.md) | **Pulsoximetrische Sauerstoffsättigung**Pulsoximetrisch bestimmte periphere Sauerstoffsättigung des Patienten in Prozent [%] |
| [AKTIN_PR_vitalsigns_schmerz](StructureDefinition-aktin-pr-vitalsigns-schmerz.md) | **Schmerzmessung**Schmerzmessung mit der Numerischen Rating-Skala (Datenelemente 20815 und 21) |
| [AKTIN_PR_wildcard_diagnostik](StructureDefinition-aktin-pr-wildcard-diagnostik.md) | **Wildcard: Diagnostik (AKTIN)**Wildcard für diagnostische Befunde und Beobachtungen, für die es kein eigenes Profil gibt. Code, Wert und Definition folgen dem Verzeichnis der Wildcard-Diagnostik. |
| [AKTIN_PR_wildcard_therapie](StructureDefinition-aktin-pr-wildcard-therapie.md) | **Wildcard: Therapie (AKTIN)**Wildcard für Therapien und Prozeduren, für die es kein eigenes Profil gibt. Code und Definition folgen dem Verzeichnis der Wildcard-Therapie im ART-DECOR-Datensatz „Wildcard Elemente“. Die Wildcard „Maßnahme / Prozedur (SNOMED)“ nimmt durchgeführte Maßnahmen und Prozeduren mit einem SNOMED-CT-Code auf, auch diagnostische wie ein CT. |
| [AKTIN_PR_zeit_bis_zum_export](StructureDefinition-aktin-pr-zeit-bis-zum-export.md) | **Zeit bis zum Export (AKTIN)**Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben. |
| [AKTIN_PR_zeitpunkt_entscheidung_zur_verlegung_entlassung](StructureDefinition-aktin-pr-zeitpunkt-entscheidung-zur-verlegung-entlassung.md) | **Zeitpunkt Entscheidung zur Verlegung / Entlassung (AKTIN)**Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden.  |
| [AKTIN_PR_zeitpunkt_erster_arztkontakt](StructureDefinition-aktin-pr-zeitpunkt-erster-arztkontakt.md) | **Zeitpunkt erster Arztkontakt (AKTIN)**Zeitpunkt des ersten Arztkontaktes in der Notaufnahme |
| [AKTIN_PR_zeitpunkt_patient_verlegt_entlassen_nach](StructureDefinition-aktin-pr-zeitpunkt-patient-verlegt-entlassen-nach.md) | **Zeitpunkt Patient verlegt / entlassen nach (AKTIN)**Wann wurde der Patient verlegt oder entlassen? |
| [AKTIN_PR_zeitpunkt_patient_verlegungs_entlassungsfahig](StructureDefinition-aktin-pr-zeitpunkt-patient-verlegungs-entlassungsfahig.md) | **Zeitpunkt Patient verlegungs- / entlassungsfähig (AKTIN)**Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei weiterer dokumentationswürdigem Monitoring und Therapie.  |
| [AKTIN_PR_zuweisung](StructureDefinition-aktin-pr-zuweisung.md) | **Zuweisung (AKTIN)**Art der Zuweisung des Patienten. Von welchem medizinischen Fachpersonal ist der Patient ins Krankenhaus geschickt worden? |

### Modellierungsentscheidungen ab Version 2.0.0

Die folgenden Entscheidungen betreffen die Profile des Szenarios [Notaufnahme](emergencydepartment.md).

#### Ableitung von ISiK und eigene Profile nach dem Vorbild von ISiK und MII

**Abgeleitet wird, wo die Ableitung nichts ausschließt.** Wo die Informationssysteme im Krankenhaus (ISiK) ein passendes Profil bereitstellen und keine seiner Vorgaben eine Aussage des Datensatzes ausschließt, sind die AKTIN-Profile ab Version 2.0.0 davon abgeleitet. Eine Instanz, die einem solchen AKTIN-Profil entspricht, ist damit zugleich eine gültige ISiK-Instanz. Das betrifft:

* die Vitalparameter Atemfrequenz, Blutdruck, Herzfrequenz, Körperkerntemperatur und Sauerstoffsättigung,
* Diagnose, Allergie und Unverträglichkeit, Schwangerschaftsstatus, Aufenthalt und Versicherungsverhältnis,
* die Medikationsgabe und die Medikationsinformation,
* die ärztliche Rolle im Aufenthalt, abgeleitet von ISiKRolleImKrankenhaus.

**Wo eine Vorgabe eine Aussage des Datensatzes ausschließt, ist das Profil eigenständig.** Es setzt auf dem FHIR-Basistyp auf, übernimmt die Festlegungen des Vorbilds und lockert nur die hinderliche Vorgabe. Umgehungen über Extensions an leeren Elementen gibt es nicht.

| | | | |
| :--- | :--- | :--- | :--- |
| Prozeduren der Diagnostik (CT Kopf, CT HWS, CT Thorax, CT Abdomen, CT- bzw. MR- bzw. DS-Angiographie, Röntgen-Thorax, Röntgen-Becken, Röntgen-Wirbelsäule, MRT und Röntgen allgemein) und die Isolation | ISiKProzedur | `performed[x]`ist 0..1 statt 1..1 und nur bei`completed`Pflicht | Der Datensatz kennt die Antworten „nein“ und „unbekannt“. Für sie gibt es keinen Durchführungszeitpunkt. |
| [Glasgow Coma Scale](StructureDefinition-aktin-pr-vitalsigns-glasgow-coma-scale.md) | ISiKGCS und ScoreDE_GCS der Deutschen Basisprofile | `value[x]`ist 0..1 statt 1..1, ohne Wert ist`dataAbsentReason`Pflicht | Das Notfalleinsatzprotokoll kennt die Angaben „nicht untersucht“ und „nicht beurteilbar“. |
| [Medikamenten- und Infusionsgabe (Präklinik)](StructureDefinition-aktin-pr-prae-medikationsgabe.md) | ISiKMedikationsVerabreichung | `dosage.dose`ohne das Typprofil MedicationQuantityDoseForm, das Wert, System und Code verlangt | Dosis und Infusionsmenge sind im Notfalleinsatzprotokoll Freitext oder fehlen. FHIR R4 verlangt eine Dosis, sobald der Applikationsweg angegeben ist. Ist keine Menge lesbar, trägt die Dosis deshalb die Angabe, dass der Wert unbekannt ist. |
| [Pupillenweite](StructureDefinition-aktin-pr-pupillenweite.md),[Pupillenreaktion](StructureDefinition-aktin-pr-pupillenreaktion.md),[Pupillensymmetrie (Präklinik)](StructureDefinition-aktin-pr-prae-pupillensymmetrie.md)und[Pupillenform (Präklinik)](StructureDefinition-aktin-pr-prae-pupillenform.md) | Pupillenprofile der MII, Modul Intensivmedizin: Pupillengröße, direkte Lichtreaktion, Pupillensymmetrie und Pupillenform | Der Wert darf neben dem Code der MII den Code des Datensatzes als weiteres Coding führen.`category`darf neben der Art der Beobachtung den Befundzeitpunkt tragen. | Der Code des Datensatzes soll nachvollziehbar bleiben. Die Präklinik unterscheidet Erstbefund und Abschlussbefund. Die Profile der MII schließen beides aus. Die Klammer aus neun Observations, die das MII-Profil „Pupillenbefund“ verlangt, ist nicht übernommen. |

Eine Instanz, die auch die strengere Vorgabe erfüllt, ist weiterhin nach dem Vorbild gültig: eine Prozedur mit Durchführungszeitpunkt, eine GCS mit Wert. Die Zusage gilt für diese Profile aber nicht mehr allgemein. Die Abweichungen sind auch als Rückmeldung für die Weiterentwicklung der deutschen Basisprofile und der kommenden Kernprofile gedacht.

Eigene Profile bleiben außerdem dort bestehen, wo ISiK kein Gegenstück bietet. Das gilt unter anderem für die Anforderungen (ServiceRequest), die Beschwerden bei Vorstellung nach CEDIS, die Allergie als Freitext, den Patienten sowie für Bundle und Composition.

#### Übernommene Vorgaben im Überblick

Wo eine Vorgabe bereits vorliegt, übernimmt dieser Leitfaden sie. Die Tabelle nennt, was aus welcher Vorgabe stammt.

| | | |
| :--- | :--- | :--- |
| ISiK der gematik, Paket`de.gematik.isik`6.0.0 | Vitalparameter, Diagnose, Allergie und Unverträglichkeit, Schwangerschaftsstatus, Aufenthalt, Versicherungsverhältnis, Medikationsgabe, Medikationsinformation, Rolle im Krankenhaus | Ableitung. Für Prozeduren, Glasgow Coma Scale und die Medikamentengabe der Präklinik eigenes Profil nach Vorbild, siehe oben. |
| Medizininformatik-Initiative (MII), Modul Intensivmedizin, Pupillenprofile im Paket`de.gematik.isik`6.0.0 | Codes der Beobachtungen für Pupillengröße (363953003), direkte Lichtreaktion (45832002), Pupillensymmetrie (301942005) und Pupillenform (363954009). Werte der Pupillengröße in SNOMED CT (eng, mittel, weit), der Lichtreaktion und der Form als LOINC-Antwortcodes, der Symmetrie in SNOMED CT. Wertelisten für die Seitenangabe, die Symmetrie und die Form. | Eigenes Profil nach Vorbild. Die Wertelisten für Seitenangabe, Symmetrie und Form sind unverändert gebunden. |
| Deutsche Basisprofile, Paket`de.basisprofil.r4`1.6.0 | ScoreDE_GCS als Vorbild der Glasgow Coma Scale. Namensräume und Code Systeme, zum Beispiel für den ATC-Index. | Eigenes Profil nach Vorbild, Verwendung der Namensräume |
| Hospital Discharge Report von HL7 Europe | Abschnittscodes der Episodenzusammenfassung, soweit sie passen | Übernahme der Codes, kein abgeleitetes Profil. Siehe[Verhältnis zum Hospital Discharge Report](emergencydepartment.md#hdr). |
| LOINC-Panel 88677-0 der DIVI für das MIND-Protokoll | LOINC-Codes als zusätzliches, optionales Coding an den Beobachtungen der Präklinik | Übernahme der Codes |
| LOINC-Codes aus NEMSIS | Dokumenttyp und Abschnittscodes der präklinischen Episodenzusammenfassung, wo der Inhalt nur im Rettungsdienst vorkommt | Übernahme der Codes |

Quellen der ISiK-Festlegungen, auf die sich die Profile dieses Leitfadens stützen:

* gematik: ISiK, Paket `de.gematik.isik` in der Version 6.0.0, von dem die Profile abgeleitet sind
* [gematik: ISiK ICU, Stufe 5, Version 5.2.0, Festlegungen](https://simplifier.net/guide/isik-icu-stufe-5/Einfuehrung/Festlegungen?version=5.2.0)
* [gematik: ISiK ICU 6.0.0, Artefakte](https://gemspec.gematik.de/ig/fhir/isik/icu/6.0.0/artifacts-isik.html), darunter die Pupillenprofile der MII

#### Ja, nein und unbekannt bei durchgeführten Prozeduren

Der Datensatz fragt bei mehreren Untersuchungen, ob sie durchgeführt wurden, etwa „Wurde ein selektives Kopf-CT durchgeführt?“. Die Antwort wird über `Procedure.status` übermittelt, gebunden an das ValueSet [Status einer Prozedur (Ja / Nein / Unbekannt)](ValueSet-aktin-vs-prozedur-status.md):

| | | |
| :--- | :--- | :--- |
| ja | `completed` | Zeitpunkt oder Zeitraum der Durchführung |
| nein | `not-done` | entfällt |
| unbekannt | `unknown` | entfällt |

Die Antwort „nein“ wird bei durchgeführten Prozeduren ausdrücklich übermittelt und nicht aus dem Fehlen einer Ressource geschlossen. Eine fehlende Procedure kann sonst sowohl „nicht durchgeführt“ als auch „nicht übertragen“ bedeuten. Eine fehlende Procedure gilt daher als „nicht dokumentiert“.

`performed[x]` ist optional. Bei `not-done` und `unknown` gibt es keinen Durchführungszeitpunkt, das Element entfällt. Eine Invariante sichert die Regel ab:

* **aktin-proc-1**: Bei `completed` muss `performed[x]` einen Wert haben.

Die Beispiel-Instanz [Kopf-CT nicht durchgeführt](Procedure-BeispielCTKopfNichtDurchgefuehrt.md) zeigt die Antwort „nein“.

Für die Isolation gilt dieselbe Abbildung. Der Grund der Isolation ist verpflichtend, außer bei `not-done` oder `unknown` (Invariante **aktin-iso-1**). Das [Beispiel zu Storyboard 2](Bundle-aktin-beispiel-transitionsversion-storyboard2.md) enthält eine nicht durchgeführte Isolation.

#### Anforderungen

Für Anforderungen (ServiceRequest, etwa EKG, BGA, Sonographie, Mikrobiologie und Röntgen-Thorax) gilt eine andere Regel: Eine vorhandene ServiceRequest bedeutet „angefordert“, eine fehlende ServiceRequest bedeutet „nicht angefordert“. Ein ausdrückliches „nein“ ist hier nicht vorgesehen.

### Prototypen-Profile

**AKTIN-spezifische Profile, für spätere Nutzung**

**Hinweis**: Diese Profile gehören noch nicht zu diesem Implementerungsleitfaden und sind nicht dazu gedacht, implementiert zu werden. Sie machen deutlich, welche weiteren AKTIN-spezifischen Profile vorbereitet sind. Sie fußen zum Teil auf den bekannten Bausteinen wie ISiKProzedur etc.).

Sie dienen dem Aufzeigen der semantischen Annotationen des zugrundeliegenden Konzepts und optional der Bindung der Valusets an Antwort-Auswahllisten, kodierten Zusatzinformationen und Maßeinheiten. Die Profile können in zukünftigen Leitfäden formal aufgenommen werden.

| | |
| :--- | :--- |
| **Name** | **Beschreibung** |
| [AKTIN_PR_erythrozytenkonzentrat](StructureDefinition-aktin-pr-erythrozytenkonzentrat.md) | **Erythrozyten-Konzentrat (AKTIN)**Profile for documenting a medication administration: Erythrozyten-Konzentrat |
| [AKTIN_PR_faktor_xiii](StructureDefinition-aktin-pr-faktor-xiii.md) | **Faktor XIII (AKTIN)**Profile for documenting a medication administration: Faktor XIII |
| [AKTIN_PR_katecholamine](StructureDefinition-aktin-pr-katecholamine.md) | **Katecholamine (AKTIN)**Profile for documenting a medication administration: Katecholamine |
| [AKTIN_PR_kolloidale_infusionslosungen](StructureDefinition-aktin-pr-kolloidale-infusionslosungen.md) | **Kolloidale Infusionslösungen (AKTIN)**Profile for documenting a medication administration: Kolloidale Infusionslösungen |
| [AKTIN_PR_kristalloide_infusionslosungen](StructureDefinition-aktin-pr-kristalloide-infusionslosungen.md) | **Kristalloide Infusionslösungen (AKTIN)**Profile for documenting a medication administration: Kristalloide Infusionslösungen |
| [AKTIN_PR_smallvolume_gabe](StructureDefinition-aktin-pr-smallvolume-gabe.md) | **Small-volume Gabe (AKTIN)**Profile for documenting a medication administration: Small-volume Gabe |
| [AKTIN_PR_tranexamsaure](StructureDefinition-aktin-pr-tranexamsaure.md) | **Tranexamsäure (AKTIN)**Profile for documenting a medication administration: Tranexamsäure |
| [AKTIN_PR_vitamin_k_antagonists](StructureDefinition-aktin-pr-vitamin-k-antagonists.md) | **Vitamin K Antagonisten (AKTIN)**Profile for documenting a medication administration: Vitamin K Antagonisten |

### Beispiel-Instanzen

Zwei Storyboards beschreiben typische Verläufe in der Notaufnahme. Zu jedem gibt es ein Beispiel-Dokument, siehe [Beispiele Transitionsversion](#beispiele-transitionsversion).

#### Storyboard 1: Einfache Distorsionsverletzung Sprunggelenk (Grad II), unfallchirurgisch

Timo Kicker, geboren am 31.05.1996 in Dankbor, wohnhaft München, (demografische Angaben sind in der Episodenzu-sammenfassung teilweise maskiert) stellt sich am 17. Januar 2024 um 16:03 Uhr in der Notaufnahme des Krankenhauses selbst vor.

Er hat beim Training des Fußballvereins mit dem linken Fuß ein Distorsionstrauma erlitten und wird von seinem Vereinskollegen humpelnd in die Notaufnahme gebracht. In der Notaufnahme wird MTS als Ersteinschätzungssystem eingesetzt, Timo wird als "grün" eingestuft. Als Leitsymptom wird die Verletzung der unteren Extremität mit CEDIS-Code 557 erhoben.

Die vom Unfallchirurgen um 16:32 Uhr erhobene Anamnese ergibt keine weiteren Vorerkrankungen und keine regelmäßigen Medikamenteneinnahmen. Es werden in Anbetracht der Verletzungsschwere nur wenige Vitalparameter wie Atemfrequenz, Herzfrequenz oder Blutdruck erhoben. An Diagnostik wird eine CT-Untersuchung des Sprunggelenks durchgeführt um 16:50 Uhr durchgeführt. Nach erfolgtem Ausschluss einer Fraktur wird um 17:14 als Therapie eine Sprunggelenkorthese angelegt. Er erhält Diclofenac und Ibuprofen. Der Patient wird um 17:35 in die hausärztliche Versorgung entlassen.

Als Entlassungsdiagnose wird die ICD-10 S93.48 „Distorsion oberes Sprunggelenk Ligamentum fibulotalare anterius inkomplett“ gestellt (SNOMED CT 52781000087103 Sprain of anterior talofibular ligament of left ankle).

Für das Beispiel-Dokument sind folgende Angaben angenommen, die das Storyboard offen lässt:

* Postleitzahl 80636, Patienten-ID, Versichertennummer, Fall- und Episodennummer sind fiktiv
* Beginn der Beschwerden um 15:45 Uhr
* Ersteinschätzung um 16:23 Uhr, MTS-Präsentationsdiagramm „Extremitätenprobleme“
* Vitalparameter um 16:21 Uhr: Atemfrequenz 12/min, Herzfrequenz 80/min, Blutdruck 130/89 mmHg
* Gabe von Diclofenac und Ibuprofen um 17:14 Uhr

#### Storyboard 2: Urosepsis

Am 16.01.2024 um 19:16 wird Frau Erna Meier, geboren am 12.09.1943, wohnhaft Gebaldwalde, (demografische Angaben sind in der Episodenzusammenfassung teilweise maskiert) durch einen RTW mit medizinisacher Begleitung in die Notaufnahme gebracht. Bei einem Hausbesuch im Pflegeheim hat der KV-Notdienst eine AZ-Verschlechterung festgestellt und den Patienten zur Versorgung in die Klinik eingewiesen. Anamnestisch schlechter seit etwa 2 Tagen.

Die Ersteinschätzung wird um 19:21 nach Manchester Triage System durchgeführt und ergibt eine orange Einschätzung unter der dem Präsentationsdiagramm „Generelle Indikatoren“. Die Ersteinschätzungskraft erhebt folgende Vitalwerte:

* Atemfrequenz 22/min
* SpO2 91%
* RRsys 93mmHg
* HF 111/min
* GCS von 3/4/5 = 12
* Pupillen beidseits mittelweit, prompte Lichtreaktion
* Körperkerntemperatur 39,2°C

Als Leitsymptom wird die AZ-Verschlechterung mit dem CEDIS-Code 007 festgestellt.

Um 19:30 wird die Patientin dem diensthabenden Internisten vorgestellt. Dieser erhebt folgende Anamnese. Die Patientin ist Bewohnerin eines Pflegeheims wegen eines schweren Schlaganfalles. An weiteren Vorerkrankungen ist ein Diabetes mellitus Typ 2, ein arterieller Hypertonus, eine chronische Niereninsuffizienz Stadium 2 bekannt. An Vormedikationen nimmt die Patienten Beloc zok mite, Ramipril, Furosemid, ASS und Metformin. Wegen Harnwegsinkontinenz erfolgt die Urinableitung über einen Blasendauerkatheter. Der Katheterurin ist trübe, dunkel eingefärbt und flockig. Die Patientin riecht nach Urin. Die Patientin ist somnolent und reagiert nur Verzögert auf Fragen, eine zielgerichtete Kommunikation ist nicht möglich. Allergien sind keine bekannt, eine Isolation wird nicht durchgeführt, da kein Verdacht auf einen multire-sistenten Keim besteht.

Der Internist veranlasst eine Laboruntersuchung des Blutes 19:40, eine kapilläre BGA 19:45, einen Urinschnelltest 19:50, eine Urinkultur 19:50 und ein 12-Kanal-EKG 19:42. Bei der Untersuchung werden folgende Befunde erhoben:

* Exsikkierter Patient, tachykard mit Fieber und Zeichen der Sepsis.

Beginn der antibiotischen Therapie und Wechsel des Blasenkatheters.

An Therapie erfolgt nach Urinkultur die Anlage von zwei Venenverweilkanülen,

* die Infusion von Imipenem 1gr iv.,
* weiterhin werden 2l kristalloide Vollelektrolytlösung E153 infundiert.

Unter der Diagnose einer nosokomialen Urosepsis A41.58 mit septischem Schock R57.2 wird die Patientin um 21:04 auf der Intensivstation des Krankenhauses aufgenommen.

Für das Beispiel-Dokument sind folgende Angaben angenommen, die das Storyboard offen lässt:

* Postleitzahl 01999, Patienten-ID, Versichertennummer, Fall- und Episodennummer sind fiktiv
* Beginn der Beschwerden am 14.01.2024
* Der diastolische Blutdruck ist nicht erhoben
* Gabe von Imipenem um 20:00 Uhr, Infusion der Vollelektrolytlösung von 20:00 bis 21:04 Uhr

#### Beispiele Transitionsversion

Zu jedem der beiden Storyboards gibt es ein vollständiges Dokument-Bundle nach der Transaktion Notaufnahmeregister Transitionsversion:

* [Beispiel Storyboard 1: Distorsion Sprunggelenk](Bundle-aktin-beispiel-transitionsversion-storyboard1.md): Selbstvorstellung, Ersteinschätzung nach MTS (grün), Leitsymptom nach CEDIS, Atemfrequenz, Herzfrequenz und Blutdruck, CT des Sprunggelenks und Orthese als Wildcard „Maßnahme / Prozedur (SNOMED)“, Diclofenac und Ibuprofen, Entlassung in die hausärztliche Versorgung, Abschlussdiagnose nach ICD-10-GM.
* [Beispiel Storyboard 2: Urosepsis](Bundle-aktin-beispiel-transitionsversion-storyboard2.md): Einweisung durch den KV-Notdienst, Rettungswagen mit medizinischer Begleitung, Ersteinschätzung nach MTS (orange), Vitalparameter mit GCS, Pupillenweite und Pupillenreaktion, Anforderung von BGA, EKG und Mikrobiologie, nicht durchgeführte Isolation mit `status = not-done`, Imipenem und Vollelektrolytlösung, Verlegung auf die Intensivstation, zwei Abschlussdiagnosen, dazu Notfallepisode mit Einsatznummer, Verweis auf das Notfalleinsatzprotokoll und Herkunftsangabe.
* [Beispiel Präklinik zum Storyboard 2](Bundle-aktin-beispiel-prae-storyboard2.md): die präklinische Episodenzusammenfassung des Rettungsdienstes zum selben Fall, mit Einsatz, Notfallepisode, Erstbefund und Abschlussbefund, Verdachtsdiagnose und Infusion. Das Storyboard beschreibt die Notaufnahme, die präklinischen Angaben sind angenommen.
* [QuestionnaireResponse zum Beispiel Präklinik](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md): Auszug der Erfassung, aus der das Dokument entstehen soll.

Die Transitionsversion enthält nicht für jede Angabe der Storyboards ein Datenelement. Solche Angaben stehen im Text der Abschnitte, zum Beispiel Vorerkrankungen und Vormedikation. Diagnostik und Maßnahmen ohne eigenes Profil, im Storyboard 1 das CT des Sprunggelenks und die Orthese, sind mit dem Profil [Wildcard: Therapie](StructureDefinition-aktin-pr-wildcard-therapie.md) abgebildet. Beide nutzen die Wildcard „Maßnahme / Prozedur (SNOMED)“ aus dem Verzeichnis der Wildcards im ART-DECOR-Datensatz „Wildcard Elemente“ und tragen einen SNOMED-CT-Code der durchgeführten Prozedur. Im Storyboard 2 sind die Einsatznummer, der Verweis auf das Notfalleinsatzprotokoll und die Herkunftsangabe angenommen, siehe [Präklinische Daten in der Episodenzusammenfassung](emergencydepartment.md#praeklinik-verweis). Angaben, die die Storyboards nicht nennen, etwa einzelne Messwerte und Zeitpunkte, sind in den Beispielen angenommen.

Die separate Instanz [Kopf-CT nicht durchgeführt](Procedure-BeispielCTKopfNichtDurchgefuehrt.md) zeigt eine nicht durchgeführte Prozedur mit `status = not-done`.

| | | |
| :--- | :--- | :--- |
| **Beispiel-Instanz (Ressourcentyp-Name)** | **Beschreibung** | **Instanz von** |
| [Questionnaire-aktin-qq-nokeda.html](Questionnaire-aktin-qq-nokeda.md) | **** |  |
| [QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.html](QuestionnaireResponse-aktin-beispiel-prae-storyboard2-qr.md) | **** |  |
| [Bundle-aktin-beispiel-prae-storyboard2.html](Bundle-aktin-beispiel-prae-storyboard2.md) | **** | Bundle (Präklinische Episodenzusammenfassung) |
| [Bundle-aktin-beispiel-transitionsversion-storyboard1.html](Bundle-aktin-beispiel-transitionsversion-storyboard1.md) | **** | Bundle (Episodenzusammenfassung Notaufnahmeregister) |
| [Bundle-aktin-beispiel-transitionsversion-storyboard2.html](Bundle-aktin-beispiel-transitionsversion-storyboard2.md) | **** | Bundle (Episodenzusammenfassung Notaufnahmeregister) |
| [Procedure-BeispielCTKopfNichtDurchgefuehrt.html](Procedure-BeispielCTKopfNichtDurchgefuehrt.md) | **** | CT Kopf durchgeführt (AKTIN) |

