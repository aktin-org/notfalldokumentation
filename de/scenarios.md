# Datenmodelle und Szenarien - AKTIN Notfalldokumentation v2.0.0

## Datenmodelle und Szenarien

### Szenarien

Die Datenelemente dieses Leitfadens sind in ART-DECOR als Datensätze und Szenarien modelliert. Ein Szenario legt fest, welche Elemente eines Datensatzes in einer bestimmten Transaktion verwendet werden, mit welcher Kardinalität und Konformanz.

![](Datensaetze-Szenarien-Akte.png)

***Abbildung: **Datensätze, Szenarien und Spezifikationen der AKTIN Akte „Notfalldokumentation“: historische Bausteine, Gegenstand dieses Releases und Perspektive*

Der Leitfaden umfasst zwei Szenarien entlang der Rettungskette:

* **[Notaufnahme](#notaufnahme)** mit der Transaktion Notaufnahmeregister Transitionsversion 2026 auf Grundlage des Datensatzes Notfalldokumentation.
* **[Präklinische Notfalldokumentation](#praeklinik)** mit den Transaktionen Erfassung Notfalleinsatzprotokoll und MIND-Export auf Grundlage des harmonisierten Datensatzes DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1.

Die beiden Datensätze werden vorerst getrennt geführt. Der Datensatz Notfalldokumentation deckt bisher die Notaufnahme ab. Die Zusammenführung beider Datensätze ist für die Fortschreibung zur Notfalldokumentation 2030 vorgesehen, die Arbeiten daran beginnen 2027. Dieser Leitfaden behandelt beide Bereiche schon jetzt so, als stammten sie aus einem einzigen Datensatz. Bis 2030 sind weitere fachinhaltliche Konsolidierungen geplant.

Die folgenden Darstellungen sind informative Lesesichten der Transaktionen. Die Hauptgruppen sind über die Liste am Anfang jeder Lesesicht direkt erreichbar. Jede Zeile zeigt Kardinalität und Konformanz, den Datentyp und die Elementnummer aus dem Datensatz. Die Karte eines Elements enthält Beschreibung, Kommentar, Datentyp, Eigenschaften und bei codierten Elementen die Konzeptliste mit dem zugehörigen Value Set.

#### Szenario „Notaufnahme“

Aus dem Szenario der Notaufnahme sind die [logischen Modelle](profiles.md#logical-models) des Leitfadens abgeleitet. Die Karten der Lesesicht zeigen zusätzlich die Beziehungen zu früheren Datensatzversionen. Normativ sind die logischen Modelle und die Profile dieses Leitfadens.

##### Registermeldung Transitionsversion

Im ART-DECOR-Szenario **Notfalldokumentation** (2.16.840.1.113883.2.6.60.3.3.7) fasst die Transaktionsgruppe **Registermeldung Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.61, gültig ab 2026-03-25, Status Entwurf) die Meldung an das Notaufnahmeregister zusammen. Sie enthält eine Transaktion:

* **Notaufnahmeregister Transitionsversion** (2.16.840.1.113883.2.6.60.3.4.60), Versions-Label 2026
* Akteure: Notfallmediziner (Sender), Notaufnahmeregister (Empfänger)
* Datenelemente aus dem Datensatz **Notfalldokumentation** (2.16.840.1.113883.2.6.60.3.1.9)
* Darstellung als CDA-Dokument: Template **Notaufnahmeregister Transitionsversion** (1.2.276.0.76.3.1.195.10.93, Stand 2026-03-25)

Die Transitionsversion ersetzt die frühere Gruppe 2.16.840.1.113883.2.6.60.3.4.59 mit der Transaktion 2.16.840.1.113883.2.6.60.3.4.57, die in ART-DECOR zurückgezogen beziehungsweise als veraltet gekennzeichnet ist. Aus dieser Transaktion ist das logische Modell [Notaufnahmeregister Transitionsversion 2026](StructureDefinition-aktin-lm-notaufnahmeregister-transitionsversion.md) abgeleitet. Die [ConceptMap](ConceptMap-aktin-cm-notaufnahmeregister-transitionsversion.md) ordnet jedes Element den Profilen zu. Die frühere Transaktion **Notaufnahmeregister** (2.16.840.1.113883.2.6.60.3.4.48) der Gruppe Registermeldungen ist abgelöst.

Notaufnahmeregister Transitionsversion

| | | | |
| :--- | :--- | :--- | :--- |
| Id | 2.16.840.1.113883.2.6.60.3.4.60 | Gültigkeit ab | 2026-03-25 |
| Status | Entwurf | Versions-Label | 2026 |
| Quelle | [AKTIN Notfalldokumentation | Release 2026.1.3 vom 2026-09-21](https://aktin.art-decor.pub/aktin-html-20260923T154812/) | | |

Informative Lesesicht, erzeugt aus der ART-DECOR-Publikation. Normativ sind das logische Modell und die Profile des Leitfadens. Kardinalität und Konformanz gelten für diese Transaktion.

Datenelemente

Hauptgruppen

* [Patient](#ng-g-60-1)
* [Hauptkostenträger](#ng-g-60-2)
* [Administrative Aufnahmeinformationen](#ng-g-60-3)
* [Ersteinschätzung](#ng-g-60-4)
* [Notfallanamnese](#ng-g-60-5)
* [Klinische Basisdaten Patient](#ng-g-60-6)
* [Vitalparameter](#ng-g-60-7)
* [Scores](#ng-g-60-8)
* [Diagnostik](#ng-g-60-9)
* [Maßnahmen](#ng-g-60-10)
* [Abschlussdiagnosen](#ng-g-60-11)
* [Weiteres Procedere / Therapieempfehlung / Weiterbehandler](#ng-g-60-12)
* [Administrative Verlegungs-/Entlassungsinformationen](#ng-g-60-13)
* [Dokumentationsinformationen](#ng-g-60-14)

* 

Patient
0..1 Roptionaleinmal2 Elemente10002

Demografische Informationen zum Patienten

Beziehung:
SpezialisierungPatient | Datenelement nap-dataelement2020(1)-10002 | 2018-01-25SpezialisierungPatient | Datenelement aktin-dataelement2015(2)-10002 | 2015-11-01

* 

Anschrift
0..1 Roptionaleinmal1 Element20119

Adresse des Patienten

Beziehung:
SpezialisierungAnschrift | Datenelement nap-dataelement2020(1)-20119 | 2019-01-27

* 

Postleitzahl
1..1 RerforderlicheinmalZeichenkette20123

Postleitzahl der Patientenadresse

Datentyp:
Zeichenkette

Beziehung:
SpezialisierungPostleitzahl | Datenelement nap-dataelement2020(1)-20123 | 2019-01-27



* 

Identifikatoren
1..1 Rerforderlicheinmal1 Element20187

* 

Patienten ID
0..1 RoptionaleinmalIdentifikator3

Eindeutige organisationsspezifische Patienten-ID, z. B. im KIS des Krankenhauses

Kommentar

Aufgabe des 1. Projektes des AKTIN: Harmonisierung der Datendefinition und Schaffung eines Interoperabilitätsstandards

Datentyp:
Identifikator

Rationale:
Eindeutige Identifikation des Patienten

Quelle:
Krankenhausinformationssystem (KIS)

Beziehung:
SpezialisierungPatienten ID | Datenelement nap-dataelement2020(1)-3 | 2018-01-25SpezialisierungPatienten ID im Basismodul | Datenelement aktin-dataelement2014(1)-3 | 2014-01-06




* 

Hauptkostenträger
0..1 Roptionaleinmal2 Elemente20096

Kostenträger, der fallbezogen die Kosten übernimmt = Hauptkostenträger

Beziehung:
SpezialisierungKostenträger | Datenelement uelmgmt-dataelement-2 | 2015-12-01

* 

Kostenträger
0..1 Roptionaleinmal1 Element21578

Versicherungsgesellschaft, Amt oder sonstige Organisation, Selbstzahler, der die Kosten des Falles übernimmt

Beziehung:
SpezialisierungVersicherungsgesellschaft | Datenelement hl7de-dataelement-2.60090 | 2015-10-15

* 

Name
0..1 RoptionaleinmalZeichenkette21579

Name der Versicherungsgesellschaft

Datentyp:
Zeichenkette

Beispiel:
Wirzahlnalls

Beziehung:
SpezialisierungName | Datenelement hl7de-dataelement-2.60100 | 2015-10-15



* 

Versicherungsverhältnis
0..1 Roptionaleinmal1 Element21581

Beziehung:
SpezialisierungVersicherungsverhältnis | Datenelement hl7de-dataelement-2.60200 | 2015-10-15

* 

Identifikation
0..1 RoptionaleinmalIdentifikator21582

Identifikation des Versicherungsverhältnisses, Versichertennummer

Datentyp:
Identifikator

Beziehung:
SpezialisierungIdentifikation | Datenelement hl7de-dataelement-2.60210 | 2015-10-15




* 

Administrative Aufnahmeinformationen
0..1 Roptionaleinmal5 Elemente20099

Beziehung:
SpezialisierungAdministrative Aufnahmeinformationen | Datenelement nap-dataelement2020(1)-20099 | 2018-08-17

* 

Aufnahmezeitpunkt
0..1 RoptionaleinmalDatum/Zeit58

Datum/Zeit der administrativen Aufnahme im Krankenhaus. Dieser Zeitstempel kann durch den Aufnahmeevent vom KIS automatisch vom geliefert werden

Synonyme:
B2HIR-Klinikankunft

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Quelle:
KIS

Operationalisation:
Dieser Zeitpunkt kann je nach Prozess in der Notaufnahme vor oder nach der Ersteinschätzung oder dem Arztkontakt erfolgen und stellt damit nicht automatisch den minimalen Zeitstempel einer Episode dar. 

In Notaufnahmen gibt es folgende bekannte Prozesse:
1. Aufnahme -> Ersteinschätzung -> Arztkontakt
2. Ersteinschätzung -> Aufnahme -> Arztkontakt
3. Ersteinschätzung -> Arztkontakt -> Aufnahme
4. Arztkontakt -> Aufnahme -> Ersteinschätzung 
5. Arztkontakt -> Ersteinschätzung -> Aufnahme 

Beziehung:
SpezialisierungAufnahmezeitpunkt | Datenelement aktin-dataelement2014(1)-58 | 2014-01-06


* 

Fallnummer
0..1 RoptionaleinmalIdentifikator20094

Krankenhausinternes Kennzeichen des Behandlungsfalles, vulgo Fallnummer, die zur Zuordnung von Dokumenten zu einem Behandlungsfall innerhalb eines Krankenhauses verwendet wird.

Datentyp:
Identifikator

Beziehung:
SpezialisierungFallnummer | Datenelement aktin-dataelement2015(2)-20094 | 2017-01-09


* 

Episodennummer
1..1 RerforderlicheinmalIdentifikator20093

Diese Aufenthalts-Identifikation oder Episodennummer wird bei jedem Kontakt eines Patienten mit einer Notaufnahme neu vergeben. Damit können z.B. bei mehreren ambulanten Kontakten eines Patienten mit einer Notaufnahme, die mit einer ambulanten Fallnummer pro Quartal zusammengefasst werden, die einzelnen Episoden in der Notaufnahme identifiziert werden.

Datentyp:
Identifikator

Beziehung:
SpezialisierungEpisodennummer | Datenelement aktin-dataelement2015(2)-20093 | 2017-01-09


* 

Zuweisung zur Notaufnahme
1..1 Rerforderlicheinmal1 Element10017

Zuweisung

Beziehung:
SpezialisierungZuweisung | Datenelement aktin-dataelement2014(1)-10017 | 2014-09-25SpezialisierungZuweisung zur Notaufnahme | Datenelement nap-dataelement2020(1)-10017 | 2018-01-25

* 

Zuweisung
1..1 RerforderlicheinmalKode22

Art der Zuweisung des Patienten. Von welchem medizinischen Fachpersonal ist der Patient ins Krankenhaus geschickt worden?

Kommentar

zu 3 = KV-Notfallpraxis am Krankenhaus (Item wird 2014 neu aufgenommen, um in Zukunft die Versorgung durch KV-notfallpraxen auswerten zu können)

zu 4 = KV-Notdienst ausserhalb des Krankenhauses (Item wird neu aufgenommen, um in Zukunft die Versorgung duch KV-Notfallpraxen auswerten zu können)

zu 8 = Andere (Item wird neu aufgenommen zur Kontrolle der Datenqualität)

Synonyme:
nokeda_referral

Datentyp:
Kode

Beziehung:
SpezialisierungZuweisung | Datenelement aktin-dataelement2015(1)-22 | 2014-01-06SpezialisierungZuweisung | Datenelement nap-dataelement2020(1)-22 | 2018-01-25

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zuweiser](ValueSet-aktin-vs-referral-setting.md) | 1.2.276.0.76.11.42 | 2015-09-18 |

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| ohne | Der Patient ist von keinem Arzt ins Krankenhaus geschickt worden | 183877003 | Private referral (procedure) | SNOMED Clinical Terms |
|  | NPHYS | Zuweisung nicht durch Arzt | 1.2.276.0.76.5.440 | |
| Vertragsarzt/Praxis | Damit sind alle niedergelassenen Ärzte gemeint, keine Treffschärfe bzgl Art der Praxis und des Arztes, es ist nicht die ökonomische Abbildung mit Einweisung und Überweisung differenziert | 305931005 | Referral by general practitioner (procedure) | SNOMED Clinical Terms |
|  | VAP | Vertragsarzt/Praxis | 1.2.276.0.76.5.440 | |
| KV-Notfallpraxis am Krankenhaus |  |  | | |
| KV-Notdienst ausserhalb des Krankenhauses |  |  | | |
| Rettungsdienst |  | 397721007 | Referral by Accident and Emergency (procedure) | SNOMED Clinical Terms |
|  | RD | Rettungsdienst | 1.2.276.0.76.5.440 | |
| Notarzt |  | 305925007 | Referral by Accident and Emergency doctor (procedure) | SNOMED Clinical Terms |
|  | NA | Notarzt | 1.2.276.0.76.5.440 | |
| Klinik/Verlegung |  | 107724000 | Patient transfer (procedure) | SNOMED Clinical Terms |
|  | KLINV | Klinik/Verlegung | 1.2.276.0.76.5.440 | |
| Andere |  | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |
|  | OTH | Andere | 2.16.840.1.113883.5.1008 | |



* 

Transport
0..1 Roptionaleinmal2 Elemente10005

Informationen über den Transport des Patienten in die Notaufnahme mit einem Transportmittel des Gesundheitswesens

Beziehung:
SpezialisierungAufnahme | Datenelement aktin-dataelement2015(2)-10005 | 2015-11-01SpezialisierungTransport | Datenelement nap-dataelement2020(1)-10005 | 2018-01-25

* 

Transportmittel
0..1 RoptionaleinmalKode20139

 Mit welchem Transportmittel des Gesundheitswesens wird der Patient in die Notaufnahme transportiert 

Synonyme:
nokeda_transport

Datentyp:
Kode

Rationale:
Versorgungsforschung, Schlaganfallregister

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Transportmethode](ValueSet-aktin-vs-transportmethod.md) | 1.2.276.0.76.11.41 | 2024-02-14 |

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Bodentransportmittel | Alle bodengebundenen Transportmittel des Gesundheitswesen (KTW, RTW, ITW, NAW) |  |  |  |
| Lufttransportmittel | Alle luftgebundenen Transportmittel des Gesundheitswesen (RTH, ITH) |  |  |  |
| Ohne | z. B. selbst gelaufen/gefahren, Taxi etc. |  |  |  |


* 

Medizinische Begleitung
0..1 RoptionaleinmalKode20140

Mit welcher medizinischen Begleitung war das Transportmittel des Gesundheitswesen besetzt

Datentyp:
Kode

Rationale:
Schlaganfallregister, Versorgungsforschung, Einschätzung des Therapieerfolgs, Risikoabwägung

Operationalisation:
Information kann nur erhoben werden, wenn ein Transportmittel des Gesundheitswesen eingesetzt wurde. Ansonsten nicht dokumentierbar.

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 424483007 | Transportation details (observable entity) | SNOMED Clinical Terms |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Patientenbegleitung](ValueSet-aktin-vs-patient-escort.md) | 1.2.276.0.76.3.1.195.11.2 | 2024-02-14 |

| | | | |
| :--- | :--- | :--- | :--- |
| ärztlich begleitet | 715933006 | Provision of medical patient escort (procedure) | SNOMED Clinical Terms |
| nicht-ärztlich begleitet | 1156336002 | Escorting subject of care (procedure) | SNOMED Clinical Terms |




* 

Ersteinschätzung
0..1 Roptionaleinmal2 Elemente10029

Kommentar

Wenn keine Ersteinschätzung vorhanden und die Zeit zwischen administrativer Aufnahme und erstem Arztkonakt bis zu 10 min beträgt, dann ist von einem direkten Arztkontakt auszugehen.

Operationalisation:
Die Ersteinschätzung kann mehrfach durchgeführt werden.

Beziehung:
SpezialisierungErsteinschätzung | Datenelement aktin-dataelement2014(1)-10029 | 2014-09-25SpezialisierungErsteinschätzung | Datenelement nap-dataelement2020(1)-10029 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 11283-9 | Acuity assessment [Function] at First encounter | Logical Observation Identifier Names and Codes |

* 

Direkter Arztkontakt
0..1 RoptionaleinmalBoolescher Wert21559

Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist?

Datentyp:
Boolescher Wert

Beziehung:
SpezialisierungDirekter Arztkontakt | Datenelement nap-dataelement2020(1)-21559 | 2019-09-27

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-13 | Wurde keine Ersteinschätzung durchgeführt, da ein direkter Arztkontakt erfolgt ist? | Kandidaten LOINC Terme |
| 305660003 | Seen by physician (finding) | SNOMED Clinical Terms |


* 

Parameter der Ersteinschätzung
0..1 Roptionaleinmal5 Elemente29249

Beziehung:
SpezialisierungParameter der Ersteinschätzung | Datenelement nap-dataelement2020(1)-29249 | 2020-11-09

* 

Ergebnis der Ersteinschätzung
1..1 RerforderlicheinmalKode21746

Ergebnis der Ersteinschätzung in einem standardisierten 5-stufigen System

Kommentar

options: 1 = rot 2 = orange 3 = gelb 4 = grün 5 = blau

Datentyp:
Kode

Rationale:
- Manchester Triage Score oder ESI

Beziehung:
SpezialisierungErsteinschätzung | Datenelement aktin-dataelement2014(1)-23 | 2014-01-06SpezialisierungErgebnis der Ersteinschätzung | Datenelement nap-dataelement2020(1)-21746 | 2020-02-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 75616-3 | Generic five level triage system | Logical Observation Identifier Names and Codes |
| 273887006 | Triage index (assessment scale) | SNOMED Clinical Terms |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Emergency Severity Index](ValueSet-aktin-vs-emergencyseverityindex.md) | 1.2.276.0.76.11.45 | DYNAMIC |
| [Manchestertriagesystem](ValueSet-aktin-vs-manchestertriagesystem.md) | 1.2.276.0.76.11.44 | DYNAMIC |
| [Generic five level triage system](ValueSet-aktin-vs-generic-5level-triage-system.md) | 1.2.276.0.76.3.1.195.11.11 | 2024-07-22 |
| [Emergency Severity Index](ValueSet-aktin-vs-emergencyseverityindex.md) | 1.2.276.0.76.11.45 | DYNAMIC |
| [Manchestertriagesystem](ValueSet-aktin-vs-manchestertriagesystem.md) | 1.2.276.0.76.11.44 | DYNAMIC |
| [Generic five level triage system](ValueSet-aktin-vs-generic-5level-triage-system.md) | 1.2.276.0.76.3.1.195.11.11 | 2024-07-22 |

| | | | |
| :--- | :--- | :--- | :--- |
| rot | 1 | Resuscitation - Immediate, life-saving intervention required without delay | Emergencyseverityindex |
| 1 | sofort - rot - 0 Minuten | Manchestertriagesystem | |
| LA21538-6 | Resuscitation | Logical Observation Identifier Names and Codes | |
| orange | 2 | Emergent - High risk of deterioration, or signs of a time-critical problem | Emergencyseverityindex |
| 2 | sehr dringend - orange - 10 Minuten | Manchestertriagesystem | |
| LA19759-2 | Emergent | Logical Observation Identifier Names and Codes | |
| gelb | 3 | Urgent - Stable, with multiple types of resources needed to investigate or treat (such as lab tests plus X-ray imaging) | Emergencyseverityindex |
| 3 | dringend - gelb - 30 Minuten | Manchestertriagesystem | |
| LA21544-4 | Urgent | Logical Observation Identifier Names and Codes | |
| grün | 4 | Less Urgent - Stable, with only one type of resource anticipated (such as only an X-ray, or only sutures) | Emergencyseverityindex |
| 4 | normal - grün - 90 Minuten | Manchestertriagesystem | |
| LA21587-3 | Less urgent | Logical Observation Identifier Names and Codes | |
| blau | 5 | Nonurgent - Stable, with no resources anticipated except oral or topical medications, or prescriptions | Emergencyseverityindex |
| 5 | nicht dringend - blau - 120 Minuten | Manchestertriagesystem | |
| LA21545-1 | Nonurgent | Logical Observation Identifier Names and Codes | |


* 

Zeitpunkt der Ersteinschätzung
1..1 RerforderlicheinmalDatum/Zeit770

Zeitpunkt der Ersteinschätzung gemäß MTS oder ESI

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Beziehung:
SpezialisierungZeitpunkt der Ersteinschätzung | Datenelement aktin-dataelement2015(1)-770 | 2015-01-15


* 

verwendetes Ersteinschätzungssystem
1..1 RerforderlicheinmalKode804

Welches Ersteinschätzungssystem findet Verwendung in der Notaufnahme

Synonyme:
nokeda_triage_codingsystem

Datentyp:
Kode

Operationalisation:
Automatische Befüllung aus EDIS, keine Benutzereingabe

Beziehung:
Spezialisierungverwendetes Ersteinschätzungssystem | Datenelement aktin-dataelement2014(1)-804 | 2014-07-04

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Used Triage System](ValueSet-aktin-vs-used-triage-system.md) | 1.2.276.0.76.3.1.195.11.12 | 2024-07-22 |

| | | | |
| :--- | :--- | :--- | :--- |
| MTS | 713009001 | Manchester Triage System (assessment scale) | SNOMED Clinical Terms |
| ESI | 713010006 | Emergency Severity Index (assessment scale) | SNOMED Clinical Terms |
| SmED | smed | SmED | Andere Triagesysteme |
| sonstige | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |
| keines | 260413007 | None (qualifier value) | SNOMED Clinical Terms |


* 

Manchester Triage System
0..1 Roptionaleinmal2 Elemente21715

Synonyme:
MTS

Beziehung:
SpezialisierungManchester Triage System | Datenelement nap-dataelement2020(1)-21715 | 2019-11-15

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 713009001 | Manchester Triage System (assessment scale) | SNOMED Clinical Terms |

* 

MTS-Präsentationsdiagramm
0..1 RoptionaleinmalKode21074

Dokumentation des verwendeten Präsentationsdiagrammes.

Synonyme:
nokeda_mts_presentation

Datentyp:
Kode

Rationale:
Forensik.
Medizinische Dokumentation der Notfallpflege.

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SCTPOCC-1269489004 | MTS-Präsentationsdiagramm | SNOMED-CT Postkoordinierte Terme |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [MTS-Präsentationsdiagramm](ValueSet-aktin-vs-mts-presenting-diagram.md) | 1.2.276.0.76.3.1.195.11.10 | 2024-02-11 |

| | |
| :--- | :--- |
| Abdominelle Schmerzen bei Erwachsenen |  |
| Abdominelle Schmerzen bei Kindern |  |
| Abszesse und Infektionen |  |
| Allergie |  |
| Angriff (Zustand nach) |  |
| Asthma |  |
| Atemnot bei Erwachsenen |  |
| Atemnot bei Kindern |  |
| Auffälliges Verhalten |  |
| Augenprobleme |  |
| Besorgte Eltern |  |
| Betrunkener Eindruck |  |
| Bisse und Stiche |  |
| Chemikalienkontakt |  |
| Diabetes |  |
| Durchfälle und Erbrechen |  |
| Extremitätenprobleme |  |
| Fremdkörper |  |
| Gastrointestinale Blutung |  |
| Gesichtsprobleme |  |
| Halsschmerzen |  |
| Hautausschläge |  |
| Herzklopfen |  |
| Hinkendes Kind |  |
| Hodenschmerz |  |
| Irritiertes (auffälliges) Kind |  |
| Körperstammverletzung |  |
| Kollabierter Erwachsener |  |
| Kopfschmerz |  |
| Kopfverletzung |  |
| Krampfanfall |  |
| Nackenschmerz |  |
| Ohrenprobleme |  |
| Psychiatrische Erkrankung |  |
| Rückenschmerz |  |
| Schreiendes Baby |  |
| Schwangerschaftsproblem |  |
| Schweres Trauma |  |
| Selbstverletzung |  |
| Sexuell erworbene Infektion |  |
| Stürze |  |
| Thoraxschmerz |  |
| Überdosierung und Vergiftung |  |
| Unwohlsein bei Erwachsenen |  |
| Unwohlsein bei Kindern |  |
| Urologische Probleme |  |
| Vaginale Blutung |  |
| Verbrennungen und Verbrühungen |  |
| Wunden |  |
| Zahnprobleme |  |
| Generelle Indikatoren |  |


* 

MTS-Indikator
0..1 Roptionaleinmal4 Elemente22156

Optional. Pflichtangabe bei der Verwendung von MTS. Angegeben wird der Triage-Gruppe bestimmende Indikator.

Synonyme:
Verwendeter Indikator
nokeda_mts_indicator

Rationale:
Medizinische Dokumentation. 
 Evaluierung der Ersteinschätzung.

Beziehung:
SpezialisierungMTS-Indikator | Datenelement aktin-dataelement-20156 | 2019-08-14

* 

MTS-Indikatoren ROT
0..1 RoptionaleinmalKode21047

Datentyp:
Kode

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SCTPOCC-49499008 | MTS-Indikatoren ROT | SNOMED-CT Postkoordinierte Terme |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [MTS-Indikatoren ROT](ValueSet-aktin-vs-mts-indicators-red.md) | 1.2.276.0.76.3.1.195.11.13 | 2024-07-22 |

| | |
| :--- | :--- |
| A-Problem |  |
| B-Problem |  |
| C-Problem |  |
| Akute Augenverletzung mit Chemikalien |  |
| Anhaltender Krampfanfall |  |
| Hypoglykämie |  |
| Nabelschnurvorfall |  |
| Nicht ansprechbares Kind |  |
| Sichtbare Körperteile des Föten |  |
| Speichelfluss |  |
| Stridor |  |


* 

MTS-Indikatoren ORANGE
0..1 RoptionaleinmalKode21048

Datentyp:
Kode

Beziehung:
SpezialisierungMTS-Indikatoren ORANGE | Datenelement nap-dataelement2020(1)-21048 | 2019-08-14

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SCTPOCC-25876001 | MTS-Indikatoren ORANGE | SNOMED-CT Postkoordinierte Terme |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [MTS-Indikatoren ORANGE](ValueSet-aktin-vs-mts-indicators-orange.md) | 1.2.276.0.76.3.1.195.11.14 | 2024-07-22 |

| | |
| :--- | :--- |
| Abruptes Einsetzen |  |
| Akute Atemnot? Sehr niedrige SpO2 |  |
| Akuter frisch- oder altblutiger Stuhlgang |  |
| Akuter vollständiger Visusverlust |  |
| Akutes Einsetzen nach einer Verletzung |  |
| Akutes neurologisches Defizit |  |
| Auffällige Allergie-Anamnese |  |
| Auffällige Anamnese mit GI-Blutungen |  |
| Auffällige respiratorische Anamnese |  |
| Auffälliger Verletzungsmechanismus |  |
| Besonderes Infektionsrisiko |  |
| Erbrechen von Blut |  |
| Erhöhte Atemarbeit |  |
| Erschöpfungszustand |  |
| Gefährdete Durchblutung |  |
| Gesichtsödem |  |
| Hervortreten von Organen |  |
| Kann nicht in ganzen Sätzen sprechen |  |
| Kardialer Schmerz |  |
| Keine Reaktion auf die Eltern |  |
| Kritischer Hautzustand |  |
| Meningismuszeichen |  |
| Nicht verblassender Ausschlag |  |
| Penetrationstrauma des Auges |  |
| Priapismus |  |
| Purpura |  |
| Reagiert nur auf Stimme oder Schmerz |  |
| Schlaffes Kind |  |
| Sehr heiß |  |
| Sehr niedriger Peakflow |  |
| Starker vaginaler Blutverlust |  |
| Stärkster Schmerz |  |
| Subcutane Gasansammlung |  |
| Unnormaler Puls |  |
| Unstillbare große Blutung |  |
| Unterkühlt |  |
| Vaginaler Blutverlust in der zweiten Schwangerschaftshälfte |  |
| Veränderter Bewusstseinszustand |  |
| Zungenödem |  |


* 

MTS-Indikatoren GELB
0..1 RoptionaleinmalKode21049

Datentyp:
Kode

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SCTPOCC-103391001 | MTS-Indikatoren GELB | SNOMED-CT Postkoordinierte Terme |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [MTS-Indikatoren GELB](ValueSet-aktin-vs-mts-indicators-yellow.md) | 1.2.276.0.76.3.1.195.11.15 | 2024-07-22 |

| | |
| :--- | :--- |
| Anhaltendes Erbrechen |  |
| Abdominalschmerz |  |
| Anzeichen der Dehydratation |  |
| Auffällige hämatologische Anamnese |  |
| Auffällige kardiale Anamnese |  |
| Bekannte Immunsuppression |  |
| Bericht über akutes Erbrechen von Blut |  |
| Bericht über Bewustlosigkeit |  |
| Bericht über jüngeren Auslandsaufenthalt |  |
| Blutauflagerungen im Stuhl |  |
| Blutungsneigung |  |
| Dysurie |  |
| Empfindliche Kopfhaut |  |
| Frisches neurologisches Defizit |  |
| Grobe Fehlstellung |  |
| Großflächige Absonderung oder Bläschenbildungen |  |
| Harnverhalt |  |
| Heiß |  |
| Hervortreten von Organen |  |
| Hodenschmerz |  |
| Hoher Blutdruck |  |
| Jünger reduzierte Sehschärfe |  |
| Keine Urinausscheidung |  |
| Kolikartige Schmerzen |  |
| Makrohämaturie |  |
| Mäßiger Schmerz |  |
| Niedrige O2-Sättigung |  |
| Niedriger Peakflow |  |
| Offene Fraktur |  |
| Pleuraschmerz |  |
| Rasches Einsetzen |  |
| Schmerzen bei Bewegung im Gelenk |  |
| Schwangerschaft möglich |  |
| Teerstuhl |  |
| Überwärmtes Gelenk |  |
| Überwärmtes Neugeborenes |  |
| Unpassende Vorgeschichte |  |
| Unstillbare kleine Blutung |  |
| Vaginaltrauma |  |
| Schmerzausstrahlung in die Schulter |  |


* 

MTS-Indikatoren GRÜN
0..1 RoptionaleinmalKode21050

Datentyp:
Kode

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SCTPOCC-394848005 | MTS-Indikatoren GRÜN | SNOMED-CT Postkoordinierte Terme |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [MTS-Indikatoren GRÜN](ValueSet-aktin-vs-mts-indicators-green.md) | 1.2.276.0.76.3.1.195.11.16 | 2024-07-22 |

| | |
| :--- | :--- |
| Ausfluss |  |
| Doppelbilder |  |
| Dysurie |  |
| Erbrechen |  |
| Fehlstellung |  |
| Fremdkörpergefühl |  |
| Gerötetes Auge |  |
| Gesichtsschwellung |  |
| Jüngerer Hörverlusst |  |
| Jüngerer leichter Schmerz |  |
| Jüngeres Problem |  |
| Lokale Infektion |  |
| Lokale Inflammation |  |
| Pfeifen, Keuchen |  |
| Schwellung |  |
| Schwindel |  |
| Thoraxinfektion |  |
| Thoraxverletzung |  |
| Überwärmt |  |
| Untypisches Verhalten |  |




* 

ESI-Triage
0..1 RoptionaleinmalKode21073

Synonyme:
nokeda_esi

Datentyp:
Kode

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 75636-1 | Emergency severity index [ESI] | Logical Observation Identifier Names and Codes |
| 1255873000 | Emergency Severity Index score (observable entity) | SNOMED Clinical Terms |

Konzeptliste

| | |
| :--- | :--- |
| sofortige lebensrettende Maßnahme notwendig |  |
| Hochrisikosituation |  |
| Verwirrt |  |
| lethargisch |  |
| desorientiert |  |
| Starke Schmerzen |  |
| Starkes Unwohlsein |  |
| großes kindliches Leid |  |
| mehr als eine Ressource benötigt |  |
| Vitalzeichen in der Gefahrenzone |  |
| Vitalzeichen nicht in der Gefahrenzone |  |
| eine Ressource benötigt |  |
| keine Ressourcen benötigt |  |




* 

Notfallanamnese
1..1 Rerforderlicheinmal5 Elemente10030

Beziehung:
SpezialisierungNotfallanamnese | Datenelement aktin-dataelement2015(2)-10030 | 2015-11-01SpezialisierungNotfallanamnese | Datenelement nap-dataelement2020(1)-10030 | 2018-01-25

* 

Beschwerden bei Vorstellung
1..1 Rerforderlicheinmal3 Elemente10034

 Beschwerden, die den Patienten in die Notaufnahme geführt haben aus der Sicht des Patient

Ursprünglich bis 29.09.2017:  
 Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.
 

Kommentar

Die wissenschaftliche Frage ob ärztliche und nicht-ärztliche Erhebung des Vorstellungsgrundes unterschiedlich ist, kann nur durch Erhebung von zwei Datenpunkten bei einem Patienten erhoben werden. Eine zweite Erhebung durch einen Arzt könnte in der Diskussion am 29.09.2017 in Studiensettings (Behringer, Somasundaram, Wrede) sinnvoll, soll aber zunächst nicht aufgenommen.

Quelle:
Patient

Beziehung:
SpezialisierungBeschwerden bei Vorstellung | Datenelement aktin-dataelement2015(2)-10034 | 2015-11-01

* 

Beschwerden bei Vorstellung (Freitext)
1..1 RerforderlicheinmalZeichenkette36

Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme vorbringt, synonym Grund der Vorstellung.

Kommentar

Konsens der (anwensenden) Sektionsmitglieder: Es soll ein Freitext-Feld geben, damit exakte Informationen über den Zustand des Patienten weitergegeben werden können. Zusätzlich soll ein Feld mit einem kodierten Wert (nach CEDIS) einfügt werden, um ein auswertbares Feld zu bekommen. Dieses soll auch in ein Register übermittelt werden, wobei hierbei auch die Information "nicht erhoben" oder "nicht ausgefüllt" bzw. "sonstige" zugelassen wird.

Datentyp:
Zeichenkette

Quelle:
Patient

Beziehung:
SpezialisierungBeschwerden bei Vorstellung (Freitext) | Datenelement aktin-dataelement2014(1)-36 | 2014-01-06


* 

Beschwerden bei Vorstellung (CEDIS)
0..1 RoptionaleinmalKode805

Die Beschwerden, die der Patient bei der Vorstellung in der Notaufnahme nach dem Katalog CEDIS vorbringt. 

Version CEDIS-PCL Version 5.1

Synonyme:
nokeda_cedis

Datentyp:
Kode

Beziehung:
SpezialisierungBeschwerden bei Vorstellung (CEDIS) | Datenelement aktin-dataelement2014(1)-805 | 2014-07-05

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 33962009 | Chief complaint (finding) | SNOMED Clinical Terms |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [CEDIS Presenting Complaint List 3.0](ValueSet-aktin-vs-cedis30.md) | 1.2.276.0.76.11.61 | DYNAMIC |

| | |
| :--- | :--- |
| Kardiovaskulär |  |
| Herzstillstand (nicht traumatisch) |  |
| Herzstillstand (traumatisch) |  |
| Brustschmerz (kardial) |  |
| Brustschmerz (nicht kardial) |  |
| Palpitationen/unregelmäßiger Herzschlag |  |
| Hypertonie |  |
| Allgemeine Schwäche |  |
| Synkope/Präsynkope |  |
| Ödem, generalisiert |  |
| Beinschwellung/Ödem |  |
| Kühle, pulslose Extremität |  |
| Eine Extremität gerötet, überwärmt |  |
| HNO (Ohren) |  |
| Ohrenschmerzen |  |
| Fremdkörper im Ohr |  |
| Hörverlust |  |
| Tinnitus |  |
| Ausfluss aus dem Ohr |  |
| Ohrverletzung |  |
| HNO (Mund, Rachen, Hals) |  |
| Zahn-/Zahnfleischprobleme |  |
| Trauma Gesicht |  |
| Halsschmerzen (wunder Rachen) |  |
| Halsschwellung/-schmerzen |  |
| Trauma Hals |  |
| Schluckbeschwerden/Dysphagie |  |
| Schmerzen im Gesicht (nicht traumatisch, nicht dental) |  |
| HNO (Nase) |  |
| Nasenbluten |  |
| Verstopfte Nase/Heuschnupfen |  |
| Fremdkörper in der Nase |  |
| Beschwerden eines Infektes der oberen Luftwege |  |
| Trauma Nase |  |
| Umweltbedingt |  |
| Erfrierung/Kälteverletzung |  |
| Schädliche Inhalation |  |
| Stromunfall |  |
| Exposition gegenüber Chemikalien |  |
| Unterkühlung |  |
| Ertrinkungsunfall |  |
| Hitzebedingte Beschwerden |  |
| Gastrointestinal |  |
| Bauchschmerzen |  |
| Appetitlosigkeit |  |
| Verstopfung |  |
| Durchfall |  |
| Fremdkörper im Rektum |  |
| Leistenschmerzen/-schwellung |  |
| Übelkeit und/oder Erbrechen |  |
| Rektale/perineale Schmerzen |  |
| Bluterbrechen |  |
| Peranaler Blutabgang/Teerstuhl |  |
| Ikterus |  |
| Schluckauf |  |
| Abdominelle Raumforderung/gespanntes Abdomen |  |
| Trauma anal/rektal |  |
| Fremdkörper oral/ösophageal |  |
| Trinkstörung des Neugeborenen |  |
| Neugeborenenikterus |  |
| Urogenital |  |
| Flankenschmerz |  |
| Hämaturie |  |
| Genitaler Ausfluss/Läsion |  |
| Penisschwellung |  |
| Skrotale Schmerzen und/oder Schwellung |  |
| Harnverhalt |  |
| Beschwerden eines Harnwegsinfektes |  |
| Oligurie |  |
| Polyurie |  |
| Trauma genital |  |
| Psychische Verfassung |  |
| Depression/Suizidalität/absichtliche Selbstschädigung |  |
| Angst/situationsbezogene Krise |  |
| Halluzinationen/Wahnvorstellungen |  |
| Schlafstörung |  |
| Gewalttätiges Verhalten/Fremdgefährdung |  |
| Soziales Problem |  |
| Sonderbares Verhalten |  |
| Sorge um das Wohlergehen des Patienten |  |
| Kindliche Verhaltensauffälligkeit |  |
| Neurologisch |  |
| Veränderter Bewußtseinszustand |  |
| Verwirrtheit |  |
| Schwindel |  |
| Kopfschmerz |  |
| Krampfanfall |  |
| Gangstörung/Ataxie |  |
| Kopfverletzung |  |
| Zittern |  |
| Schwäche in den Extremitäten/Symptome eines Schlaganfalls |  |
| Sensibilitätsstörung/Parästhesie |  |
| Schlaffes Kind |  |
| Geburtshilfe/Gynäkologie |  |
| Menstruationsbeschwerden |  |
| Fremdkörper in der Vagina |  |
| Vaginaler Ausfluss |  |
| Sexueller Übergriff |  |
| Vaginale Blutung |  |
| Schamlippenschwellung |  |
| Schwangerschaftsprobleme ≤ 20. SSW |  |
| Schwangerschaftsprobleme > 20. SSW |  |
| Vaginale Schmerzen/Schmerzen beim Geschlechtsverkehr |  |
| Postpartale Beschwerden |  |
| Augenheilkunde |  |
| Exposition des Auges gegenüber Chemikalien |  |
| Fremdkörper im Auge |  |
| Sehstörung |  |
| Augenschmerzen |  |
| Rotes Auge, Ausfluss aus dem Auge |  |
| Lichtscheu |  |
| Doppelbilder |  |
| Periorbitale Schwellung |  |
| Trauma Auge |  |
| Kontrolluntersuchung der Augen |  |
| Orthopädisch/Unfall-chirurgisch |  |
| Rückenschmerzen |  |
| Traumatische Rücken-/Wirbelsäulenverletzung |  |
| Amputation |  |
| Schmerzen obere Extremität |  |
| Schmerzen untere Extremität |  |
| Verletzung obere Extremität |  |
| Verletzung untere Extremität |  |
| Gelenkschwellung |  |
| Kindliche Gangstörung/Schmerzen beim Gehen |  |
| Gipskontrolle |  |
| Respiratorisch |  |
| Luftnot |  |
| Atemstillstand |  |
| Husten/Verschleimung |  |
| Hyperventilation |  |
| Bluthusten |  |
| Fremdkörper in den Atemwegen |  |
| Allergische Reaktion |  |
| Stridor |  |
| Giemen ohne weitere Beschwerden |  |
| Apnoeanfälle bei Säuglingen |  |
| Haut |  |
| Biss |  |
| Insektenstich |  |
| Abschürfung |  |
| Riss-/Quetsch-/Schnitt-/Stichwunde |  |
| Verbrennung |  |
| Kontakt mit Blut oder Körperflüssigkeiten |  |
| Juckreiz |  |
| Hautausschlag |  |
| Lokalisierte Schwellung/Rötung |  |
| Wundkontrolle |  |
| Sonstige Hautprobleme |  |
| Schwellung/Beule/Schwiele |  |
| Rötung/Spannungsgefühl in der Brust |  |
| Ausschluß eines Parasitenbefalls |  |
| Zyanose |  |
| Spontane Hauteinblutungen |  |
| Fremdkörper in der Haut |  |
| Entfernung von Klammern/Nähten |  |
| Substanzmissbrauch |  |
| Substanzmissbrauch/Intoxikation |  |
| Einnahme einer Überdosierung |  |
| Substanzentzug |  |
| Trauma |  |
| Polytrauma - penetrierend |  |
| Polytrauma - stumpf |  |
| Isoliertes Thoraxtrauma - penetrierend |  |
| Isoliertes Thoraxtrauma - stumpf |  |
| Isoliertes Abdominaltrauma - penetrierend |  |
| Isoliertes Abdominaltrauma - stumpf |  |
| Allgemeine und sonstige Beschwerden |  |
| Exposition gegenüber einer übertragbaren Krankheit |  |
| Fieber |  |
| Hyperglykämie |  |
| Hypoglykämie |  |
| Direkte Überweisung/Weiterleitung |  |
| Verbandswechsel |  |
| Bildgebung/Blutuntersuchung |  |
| Problem mit Medizinprodukt |  |
| Verschreibung/Bedarf an Medikamenten |  |
| Entfernung Ring |  |
| Auffällige Ergebnisse Labor/Bildgebung |  |
| Blässe/Anämie |  |
| Postoperative Komplikationen |  |
| Geringfügige unspezifische Beschwerden |  |
| Unstillbares Schreien |  |
| Angeborene Probleme bei Kindern |  |
| Neugeborenes |  |
| Wiedervorstellung zur Behandlung |  |
| Patient aufgenommen und vor Ersteinschätzung wieder gegangen |  |


* 

Ereigniseintritt
0..1 RoptionaleinmalDatum/Zeit20101

Genauer Zeitpunkt des Ereigniseintritts bzw. Symptombeginns bei Schlaganfall, Herzinfarkt, Unfall, Reanimation, etc. (minimal Angabe des Datums und der Uhrzeit) – oder – auf der Basis der Angabe einer Symptomdauer ausgerechnetes Datum (minimal Angabe des Datums)

Synonyme:
Traumaregister-S-Unfallzeitpunkt
Beschwerdebeginn
B2HIR-Infarktbeginn

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr |

Rationale:
Traumaregister, Schlaganfallregister, Medizinische Dokumentation, DGUV-Verfahren, B2HIR, ADSR

Operationalisation:
Es sind Eingabemöglichkeit anzubieten: entweder Datum/(Zeit) oder Symptomdauer.
Entspricht Unfalldatum/-Zeit (141) des DGUV-Verfahren

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 298059007 | Date of onset (observable entity) | SNOMED Clinical Terms |



* 

Zeitpunkt erster Arztkontakt
1..1 RerforderlicheinmalDatum/Zeit37

Zeitpunkt des ersten Arztkontaktes in der Notaufnahme

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Rationale:
Qualitätsmanagement Ersteinschätzung, B2HIR

Beziehung:
SpezialisierungZeitpunkt erster Arztkontakt | Datenelement aktin-dataelement2014(1)-37 | 2014-01-06


* 

Notfallanamnese des Patienten
1..1 RerforderlicheinmalText40

Kommentar

options: Freitext / Memo

Datentyp:
Text

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungNotfallanamnese des Patienten | Datenelement aktin-dataelement2014(1)-40 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 96145-8 | Emergency medicine Evaluation note | Logical Observation Identifier Names and Codes |


* 

Unfall-Anamnese
0..1 Roptionaleinmal4 Elemente20154

Spezielle Informationen zur Unfall-Anamnese

Rationale:
TraumaRegister

* 

Unfallursache
0..1 RoptionaleinmalKode20156

Ursache des Unfalles

Synonyme:
nokeda_trauma_intention
TraumaRegister-S-Ursache

Datentyp:
Kode

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 11375-3 | Injury intent | Logical Observation Identifier Names and Codes |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallursache (Notaufnahme)](ValueSet-aktin-vs-accident-reason-snomed.md) | 1.2.276.0.76.3.1.195.11.6 | 2024-02-14 |

| | | | |
| :--- | :--- | :--- | :--- |
| Unfall | 417163006 | Accidental event (event) | SNOMED Clinical Terms |
| V. a. Gewaltverbrechen | SCTPOCC-52684005 | Verdacht auf Gewaltverbrechen | SNOMED-CT Postkoordinierte Terme |
| V. a. Suizid | SCTPOCC-44301001 | Verdacht auf Suizid | SNOMED-CT Postkoordinierte Terme |
| andere | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |


* 

Fahrzeug des Verunfallten
0..1 RoptionaleinmalKode20278

Welches Fahrzeug hat die verunfallte Person gefahren

Datentyp:
Kode

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Fahrzeug des Verunfallten](ValueSet-aktin-vs-fahrzeug-des-verunfallten.md) | 1.2.276.0.76.3.1.195.11.8 | 2024-06-26 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Fahrzeug - als Fußgänger angefahren | V09.3 | Pedestrian injured in unspecified traffic accident | ICD10 |
| 214218008 | Pedestrian hit by motor vehicle (event) | SNOMED Clinical Terms | |
| PKW | 71783008 | Automobile, device (physical object) | SNOMED Clinical Terms |
| LKW | 12247004 | Truck, device (physical object) | SNOMED Clinical Terms |
| Bus | 22674006 | Motor bus, device (physical object) | SNOMED Clinical Terms |
| Motorrad | 90748009 | Motorcycle, device (physical object) | SNOMED Clinical Terms |
| Traktor | 303973000 | Agricultural vehicle (physical object) | SNOMED Clinical Terms |
| Fahrrad | 31493009 | Pedal cycle, device (physical object) | SNOMED Clinical Terms |
| unterstütztes Fahrrad | 705415002 | Assistive cycle (physical object) | SNOMED Clinical Terms |
| E-Scooter | 465073007 | Assistive scooter, electric-motor-driven (physical object) | SNOMED Clinical Terms |
| Straßenbahn | 38548008 | Streetcar, device (physical object) | SNOMED Clinical Terms |
| Zug | 62193008 | Railway train, device (physical object) | SNOMED Clinical Terms |
| Flugzeug | 21753002 | Aircraft, device (physical object) | SNOMED Clinical Terms |
| Schiff | 12561005 | Watercraft, device (physical object) | SNOMED Clinical Terms |
| Anderes | 74964007 | Other (qualifier value) | LOI RC Component |


* 

Unfallkinetik
0..1 RoptionaleinmalKode20280

Datentyp:
Kode

Operationalisation:
Mehrfachauswahl möglich
Wenn Fahrzeug ... ausgewählt, dann muss Fahrzeug des Verunfallten mindestens auch ausgewählt sein

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 67496-0 | Other injury risk factors NEMSIS | Logical Observation Identifier Names and Codes |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallkinetik](ValueSet-aktin-vs-accident-type.md) | 1.2.276.0.76.3.1.195.11.5 | 2024-02-14 |

| | | | |
| :--- | :--- | :--- | :--- |
| Sturz mit Fallhöhe >= 3 m | LA28130-5 | Height range of fall - Greater than 3 meters | Logical Observation Identifier Names and Codes |
| Sturz mit Fallhöhe < 3 m | LA28131-3 | Height range of fall - Less than 3 meters | Logical Observation Identifier Names and Codes |
| Ebenerdiger Sturz | 33036003 | Fall on same level (event) | SNOMED Clinical Terms |
| Fahrzeug gegen (fest)stehendes Objekt | 429061003 | Injury due to impact of moving subject with the stationary object (disorder) | SNOMED Clinical Terms |
| Fahrzeug gegen sich bewegendes Objekt | 242984003 | Injury of unknown intent due to impact with moving vehicle (disorder) | SNOMED Clinical Terms |
| Schlag | 219236005 | Assault by striking with blunt object (event) | SNOMED Clinical Terms |
| Schuss | 269796009 | Shotgun accident (event) | SNOMED Clinical Terms |
| Stich | 274923000 | Accident caused by edge tool (event) | SNOMED Clinical Terms |
| Explosion | 39826003 | Struck by explosion (event) | SNOMED Clinical Terms |
| Verpuffung | 33980000 | Deflagration (physical force) | SNOMED Clinical Terms |
| Verschüttung | 242023009 | Asphyxia by burial under powder or solid matter (event) | SNOMED Clinical Terms |
| Lawine | 242559006 | Accident caused by surface earth or water movement (event) | SNOMED Clinical Terms |
| Andere | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |


* 

Unfallart TraumaRegister
0..1 RoptionaleinmalKode21748

Unfallart kategorisiert wie TraumaRegister. Entweder Dokumentation von Unfallkinetik und Fahrzeug des Verunfallten und automatisches Mapping auf Unfallart TraumaRegister, oder alleinige Dokumentation Unfallart TraumaRegister in der Notaufnahmedokumentation.

Synonyme:
nokeda_trauma_cause
TraumaRegister-S-Unfallart

Datentyp:
Kode

Operationalisation:
Entweder automatische Ableitung aus Unfallkinetik und Fahrzeug des Verunfallten nach folgender Mapping-Tabelle oder alleinige Verwendung

Beziehung:
AdaptationUnfallkinetik | Datenelement nap-dataelement2020(1)-20280 | 2019-02-01AdaptationFahrzeug des Verunfallten | Datenelement nap-dataelement2020(1)-20278 | 2019-02-01SpezialisierungUnfallart | Datenelement traumareg-dataelement-2.38900 | 2019-06-02

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallart Traumaregister](ValueSet-aktin-vs-unfallart-traumaregister.md) | 1.2.276.0.76.3.1.195.11.18 | 2024-08-08 |

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Verkehr - PKW-Insasse |  | V49 | Car occupant injured in other and unspecified transport accidents | ICD10 |
| Verkehr - LKW-Insasse |  | V69 | Occupant of heavy transport vehicle injured in other and unspecified transport accidents | ICD10 |
| Verkehr - Bus-Insasse |  | V79 | Bus occupant injured in other and unspecified transport accidents | ICD10 |
| Verkehr – Motorradfahrer/-sozius |  | 297186008 | Motorcycle accident (event) | SNOMED Clinical Terms |
| Verkehr – Fahrrad |  | V19 | Pedal cycle rider injured in other and unspecified transport accidents | ICD10 |
| Verkehr – unterstütztes Fahrrad |  | 1395876000 | Electric bicycle accident (event) | SNOMED Clinical Terms |
| Verkehr - E-Scooter | E-Bike/Pedelec | 1264045009 | Electric scooter accident (event) | SNOMED Clinical Terms |
| Verkehr - Fußgänger angefahren |  | V09 | Pedestrian injured in other and unspecified transport accidents | ICD10 |
| Verkehr - Sonstiger Verkehrsunfall |  | V99 | Unspecified transport accident | ICD10 |
| Sturz - Sturz mit Fallhöhe >= 3m |  | LA28130-5 | Height range of fall - Greater than 3 meters | SNOMED Clinical Terms |
| Sturz - Sturz mit Fallhöhe < 3m |  | LA28131-3 | Height range of fall - Less than 3 meters | Logical Observation Identifier Names and Codes |
| Sturz - ebenerdiger Sturz |  | 33036003 | Fall on same level (event) | SNOMED Clinical Terms |
| Sonstige - Schlagverletzung | Gegenstand, Ast, ... | Y00 | Assault by blunt object | ICD10 |
| Sonstige - Schussverletzung |  | X93 | Assault by handgun discharge | ICD10 |
| Sonstige - Stichverletzung |  | X99 | Assault by sharp object | ICD10 |
| Sonstige - Explosion/Verpuffung |  | X96 | Assault by explosive material | ICD10 |
| Sonstige - Verschüttung |  | W20 | Struck by thrown, projected or falling object | ICD10 |
| Sonstige - andere Unfallarten |  | X59.9 | Exposure to unspecified factor causing other and unspecified injury | ICD10 |



* 

Verdacht auf Alkohol-, Drogen-, Medikamenteneinfluss?
0..1 RoptionaleinmalKode20365

Synonyme:
nokeda_substanceinfluence

Datentyp:
Kode

Rationale:
F1000 
 RKI

Operationalisation:
Mehrfachauswahl möglich. Beschreibung der Anzeichen im Freitext.

Beziehung:
SpezialisierungVerdacht auf Alkohol-, Drogen-, Medikamenteneinfluss? | Datenelement nap-dataelement2020(1)-20365 | 2019-02-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 88068-2 | Cause of intoxication | Logical Observation Identifier Names and Codes |
| 424461008 | Altered behavior due to substance use (finding) | SNOMED Clinical Terms |

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Substanz-Einfluss](ValueSet-aktin-vs-substances-used.md) | 1.2.276.0.76.3.1.195.11.23 | 2024-07-22 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Verdacht | LA28145-3 | Patient is not influenced by substance use | Logical Observation Identifier Names and Codes |
| unbekannte Substanz | LA28144-6 | Unknown substance | Logical Observation Identifier Names and Codes |
| Alkohol | LA28139-6 | Alcohol | Logical Observation Identifier Names and Codes |
| Medikament | LA22650-8 | Medication | Logical Observation Identifier Names and Codes |
| Drogen (illegal) | LA28141-2 | Illegal drug | Logical Observation Identifier Names and Codes |
| Mehrere Substanzen | LA28142-0 | Multiple substances | Logical Observation Identifier Names and Codes |
| Andere Substanz | LA46-8 | Other | Logical Observation Identifier Names and Codes |



* 

Klinische Basisdaten Patient
0..1 Roptionaleinmal3 Elemente10016

Klinische Basisdaten zum Patienten

Beziehung:
SpezialisierungKlinische Basisdaten Patient | Datenelement aktin-dataelement2015(2)-10016 | 2015-11-01SpezialisierungKlinische Basisdaten Patient | Datenelement nap-dataelement2020(1)-10016 | 2018-01-25

* 

Allergien
0..1 Roptionaleinmal3 Elemente10009

Beziehung:
SpezialisierungAllergien | Datenelement aktin-dataelement2014(1)-10009 | 2014-09-25SpezialisierungAllergien | Datenelement nap-dataelement2020(1)-10009 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ALG | Allergien | Act Code |
| 609328004 | Allergic disposition (disorder) | SNOMED Clinical Terms |

* 

Allergie Beschreibung
1..1 RerforderlicheinmalText35

Freitext für anamnestisch bestehende Unverträglichkeiten / Allergien

Kommentar

options: Freitext / Memo

Datentyp:
Text

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungAllergie Beschreibung | Datenelement aktin-dataelement2014(1)-35 | 2014-01-06


* 

Agens
0..1 RoptionaleinmalKode21593

Substanz oder Stoff, für die eine Allergie/Unverträglichkeit vorliegt

Datentyp:
Kode

Beziehung:
SpezialisierungAgens | Datenelement pmp-dataelement2017-6124 | 2017-06-04
Noch keine Konzeptliste


* 

Abgeleitete Informationen zur Weitergabe
0..1 Roptionaleinmal2 Elemente29219

Beziehung:
SpezialisierungAbgeleitete Informationen zur Weitergabe | Datenelement nap-dataelement2020(1)-29219 | 2020-11-07

* 

Antibiotikaallergie
0..1 RoptionaleinmalBoolescher Wert21598

Anamnestischer Verdacht oder bestehende Antibiotikaallergie

Kommentar

Wenn strukturierte Informationen zu Agens vorhanden sind, dann automatisch befüllen.

options: Ankreuzfeld markiert bedeutet "Ja"

Datentyp:
Boolescher Wert

Beziehung:
SpezialisierungAntibiotikaallergie | Datenelement nap-dataelement2020(1)-21598 | 2019-10-27SpezialisierungAntibiotikaallergie | Datenelement aktin-dataelement2014(1)-33 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| J01 | ANTIBACTERIALS FOR SYSTEMIC USE | WHO Anatomical Therapeutic Chemical classification |
| 373249005 | Anti-infective agent (substance) | SNOMED Clinical Terms |
| 150961000146104 | Antibiotic allergy (finding) | SNOMED Clinical Terms |


* 

Kontrastmittelallergie
0..1 RoptionaleinmalBoolescher Wert21599

Anamnestisch bestehende oder Verdacht auf eine Kontrastmittelallergie

Kommentar

Wenn strukturierte Informationen zu Agens vorhanden sind, dann automatisch befüllen.

options: Ankreuzfeld markiert bedeutet "Ja"

Datentyp:
Boolescher Wert

Beziehung:
SpezialisierungKontrastmittelallergie | Datenelement nap-dataelement2020(1)-21599 | 2019-10-27SpezialisierungKontrastmittelallergie | Datenelement aktin-dataelement2014(1)-32 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| V08 | CONTRAST MEDIA | WHO Anatomical Therapeutic Chemical classification |
| 293637006 | Contrast media allergy (disorder) | SNOMED Clinical Terms |
| 385420005 | Contrast media (substance) | SNOMED Clinical Terms |




* 

Schwangerschaft
0..1 RoptionaleinmalKode5

Patient ist schwanger, bzw. die Möglichkeit einer Schwangerschaft kann nicht ausgeschlossen werden.

Synonyme:
TraumaRegister-S-Schwangerschaft

Datentyp:
Kode

Quelle:
Anamnese, Mutterpass, Bildgebung, Labor, Fremdanamnese

Beziehung:
SpezialisierungSchwanger | Datenelement aktin-dataelement2014(1)-5 | 2014-01-06

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Schwangerschafts-Status](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.46-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.46 | DYNAMIC |

| | | | |
| :--- | :--- | :--- | :--- |
| Patient ist schwanger | 1 | Patient ist schwanger | divi-codesystem-46 |
| 77386006 | Patient currently pregnant (finding) | SNOMED Clinical Terms | |
| Patient ist nicht schwanger | 0 | Patient ist nicht schwanger | divi-codesystem-46 |
| 60001007 | Not pregnant (finding) | SNOMED Clinical Terms | |
| Information nicht erhebbar | UNK | Unbekannt | Null Flavor |


* 

Tetanusschutz
0..1 RoptionaleinmalKode6

Status des Tetanusschutz

Kommentar

options: 1 = Patient hat Tetanusschutz 2 = Patient hat keinen Tetanusschutz 0 = Information nicht erhebbar

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungTetanusschutz | Datenelement aktin-dataelement2014(1)-6 | 2014-01-06

Konzeptliste

| | |
| :--- | :--- |
| Patient hat Tetanusschutz |  |
| Patient hat keinen Tetanusschutz |  |
| Information nicht erhebbar |  |



* 

Vitalparameter
1..* Rerforderlichwiederholbar9 Elemente10006

Gruppe der Vitalparameter

Beziehung:
SpezialisierungVitalparameter und Scores | Datenelement aktin-dataelement2015(2)-10006 | 2015-11-01SpezialisierungVitalparameter | Datenelement nap-dataelement2020(1)-10006 | 2018-01-25

* 

Zeitpunkt
1..1 RerforderlicheinmalDatum/Zeit20366

Zeitpunkt des einzelnen Vitalparameters. 

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Operationalisation:
Alle Vitalparameter müssen mit Zeitstempel gespeichert werden.


* 

Atemfrequenz
0..1 RoptionaleinmalQuantität9

Atemzüge des Patienten pro Minute

Kommentar

options: 0-99

Synonyme:
nokeda_respiratoryrate

Datentyp:
Quantität

Rationale:
Medizinische Dokumentation

Beziehung:
SpezialisierungAtemfrequenz | Datenelement aktin-dataelement2014(1)-9 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 9279-1 | Respiratory rate | Logical Observation Identifier Names and Codes |
| 86290005 | Respiratory rate (observable entity) | SNOMED Clinical Terms |


* 

Pulsoximetrische Sauerstoffsättigung
0..1 RoptionaleinmalQuantität10

Pulsoximetrisch bestimmte periphere Sauerstoffsättigung des Patienten in Prozent  [%]

Kommentar

options: 0-100

Synonyme:
nokeda_oxygensaturation

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| % |

Rationale:
Medizinische Dokumentation

Beziehung:
SpezialisierungSauerstoffsättigung | Datenelement aktin-dataelement2014(1)-10 | 2014-01-06SpezialisierungPulsoximetrische Sauerstoffsättigung | Datenelement nap-dataelement2020(1)-10 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 20564-1 | Oxygen saturation in Blood | Logical Observation Identifier Names and Codes |
| 59408-5 | Oxygen saturation in Arterial blood by Pulse oximetry | Logical Observation Identifier Names and Codes |
| 103228002 | Hemoglobin saturation with oxygen (observable entity) | SNOMED Clinical Terms |
| 442476006 | Arterial oxygen saturation (observable entity) | SNOMED Clinical Terms |


* 

Blutdruck
0..1 Roptionaleinmal2 Elemente20141

Datenelemente des Blutdrucks

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 85354-9 | Blood pressure panel with all children optional | Logical Observation Identifier Names and Codes |

* 

Systolischer Blutdruck
0..1 RoptionaleinmalQuantität11

Systolischer Blutdruck des Patienten in der Notaufnahme [mmHg]

Kommentar

options: 0-300

Synonyme:
nokeda_bloodpressure_systolic

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| mmHg |

Beziehung:
SpezialisierungSystolischer Blutdruck | Datenelement aktin-dataelement2014(1)-11 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8480-6 | Systolic blood pressure | Logical Observation Identifier Names and Codes |
| 271649006 | Systolic blood pressure (observable entity) | SNOMED Clinical Terms |
| 72313002 | Systolic arterial pressure (observable entity) | SNOMED Clinical Terms |


* 

Diastolischer Blutdruck
0..1 RoptionaleinmalQuantität20143

Diastolischer Blutdruckwert

Synonyme:
nokeda_bloodpressure_diastolic

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| mmHg |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8462-4 | Diastolic blood pressure | Logical Observation Identifier Names and Codes |
| 271650006 | Diastolic blood pressure (observable entity) | SNOMED Clinical Terms |



* 

Herzfrequenz
0..1 RoptionaleinmalQuantität12

Herzfrequenz des Patienten [Schläge/min] per EKG abgeleitet

Kommentar

options: 0-300

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| /min |

Rationale:
Medizinische Dokumentation

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungHerzfrequenz | Datenelement aktin-dataelement2014(1)-12 | 2014-01-06SpezialisierungHerzfrequenz | Datenelement nap-dataelement2020(1)-12 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8867-4 | Heart rate | Logical Observation Identifier Names and Codes |
| 76282-3 | Heart rate.beat-to-beat by EKG | Logical Observation Identifier Names and Codes |
| 364075005 | Heart rate (observable entity) | SNOMED Clinical Terms |


* 

Puls
0..1 Roptionaleinmal1 Element20146

Puls des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen

Rationale:
Medizinische Dokumentation

* 

Pulsfrequenz
0..1 RoptionaleinmalQuantität20282

Pulsfrequenz des Patienten per manuellem Auszählen, Pulsoximeter oder invasiver Druckmessung gemessen

Synonyme:
nokeda_pulsefreq

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 400 | /min |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8867-4 | Heart rate | Logical Observation Identifier Names and Codes |
| 78564009 | Heart rate measured at systemic artery (observable entity) | SNOMED Clinical Terms |



* 

Pupillenweite
0..1 Roptionaleinmal2 Elemente10032

Beziehung:
SpezialisierungPupillenweite | Datenelement aktin-dataelement2014(1)-10032 | 2014-09-25

* 

Pupillenweite (rechts)
1..1 RerforderlicheinmalKode18

Pupillenweite (rechts) bei Aufnahme in die Notaufnahme

Kommentar

TR-DGU 2013 SR-/OP-Phase 12 3 Pupillengröße (ohne li/re) QM = nein B_PUPIL_SIZE Numerisch 0 = Normal, 1 = Anisokorie, 2 = Beidseits weit

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungPupillenweite (rechts) | Datenelement aktin-dataelement2014(1)-18 | 2014-01-06

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite (quantitativ)](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.49-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.49 | DYNAMIC |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht ausgefüllt | UNK | Unbekannt | Null Flavor |
| weit | D | weit | divi-codesystem-49 |
| 188557000 | Large pupil (finding) | SNOMED Clinical Terms | |
| mittel | M | mittel | divi-codesystem-49 |
| 420335002 | Medium size pupil (finding) | SNOMED Clinical Terms | |
| eng | C | eng | divi-codesystem-49 |
| 301939004 | Constricted pupil (finding) | SNOMED Clinical Terms | |


* 

Pupillenweite (links)
1..1 RerforderlicheinmalKode20018

Pupillenweite (links) bei Aufnahme in die Notaufnahme

Kommentar

TR-DGU 2013 SR-/OP-Phase 12 3 Pupillengröße (ohne li/re) QM = nein B_PUPIL_SIZE Numerisch 0 = Normal, 1 = Anisokorie, 2 = Beidseits weit

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungPupillenweite (links) | Datenelement aktin-dataelement2014(1)-20018 | 2014-01-06

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite (quantitativ)](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.49-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.49 | DYNAMIC |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht ausgefüllt | UNK | Unbekannt | Null Flavor |
| weit | D | weit | divi-codesystem-49 |
| 188557000 | Large pupil (finding) | SNOMED Clinical Terms | |
| mittel | M | mittel | divi-codesystem-49 |
| 420335002 | Medium size pupil (finding) | SNOMED Clinical Terms | |
| eng | C | eng | divi-codesystem-49 |
| 301939004 | Constricted pupil (finding) | SNOMED Clinical Terms | |



* 

Pupillenreaktion
0..1 Roptionaleinmal2 Elemente10033

Beziehung:
SpezialisierungPupillenreaktion | Datenelement aktin-dataelement2014(1)-10033 | 2014-09-25

* 

Pupillenreaktion (rechts)
1..1 RerforderlicheinmalKode19

Pupillenreaktion (rechts) bei Aufnahme in der Notaufnahme

Kommentar

TR-DGU 2013 SR-/OP-Phase 13 4 Pupillenreaktion (ohne li/re) QM = nein B_PUPIL_REAK Numerisch 0 = Spontan, 1 = Verzögert, 3 = Lichtstarr

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungPupillenreaktion (rechts) | Datenelement aktin-dataelement2014(1)-19 | 2014-01-06

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenreaktion](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.50-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.50 | DYNAMIC |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht ausgefüllt | UNK | Unbekannt | Null Flavor |
| prompt | B | prompt | divi-codesystem-50 |
| LA25441-9 | Reactive to light | LOINC | |
| träge | D | träge | divi-codesystem-50 |
| LA24899-9 | Sluggishly reactive to light | LOINC | |
| keine | A | keine | divi-codesystem-50 |
| LA25442-7 | Not reactive to light | LOINC | |


* 

Pupillenreaktion (links)
1..1 RerforderlicheinmalKode20019

Pupillenreaktion (links) bei Aufnahme in der Notaufnahme

Kommentar

TR-DGU 2013 SR-/OP-Phase 13 4 Pupillenreaktion (ohne li/re) QM = nein B_PUPIL_REAK Numerisch 0 = Spontan, 1 = Verzögert, 3 = Lichtstarr

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungPupillenreaktion (links) | Datenelement aktin-dataelement2014(1)-20019 | 2014-01-06

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenreaktion](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.50-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.50 | DYNAMIC |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht ausgefüllt | UNK | Unbekannt | Null Flavor |
| prompt | B | prompt | divi-codesystem-50 |
| LA25441-9 | Reactive to light | LOINC | |
| träge | D | träge | divi-codesystem-50 |
| LA24899-9 | Sluggishly reactive to light | LOINC | |
| keine | A | keine | divi-codesystem-50 |
| LA25442-7 | Not reactive to light | LOINC | |



* 

Körperkerntemperatur
0..1 Roptionaleinmal1 Element20

Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]

Kommentar

options: 0,0 - 45,0

Rationale:
Datum des Traumaregister 

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungKörperkerntemperatur | Datenelement aktin-dataelement2015(2)-20 | 2015-11-01SpezialisierungKörperkerntemperatur | Datenelement nap-dataelement2020(1)-20 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8329-5 | Body temperature - Core | Logical Observation Identifier Names and Codes |
| 8310-5 | Body temperature | Logical Observation Identifier Names and Codes |
| 276885007 | Core body temperature (observable entity) | SNOMED Clinical Terms |

* 

Körperkerntemperatur
0..1 RoptionaleinmalQuantität20050

Gemessene Temperatur bei Aufnahme in die Notaufnahme [°C]

Kommentar

options: 0,0 - 45,0

Synonyme:
nokeda_temperature

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0.0 | 45.0 | °C |

Beispiel:
Normwert: 37,0

Rationale:
Datum des Traumaregister 
 

Beziehung:
SpezialisierungKörperkerntemperatur | Datenelement nap-dataelement2020(1)-20050 | 2018-01-25SpezialisierungKörperkerntemperatur | Datenelement aktin-dataelement2015(2)-20050 | 2016-06-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 8329-5 | Body temperature - Core | Logical Observation Identifier Names and Codes |
| 8310-5 | Body temperature | Logical Observation Identifier Names and Codes |
| 276885007 | Core body temperature (observable entity) | SNOMED Clinical Terms |




* 

Scores
0..1 Roptionaleinmal3 Elemente20207

Gruppe von Scores in der Notfallmedizin

* 

Glasgow Coma Scale (GCS)
0..1 Roptionaleinmal4 Elemente10007

Beziehung:
SpezialisierungGlasgow Coma Scale (GCS) | Datenelement aktin-dataelement2014(1)-10007 | 2014-09-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 35088-4 | Glasgow coma scale | Logical Observation Identifier Names and Codes |
| 248241002 | Glasgow coma score (observable entity) | SNOMED Clinical Terms |

* 

GCS Augenöffnen
1..1 RerforderlicheinmalOrdinalzahl13

Initialer Parameter "Augenöffnen" der GCS bei Aufnahme des Patienten in die Notaufnahme

Kommentar

options: 1 = keine 2 = auf Schmerzreiz 3 = auf Aufforderung 4 = spontan

Datentyp:
Ordinalzahl

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungGCS Augenöffnen | Datenelement aktin-dataelement2014(1)-13 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 9267-6 | Glasgow coma score eye opening | Logical Observation Identifier Names and Codes |
| 281395000 | Glasgow Coma Score eye opening subscore (observable entity) | SNOMED Clinical Terms |

Konzeptliste


* 

GCS verbale Antwort
1..1 RerforderlicheinmalOrdinalzahl14

Initialer Parameter "verbale Antwort" der GCS bei Aufnahme des Patienten in die Notaufnahme

Kommentar

options: 1 = keine 2 = unverständlich 3 = inadäquat 4 = verwirrt 5 = orientiert

Datentyp:
Ordinalzahl

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungGCS verbale Antwort | Datenelement aktin-dataelement2014(1)-14 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 9270-0 | Glasgow coma score verbal | Logical Observation Identifier Names and Codes |
| 281397008 | Glasgow Coma Scale verbal response subscore (observable entity) | SNOMED Clinical Terms |

Konzeptliste


* 

GCS motorische Antwort
1..1 RerforderlicheinmalOrdinalzahl16

Initialer Parameter "motorische Antwort" der GCS bei Aufnahme des Patienten in die Notfallaufnahnme

Kommentar

options: 1 = keine 2 = Streckbewegung auf Reize 3 = Beugebewegung auf Reize 4 = ungezielte Bewegung auf Schmerzreiz 5 = gezielte Bewegung auf Schmerzreiz 6 = Aufforderung

Datentyp:
Ordinalzahl

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungGCS motorische Antwort | Datenelement aktin-dataelement2014(1)-16 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 9268-4 | Glasgow coma score motor | Logical Observation Identifier Names and Codes |
| 281396004 | Glasgow Coma Scale motor response subscore (observable entity) | SNOMED Clinical Terms |

Konzeptliste


* 

GCS Summe
1..1 RerforderlicheinmalOrdinalzahl17

Summe der GCS bei Aufnahme des Patienten

Kommentar

options: 3-15

Datentyp:
Ordinalzahl

Quelle:
Ansprechpartner: Kulla

Operationalisation:
Summe von item #13, #14 und #16

Beziehung:
SpezialisierungGCS Summe | Datenelement aktin-dataelement2014(1)-17 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 9269-2 | Glasgow coma score total | Logical Observation Identifier Names and Codes |
| 248241002 | Glasgow coma score (observable entity) | SNOMED Clinical Terms |



* 

modified Rankin Skala Score
0..1 RoptionaleinmalKode114

Die Rankin Skala ist eine einfache Ordinalskala, die die funktionelle Einschränkung eines Patienten beschreibt, vor einer Akuterkrankung aber auch als Outcome nach z.B. Rehabilitation. Sie reicht von 0 bis 5 Punkten bei Aufnahme im Krankenhaus. 

- Keine Symptome, kann alle gewohnten Aufgaben und Aktivitäten verrichten (0 Punkte) - Keine wesentliche Funktionseinschränkung trotz Symptomen, kann alle gewohnten Aufgaben und Aktivitäten verrichten (1 Punkt) - Geringgradige Funktionseinschränkung, nicht alle früheren Aktivitäten möglich, aber unabhängig im täglichen Leben (2 Punkte) - Mäßiggradige Funktionseinschränkung, bedarf einiger Unterstützung, ist aber ohne Hilfe gehfähig (3 Punkte) - Mittelschwere Funktionseinschränkung, Hilfe zum Gehen und für eigene körperliche Bedürfnisse nötig (4 Punkte) - Schwere Funktionseinschränkung, bettlägrig, inkontinent, kontinuierliche Pflege notwendig (5 Punkte)

Kommentar

options: 0 = Rankin 0; 1 = Rankin 1; 2 = Rankin 2; 3 = Rankin 3; 4 = Rankin 4; 5 = Rankin 5; 6 = Rankin 6;

Datentyp:
Kode

Rationale:
ADSR

Quelle:
Rankin J. zerebral vascular accidents in people over the age of 60: Prognosis. Scott Med J. 1957;2:200-215

Beziehung:
SpezialisierungRankin Skala Score | Datenelement aktin-dataelement2014(1)-114 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 75859-9 | Modified rankin scale | Logical Observation Identifier Names and Codes |
| 273729003 | Rankin scale (assessment scale) | SNOMED Clinical Terms |

Konzeptliste

| | |
| :--- | :--- |
| keine Symptome |  |
| keine wesentliche Funktionseinschränkung |  |
| geringgradige Funktionseinschränkung |  |
| mäßiggradige Funktionseinschränkung |  |
| mittelschwere Funktionseinschränkung |  |
| schwere Funktionseinschränkung |  |
| Tod |  |


* 

Schmerzmessung
0..1 Roptionaleinmal1 Element20815

* 

Numerischen Rating Skala
0..1 RoptionaleinmalQuantität21

Schmerzmessung mit der Numerischen Rating Skala von 0 (kein Schmerz) bis 10 (maximal vorstellbarer Schmerz)

Kommentar

options: 0-10

Datentyp:
Quantität

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 10 |

Beziehung:
SpezialisierungSchmerz | Datenelement aktin-dataelement2014(1)-21 | 2014-01-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 72514-3 | Pain severity - 0-10 verbal numeric rating | Logical Observation Identifier Names and Codes |
| 22253000 | Pain (finding) | SNOMED Clinical Terms |




* 

Diagnostik
0..1 Roptionaleinmal3 Elemente10011

Beziehung:
SpezialisierungDiagnostik | Datenelement nap-dataelement2020(1)-10011 | 2018-01-25SpezialisierungDiagnostik | Datenelement aktin-dataelement2015(1)-10011 | 2015-01-15

* 

Bildgebende Diagnostik
0..1 Roptionaleinmal2 Elemente20720

* 

Magnetresonanztomographie
0..1 Roptionaleinmal1 Element20727

Kommentar

| | | |
| :--- | :--- | :--- |
| 113091000 | Magnetic resonance imaging (procedure) | SNOMED Clinical Terms |

* 

Untersuchungsregion
0..1 RoptionaleinmalKode20726

Datentyp:
Kode

Konzeptliste

| | |
| :--- | :--- |
| Abdomen |  |
| Knochen |  |
| Brust |  |
| Halswirbelsäule |  |
| Thorax |  |
| Gesicht |  |
| Kopf |  |
| Untere Extremität |  |
| Lumbale Wirbelsäule |  |
| Hals |  |
| Becken |  |
| Wirbelsäule |  |
| Thorakale Wirbelsäule |  |
| Untere Extremität |  |
| Ganzkörper |  |
| Sonstige |  |



* 

Röntgen
0..* Roptionalwiederholbar1 Element20728

* 

Untersuchungsregion
0..1 RoptionaleinmalKode20729

Datentyp:
Kode

Konzeptliste

| | |
| :--- | :--- |
| Abdomen |  |
| Thorax |  |
| Kopf |  |
| Obere Extremität |  |
| Untere Extremität |  |
| Gesamte Wirbelsäule |  |
| Halswirbelsäule |  |
| Thorakale Wirbelsäule |  |
| Lumbale Wirbelsäule |  |
| Thorakolumbale Wirbelsäule |  |
| Hals |  |
| Becken |  |
| Sonstige |  |




* 

Abgeleitete Informationen über Diagnostik zur Weitergabe
0..1 Roptionaleinmal13 Elemente21762

Beziehung:
SpezialisierungAbgeleitete Informationen über Diagnostik zur Weitergabe | Datenelement nap-dataelement2020(1)-21762 | 2020-02-25

* 

Mikrobiologie angefordert
0..1 RoptionaleinmalBoolescher Wert21764

Wurde ein Mikrobiologische Untersuchung angefordert?

Synonyme:
nokeda_lab_infections

Datentyp:
Boolescher Wert

Rationale:
Wenn ein Element von Mikrobiologie/Virologie ausgefüllt ist, dann JA

Beziehung:
SpezialisierungMikrobiologie angefordert | Datenelement nap-dataelement2020(1)-21764 | 2020-02-25AdaptationMikrobiologie/Virologie | Datenelement nap-dataelement2020(1)-20458 | 2019-02-04

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 19851009 | Microbiology procedure (procedure) | SNOMED Clinical Terms |


* 

BGA angefordert
0..1 RoptionaleinmalBoolescher Wert29264

Wurde eine BGA angefordert?

Synonyme:
nokeda_bga

Datentyp:
Boolescher Wert

Rationale:
NoKeDa

Operationalisation:
Wenn ein Datenelement von Blutgasanalyse ausgefüllt, dann JA

Beziehung:
AdaptationBlutgasanalyse | Datenelement nap-dataelement2020(1)-20223 | 2019-01-29SpezialisierungBGA angefordert | Datenelement nap-dataelement2020(1)-29264 | 2020-11-17

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 278297009 | Blood gas analysis (procedure) | SNOMED Clinical Terms |


* 

EKG angefordert
0..1 RoptionaleinmalBoolescher Wert29265

Wurde ein 12-Kanal-EKG angefordert?

Synonyme:
nokeda_ecg

Datentyp:
Boolescher Wert

Rationale:
NoKeDa

Operationalisation:
WENN Datenelement von 12-Kanal-EKG ausgefüllt DANN Ja

Beziehung:
Adaptation12-Kanal-EKG | Datenelement nap-dataelement2020(1)-10041 | 2018-01-25SpezialisierungEKG angefordert | Datenelement nap-dataelement2020(1)-29265 | 2020-11-17

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 29303009 | Electrocardiographic procedure (procedure) | SNOMED Clinical Terms |


* 

Sonographie angefordert
0..1 RoptionaleinmalBoolescher Wert29266

Wurde eine Sonographie angefordert?

Synonyme:
nokeda_sono

Datentyp:
Boolescher Wert

Rationale:
NoKeDa

Operationalisation:
WENN ein Element von Notfallsonographie, DANN Ja

Beziehung:
SpezialisierungSonographie angefordert | Datenelement nap-dataelement2020(1)-29266 | 2020-11-17AdaptationNotfallsonographie | Datenelement nap-dataelement2020(1)-20197 | 2019-08-03

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 16310003 | Ultrasonography (procedure) | SNOMED Clinical Terms |


* 

Röntgenthorax angefordert
0..1 RoptionaleinmalBoolescher Wert29267

Wurde ein Röntgenthorax angefordert?

Synonyme:
nokeda_xraythorax

Datentyp:
Boolescher Wert

Rationale:
NoKeDa

Operationalisation:
Wenn Untersuchungsregion = 'Thorax' DANN JA

Beziehung:
AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20729 | 2019-03-02SpezialisierungRöntgenthorax angefordert | Datenelement nap-dataelement2020(1)-29267 | 2020-11-17

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 415232002 | Radiographic procedure of chest (procedure) | SNOMED Clinical Terms |


* 

Röntgen-Thorax durchgeführt
0..1 RoptionaleinmalBoolescher Wert21964

Wurde ein Röntgen-Thorax durchgeführt?

Synonyme:
TraumaRegister-SR-Röntgen Thorax

Datentyp:
Boolescher Wert

Operationalisation:
Wenn einmal Untersuchungsregion = Thorax dann JA

Beziehung:
SpezialisierungRöntgen-Thorax durchgeführt | Datenelement nap-dataelement2020(1)-21964 | 2020-07-06AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20729 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 415232002 | Radiographic procedure of chest (procedure) | SNOMED Clinical Terms |


* 

Röntgen-Becken durchgeführt
0..1 RoptionaleinmalBoolescher Wert21966

Wurde ein Röntgen-Becken durchgeführt?

Synonyme:
TraumaRegister-SR-Röntgen Becken

Datentyp:
Boolescher Wert

Operationalisation:
Wenn einmal Untersuchungsregion = Becken dann JA

Beziehung:
AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20729 | 2019-03-02SpezialisierungRöntgen-Becken durchgeführt | Datenelement nap-dataelement2020(1)-21966 | 2020-07-06

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 268425006 | Pelvis X-ray (procedure) | SNOMED Clinical Terms |


* 

Röntgen-Wirbelsäule durchgeführt
0..1 RoptionaleinmalBoolescher Wert21968

Wurde ein Röntgen der Wirbelsäule durchgeführt?

Synonyme:
TraumaRegister-SR-Röntgen Wirbelsäule

Datentyp:
Boolescher Wert

Operationalisation:
JA, wenn Untersuchungsregion = Wirbelsäule 

Beziehung:
SpezialisierungRöntgen-Wirbelsäule durchgeführt | Datenelement nap-dataelement2020(1)-21968 | 2020-07-06AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20729 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 79760008 | Radiography of spine (procedure) | SNOMED Clinical Terms |


* 

CT Kopf durchgeführt
0..1 RoptionaleinmalBoolescher Wert21972

Wurde ein selektives Kopf-CT durchgeführt?

Synonyme:
TraumaRegister-SR-CT-Kopf

Datentyp:
Boolescher Wert

Rationale:
TraumaRegister

Quelle:
Tr

Operationalisation:
 JA wenn CT-Untersuchungsregion = Kopf 

Beziehung:
SpezialisierungCT Kopf durchgeführt | Datenelement nap-dataelement2020(1)-21972 | 2020-08-31AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20723 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 303653007 | Computed tomography of head (procedure) | SNOMED Clinical Terms |


* 

CT HWS durchgeführt
0..1 RoptionaleinmalBoolescher Wert21974

Wurde ein selektives CT der Halswirbelsäule durchgeführt?

Synonyme:
TraumaRegister-SR-CT-HWS

Datentyp:
Boolescher Wert

Rationale:
TraumaRegister

Operationalisation:
JA wenn Untersuchungsregion = Halswirbelsäule

Beziehung:
SpezialisierungCT HWS durchgeführt | Datenelement nap-dataelement2020(1)-21974 | 2020-08-31AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20723 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 241578008 | Computed tomography of cervical spine (procedure) | SNOMED Clinical Terms |


* 

CT Thorax durchgeführt
0..1 RoptionaleinmalBoolescher Wert21976

Wurde ein CT des Thorax durchgeführt?

Synonyme:
TraumaRegister-SR-CT-Thorax

Datentyp:
Boolescher Wert

Rationale:
TraumaRegister

Operationalisation:
JA wenn Untersuchungsregion = Thorax

Beziehung:
SpezialisierungCT Thorax durchgeführt | Datenelement nap-dataelement2020(1)-21976 | 2020-08-31AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20723 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 169069000 | Computed tomography of chest (procedure) | SNOMED Clinical Terms |


* 

CT Abdomen durchgeführt
0..1 RoptionaleinmalBoolescher Wert21978

Wurde ein selektives CT des Abdomens durchgführt?

Synonyme:
TraumaRegister-SR-CT-Abdomen

Datentyp:
Boolescher Wert

Rationale:
TraumaRegister

Operationalisation:
JA wenn Untersuchungsregion = Abdomen

Beziehung:
SpezialisierungCT Abdomen durchgeführt | Datenelement nap-dataelement2020(1)-21978 | 2020-08-31AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20723 | 2019-03-02

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 169070004 | Computed tomography of abdomen (procedure) | SNOMED Clinical Terms |


* 

CT- bzw. MR- bzw. DS-Angiographie
0..1 RoptionaleinmalKode22056

Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt worden?

Synonyme:
ADSR-31

Datentyp:
Kode

Rationale:
ADSR

Operationalisation:
Möglichst automatische Bewertung: 
 nein WENN kein Angiographie dokumentiert 
 vor Aufnahme WENN Untersuchungszeitpunkt Angiographie < Aufnahmezeitpunkt 
 direkt im Anschluss an native Bildgebung WENN Untersuchungszeitpunkt Angiographie >= Aufnahmezeitpunkt UND Untersuchungszeitpunkt Kopf-CT = Untersuchungszeitpunkt Kontrastmittel 
 nicht direkt im Anschluss an native Bildgebung aber ≤ 24 h WENN Untersuchungszeitpunkt Angiographie >= Aufnahmezeitpunkt UND Angiographie-Aufnahmezeitpunkt <= 24 h UND Untersuchungszeitpunkt Kopf-CT = Untersuchungszeitpunkt Kontrastmittel 
 nicht direkt im Anschluss an native Bildgebung aber > 24 h WENN Untersuchungszeitpunkt Angiographie >= Aufnahmezeitpunkt UND Angiographie-Aufnahmezeitpunkt > 24 h UND Untersuchungszeitpunkt Kopf-CT = Untersuchungszeitpunkt Kontrastmittel 

Beziehung:
AdaptationKontrastmittel | Datenelement nap-dataelement2020(1)-22060 | 2020-09-10AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-22058 | 2020-09-10AdaptationKontrastmittel | Datenelement nap-dataelement2020(1)-20724 | 2019-03-02AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20726 | 2019-03-02SpezialisierungCT- bzw. MR- bzw. DS-Angiographie | Datenelement nap-dataelement2020(1)-22056 | 2020-09-10AdaptationUntersuchungszeitpunkt | Datenelement nap-dataelement2020(1)-20721 | 2019-03-02AdaptationUntersuchungsregion | Datenelement nap-dataelement2020(1)-20723 | 2019-03-02AdaptationAngiographie | Datenelement nap-dataelement2020(1)-22059 | 2020-09-10AdaptationAngiographie | Datenelement nap-dataelement2020(1)-22061 | 2020-09-10

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-122 | Wurde und wenn wann wurde ein CT-/MR-/DS-Angiographie im Vergleich zur nativen Bildgebung durchgeführt? | Kandidaten LOINC Terme |

Konzeptliste

| | |
| :--- | :--- |
| nein |  |
| vor Aufnahme |  |
| direkt im Anschluss an native Bildgebung |  |
| nicht direkt im Anschluss an native Bildgebung aber ≤ 24 h |  |
| nicht direkt im Anschluss an native Bildgebung aber > 24 h |  |



* 

Wildcard: Diagnostik
0..* Roptionalwiederholbar4 Elemente29601

**Wildcard für Diagnostische Befunde und Beobachtungen**

Mehr Informationen finden sich im zugehörigen [Datensatz](http://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39) in diesem Projekt.

Synonyme:
Wildcard: Observation

* 

Klinisch relevante Zeitangaben
0..1 Roptionaleinmal2 Elemente29608

* 

Zeitpunkt
0..1 RoptionaleinmalDatum/Zeit29603

Klinisch relevanter Zeitpunkt

Datentyp:
Datum/Zeit


* 

Zeitraum
0..1 RoptionaleinmalDauer29609

Klinisch relevanter Zeitraum von / (bis)

Datentyp:
Dauer



* 

Code
1..1 RerforderlicheinmalKode29604

Code der Wildcard-Diagnostilk / Wildcard-Therapie laut [Verzeichnis](https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39).

Datentyp:
Kode


* 

Wert
1..1 RerforderlicheinmalZeichenkette29605

Ergebnis der diagnostischen Verrichtung / Ergebnis der Beobachtung laut [Verzeichnis](http://art-decor.org/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39).

Datentyp:
Zeichenkette


* 

Definitorischer Link
1..1 RerforderlicheinmalZeichenkette29606

Link zur Definition im [Verzeichnis](https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39) der Wildcard-Diagnostilk / Wildcard-Therapie

Datentyp:
Zeichenkette




* 

Maßnahmen
1..1 Rerforderlicheinmal3 Elemente22159

Maßnahmen, die in der Notaufnahme an dem Patienten durchgeführt werden

Beziehung:
SpezialisierungMaßnahmen | Datenelement nap-dataelement2020(1)-20159 | 2019-01-27

* 

Medikamentöse Therapie
0..* Roptionalwiederholbar1 Element20668

Informationen zur medikamentösen Therapie 

* 

Medikation
0..1 Roptionaleinmal0 Elemente30086

(An anderer Stelle im Detail definiert, hier nur referenziert)

Medikation

Beziehung:
SpezialisierungMedikation | Datenelement iopcde-dataelement-482 | 2023-12-27



* 

Isolation
0..1 Roptionaleinmal2 Elemente10004

Isolation des Patienten notwendig?

Beziehung:
SpezialisierungIsolation | Datenelement aktin-dataelement2015(1)-10004 | 2015-01-15SpezialisierungIsolation | Datenelement nap-dataelement2020(1)-10004 | 2018-01-25

* 

Isolation
1..1 RerforderlicheinmalKode7

Patient muss aufgrund einer (z.B. möglicherweise übertragbaren Erkrankung) isoliert werden.

Kommentar

Optionen: Patient muss isoliert werden / Patient muss nicht isoliert werden

Datentyp:
Kode

Quelle:
Ansprechpartner: Kulla

Beziehung:
KopieIsolation | Datenelement aktin-dataelement2014(1)-10004 | 2014-09-25SpezialisierungIsolation | Datenelement aktin-dataelement2015(1)-7 | 2015-01-15

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 40174006 | Isolation procedure (procedure) | SNOMED Clinical Terms |

Konzeptliste

| | |
| :--- | :--- |
| Patient muss isoliert werden |  |
| Patient muss nicht isoliert werden |  |


* 

Isolation Begründung
1..1 RerforderlicheinmalKode8

Begründung und Beschreibung der Hintergründe der Patientenisolation

Synonyme:
nokeda_isolation

Datentyp:
Kode

Rationale:
 
* Abbildung des Aufwandes für die Isolation
* Einschätzung der Infektionsgefahr (für Personal und Patienten)
* Dokumentation des Infektionsschutz
* Einhaltung der Hygienerichtlinien
 

Operationalisation:
Automatische Befüllung von "Keine Isolation" wenn Isolation = Nein

Beziehung:
SpezialisierungIsolation Begründung | Datenelement aktin-dataelement2015(1)-8 | 2015-01-15SpezialisierungIsolation Begründung | Datenelement nap-dataelement2020(1)-8 | 2018-01-25AdaptationIsolation | Datenelement nap-dataelement2020(1)-10004 | 2018-01-25

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Isolationsgrund](ValueSet-aktin-vs-isolation-reason.md) | 1.2.276.0.76.3.1.195.11.25 | 2024-02-19 |

| | | | |
| :--- | :--- | :--- | :--- |
| Keine Isolation |  | | |
| multiresistenter Keim | 32811000119109 | Infection caused by multi antimicrobial drug resistant bacteria (disorder) | SNOMED Clinical Terms |
| Gastroenteritis | 25374005 | Inflammation of stomach and intestine (disorder) | SNOMED Clinical Terms |
| Tuberkulose | 56717001 | Tuberculosis (disorder) | SNOMED Clinical Terms |
| Meningitis | 7180009 | Meningitis (disorder) | SNOMED Clinical Terms |
| Influenza | 6142004 | Influenza (disorder) | SNOMED Clinical Terms |
| COVID-19 | 840539006 | Disease caused by severe acute respiratory syndrome coronavirus 2 (disorder) | SNOMED Clinical Terms |
| Neutropenie | 303011007 | Neutropenic disorder (disorder) | SNOMED Clinical Terms |
| Prophylaktische Isolation auf Basis RKI-Empfehlung | 409522005 | Standard precautions (procedure) | SNOMED Clinical Terms |
|  | 6415009 | Human respiratory syncytial virus (organism) | SNOMED Clinical Terms |
| Andere | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |



* 

Wildcard: Therapie
0..* Roptionalwiederholbar3 Elemente29610

**Wildcard für Therapien und Prozeduren**

Mehr Informationen finden sich im zugehörigen [Datensatz](http://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39) in diesem Projekt.

Synonyme:
Wildcard: Procedure

* 

Klinisch relevante Zeitangaben
0..1 Roptionaleinmal2 Elemente29613

* 

Zeitpunkt
1..1 RerforderlicheinmalDatum/Zeit29614

Klinisch relevanter Zeitpunkt

Datentyp:
Datum/Zeit


* 

Zeitraum
1..1 RerforderlicheinmalDauer29615

Klinisch relevanter Zeitraum von / (bis)

Datentyp:
Dauer



* 

Code
1..1 RerforderlicheinmalKode29612

Code der Wildcard-Diagnostilk / Wildcard-Therapie laut [Verzeichnis](https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39).

Datentyp:
Kode


* 

Definitorischer Link
1..1 RerforderlicheinmalZeichenkette29611

Link zur Definition im [Verzeichnis](https://art-decor.org/ad/#/aktin-/datasets/dataset/2.16.840.1.113883.2.6.60.3.1.11/2023-12-28T22:06:39) der Wildcard-Diagnostilk / Wildcard-Therapie

Datentyp:
Zeichenkette




* 

Abschlussdiagnosen
0..1 Roptionaleinmal1 Element10018

Beziehung:
SpezialisierungAbschlussdiagnosen | Datenelement nap-dataelement2020(1)-10018 | 2018-01-25SpezialisierungAbschlussdiagnosen | Datenelement aktin-dataelement2015(2)-10018 | 2015-11-01

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 89100005 | Final diagnosis (discharge) (contextual qualifier) (qualifier value) | SNOMED Clinical Terms |

* 

Abschlussdiagnose
0..* Roptionalwiederholbar5 Elemente10012

Beziehung:
SpezialisierungAbschlussdiagnose | Datenelement aktin-dataelement2015(2)-10012 | 2015-11-01SpezialisierungAbschlussdiagnose | Datenelement nap-dataelement2020(1)-10012 | 2018-01-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| 11300-1 | ED diagnosis | Logical Observation Identifier Names and Codes |

* 

Freitext Abschlussdiagnose
0..1 RoptionaleinmalText42

Freitext der Abschlussdiagnose

Kommentar

options: Freitext / Memo

Datentyp:
Text

Beziehung:
SpezialisierungAbschlussdiagnose | Datenelement aktin-dataelement2015(2)-42 | 2015-11-01SpezialisierungAbschlussdiagnose | Datenelement nap-dataelement2020(1)-42 | 2018-01-25


* 

ICD-10
1..1 RerforderlicheinmalKode44

ICD10 Code / Primärdiagnose bei mehrfachkodierten ICD-10-Codes

Kommentar

options: X00.00

Datentyp:
Kode

Beziehung:
SpezialisierungICD10 | Datenelement aktin-dataelement2015(2)-44 | 2015-11-01SpezialisierungICD10 | Datenelement nap-dataelement2020(1)-44 | 2018-01-25
Noch keine Konzeptliste


* 

ICD-10 Sekundärdiagnose
0..1 RoptionaleinmalKode29508

Bei mehrfachkodierten ICD-10-Codes: Sekundärdiagnose zur ICD-10 Primärdiagnose

Datentyp:
Kode

Beziehung:
AdaptationICD10 | Datenelement nap-dataelement2020(1)-44 | 2018-01-25SpezialisierungICD10 Sekundärdiagnose | Datenelement nap-dataelement2020(1)-29508 | 2022-02-22
Noch keine Konzeptliste


* 

Zusatzkennzeichen
0..1 RoptionaleinmalKode20024

Ambulante Diagnosen, die den ambulanten Abrechnungskriterien unterliegen, können mit Zusatzkennzeichen erweitert werden.

Kommentar

Ambulante Diagnosen müssen mit einem Zusatzkennzeichen erweitert werden. Diagnosen nach DRG-Kodierrichtlinien haben kein Attribut, was in diesem Zusammenhang immer das Attribut gesichert bedeutet.

Synonyme:
nokeda_diagnosis_icd4_certainty

Datentyp:
Kode

Beziehung:
SpezialisierungZusatzkennzeichen | Datenelement aktin-dataelement2015(2)-20024 | 2016-01-12

Konzeptliste

| | |
| :--- | :--- |
| Verdachtsdiagnose |  |
| ausgeschlossene Diagnose |  |
| Zustand nach der Diagnose |  |
| gesicherte Diagnose |  |


* 

Führende Abschlussdiagnose? / Sequenznummer
0..1 RoptionaleinmalZähler20023

Ist diese Abschlussdiagnose die Hauptdiagnose?
Eine Abschlussdiagnose muss als führende Diagnose und damit Hauptdiagnose gekennzeichnet werden.

Führende Abschlussdiagnose: Sequenznummer = 1

Weitere Abschlussdiagnosen: Sequenznummer > 1

Synonyme:
nokeda_diagnosis_icd4_rank

Datentyp:
Zähler

Eigenschaften:

| |
| :--- |
| 1 |

Beziehung:
SpezialisierungFührende Abschlussdiagnose / Sequenznummer | Datenelement aktin-dataelement2015(1)-20023 | 2018-01-25SpezialisierungFührende Abschlussdiagnose / Sequenznummer | Datenelement aktin-dataelement2015(1)-20023 | 2015-11-01




* 

Weiteres Procedere / Therapieempfehlung / Weiterbehandler
0..1 Roptionaleinmal1 Element10014

Beziehung:
SpezialisierungWeiteres Procedere / Therapieempfehlung / Weiterbehandler | Datenelement nap-dataelement2020(1)-10014 | 2018-01-25SpezialisierungWeiteres Procedere / Therapieempfehlung / Weiterbehandler | Datenelement aktin-dataelement2015(2)-10014 | 2015-11-01

* 

Procedere
0..1 RoptionaleinmalText46

Freitext für weiteres Procedere / Therapieempfehlung an den Weiterbehandler

Kommentar

options: Freitext / Memo

Datentyp:
Text

Quelle:
Ansprechpartner: Kulla

Beziehung:
SpezialisierungProcedere | Datenelement aktin-dataelement2014(1)-46 | 2014-01-06



* 

Administrative Verlegungs-/Entlassungsinformationen
0..1 Roptionaleinmal5 Elemente21607

Beziehung:
SpezialisierungAdministrative Verlegungs-/Entlassungsinformationen | Datenelement nap-dataelement2020(1)-21607 | 2019-10-27

* 

Typ Verlegung
0..1 RoptionaleinmalKode20021

Wohin wird der Patient bei Verlegung aus der Notaufnahme/INZ in das angeschlossene Krankenhaus verlegt?

Die Verlegung in externe Häuser wurde vereinfacht, da das Ziel im dortigen Haus unbekannt.

Datentyp:
Kode

Rationale:
Abbildung TraumaRegister
Abbildung G-BA-Beschluss zur gestuften Notfallversorgung

Beziehung:
SpezialisierungTyp Verlegung | Datenelement aktin-dataelement2015(1)-20021 | 2015-06-20

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Referral actions](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.53-DYNAMIC.html)nur in ART-DECOR | 1.2.276.0.76.11.53 | DYNAMIC |

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Verlegung intern |  | 37729005 | Patient transfer, in-hospital (procedure) | SNOMED Clinical Terms |
| intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...) |  | 1 | intern: OP / Intervention (z.B. Herzkatheter, Endoskopie, ...) | Referral actions |
| intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke) |  | 3 | intern: Überwachung (ICU / IMC / Chest-Pain-Unit / Stroke) | Referral actions |
| intern: Beobachtungsstation der Notaufnahme/INZ | Verlegung auf Beobachtungsstation des Integrierten Notfallzentrums bzw. der NotaufnahmeElement wird auf TraumaRegister-Überwachung gemappt. | 7 | intern - Beobachtungsstation der Notaufnahme/INZ | Referral actions |
| intern: Normalstation |  | 5 | intern: Normalstation | Referral actions |
| Verlegung in ein anderes Krankenhaus |  | 429202003 | Transfer of care to hospital (procedure) | SNOMED Clinical Terms |
| Sonstiges |  | OTH | Sonstiges | Null Flavor |


* 

Typ Entlassung
0..1 RoptionaleinmalKode20022

Datentyp:
Kode

Beziehung:
SpezialisierungTyp Entlassung | Datenelement nap-dataelement2020(1)-20022 | 2018-01-25SpezialisierungTyp Entlassung | Datenelement aktin-dataelement2015(1)-20022 | 2015-06-20

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Value Set 1.2.276.0.76.11.56](https://aktin.art-decor.pub/aktin-html-20260923T154812/voc-1.2.276.0.76.11.56-2015-11-17T000000.html)nur in ART-DECOR | 1.2.276.0.76.11.56 | 2015-11-17 |

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Tod |  | 371828006 | Patient deceased during stay (discharge status = dead) (finding) | SNOMED Clinical Terms |
|  | 1 | Tod | 1.2.276.0.76.3.1.195.5.56 | |
| Entlassung gegen ärztlichen Rat |  | 225928004 | Patient self-discharge against medical advice (procedure) | SNOMED Clinical Terms |
|  | 2 | Entlassung gegen ärztlichen Rat | 1.2.276.0.76.3.1.195.5.56 | |
| Behandlung durch Pat. abgebrochen |  | 34596002 | Patient discharge, elopement (procedure) | SNOMED Clinical Terms |
|  | 3 | Behandlung durch Pat. abgebrochen | 1.2.276.0.76.3.1.195.5.56 | |
| Entlassung nach Hause |  | 306689006 | Discharge to home (procedure) | SNOMED Clinical Terms |
|  | 4 | Entlassung nach Hause | 1.2.276.0.76.3.1.195.5.56 | |
| Entlassung zu weiterbehandelnden Arzt | Entspricht "Behandlung regulär beendet, nachstationäre Behandlung vorgesehen" aus §21, sowie "ambulante Bahndlung mit Empfehlung zum Besuch Vertragsarzt" | 183515008 | Referral to physician (procedure) | SNOMED Clinical Terms |
|  | 5 | Entlassung zu weiterbehandelnden Arzt | 1.2.276.0.76.3.1.195.5.56 | |
| Entlassung in Hospiz |  |  | | |
| Entlassung in Rehabilitationseinrichtung |  |  | | |
| Entlassung in Pflegeeinrichtung |  |  | | |
| kein Arztkontakt |  |  | | |
| Sonstige Entlassung |  | 74964007 | Other (qualifier value) | SNOMED Clinical Terms |
|  | OTH | Sonstiges | 2.16.840.1.113883.5.1008 | |


* 

Zeitpunkt Entscheidung zur Verlegung / Entlassung
0..1 RoptionaleinmalDatum/Zeit20237

Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden. 

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-124 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Der Zeitpunkt, zu dem die Entscheidung zur stationären Verlegung oder ambulanten Entlassung festgelegt wurden. | Kandidaten LOINC Terme |


* 

Zeitpunkt Patient verlegungs- / entlassungsfähig
0..1 RoptionaleinmalDatum/Zeit20814

Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. Ab dann wartet der Patient auf ein Bett bzw. auf die Transportgelegenheit in die ambulante Versorgung, unter Umständen bei weiterer dokumentationswürdigem Monitoring und Therapie. 

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Rationale:
Notwendig zur Berechnung eines Exit-Blocks

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-125 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeitpunkt, zu dem die Behandlung in der Notaufnahme beendet ist und die Befundung/Therapie/deren Dokumentation abgeschlossen wurde. | Kandidaten LOINC Terme |


* 

Zeitpunkt Patient verlegt / entlassen nach
0..1 RoptionaleinmalDatum/Zeit882

Wann wurde der Patient verlegt oder entlassen?

Kommentar

dd.mm.yyyy hh24:mi

options: Datum Uhrzeit

Synonyme:
TraumaRegister-SR-Weiterverlegung-Zeitpunkt

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Rationale:
Traumaregister 2014

Beziehung:
SpezialisierungZeitpunkt Patient verlegt / entlassen nach | Datenelement aktin-dataelement2015(1)-882 | 2015-01-15

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-126 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Wann wurde der Patient verlegt oder entlassen? | Kandidaten LOINC Terme |



* 

Dokumentationsinformationen
0..1 Roptionaleinmal2 Elemente21743

Beziehung:
SpezialisierungDokumentationsinformationen | Datenelement nap-dataelement2020(1)-21743 | 2020-02-25

* 

Berechnete Zeitintervalle
0..1 Roptionaleinmal1 Element21755

Berechnete Zeitintervalle zwischen verschiedenen Prozesszeitpunkten

* 

Zeit bis zum Export
0..1 RoptionaleinmalQuantität21742

Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem; Bei mehr als 28 Tagen (=672 Stunden) Maximalwert angeben.

Synonyme:
nokeda_refresh_period

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 672 | Stunden |

Operationalisation:
has_multiple_instances = FALSE

Kein Mapping aus Rohdaten; bei der Datenbereitstellung berechnetes Zeitintervall aus Exportzeitpunkt und nokeda_date/nokeda_hour.

Automatische Berechnung aus Zeitpunkt Export aus EDIS - Aufnahmezeitpunkt 

Beziehung:
AdaptationZeitpunkt Beginn patientenbezogene Dokumentation | Datenelement nap-dataelement2020(1)-21744 | 2020-02-25AdaptationZeitpunkt Export aus EDIS | Datenelement nap-dataelement2020(1)-21741 | 2020-02-25SpezialisierungZeit bis zum Export | Datenelement nokeda-dataelement-46 | 2020-01-09

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-134 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Zeit [in vollen Stunden] vom Beginn der Vorstellung bis zum Export-Zeitpunkt aus dem Primärsystem | Kandidaten LOINC Terme |



* 

Datenbereitstellung
0..1 Roptionaleinmal2 Elemente21739

Beziehung:
SpezialisierungDatenbereitstellung | Datenelement nap-dataelement2020(1)-21739 | 2020-02-25

* 

Name des EDIS
0..1 RoptionaleinmalZeichenkette21738

Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system); wenn keine ED-Spezialanwendung verwendet wird, das KIS.

|
|

Synonyme:
nokeda_edis_software

Datentyp:
Zeichenkette

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 32 |

Beispiel:
Epias ED
ERPath
e.care
ORBIS Cockpit Notaufnahme

Operationalisation:
 
has_multiple_instances = FALSE  
Kein Mapping aus Rohdaten; manuell beschrieben aus der Kenntnis der lokal verwendeten Software; Information zur Software und zum Hersteller bereitstellen, sollte der Hersteller unterschiedliche Produkte anbieten. 

Beziehung:
SpezialisierungName des EDIS | Datenelement nokeda-dataelement-15 | 2019-11-28SpezialisierungName des EDIS | Datenelement nap-dataelement2020(1)-21738 | 2020-02-25

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-135 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Name der lokal verwendeten Software zur primären Datenerfassung (EDIS, emergency department information system | Kandidaten LOINC Terme |


* 

Version des EDIS
0..1 RoptionaleinmalZeichenkette21740

Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS (ggf. KIS)

Synonyme:
nokeda_edis_version

Datentyp:
Zeichenkette

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 32 |

Operationalisation:
 has_multiple_instances = FALSE 
 Kein Mapping aus Rohdaten; manuell beschrieben aus der Kenntnis der lokal verwendeten Software-Version; alternativ dynamisches Auslesen falls lokal oder zentral verzeichnet. 
 

Beziehung:
SpezialisierungVersion des EDIS | Datenelement nokeda-dataelement-43 | 2020-01-09

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FLN-136 | Abgeleitete Informationen über Diagnostik zur Weitergabe - Versionsnummer und/oder Bezeichnung (nach Herstellerangaben) des EDIS (ggf. KIS) | Kandidaten LOINC Terme |




ART-DECOR Publikation: [AKTIN Notfalldokumentation | Release 2026.1.3 vom 2026-09-21](https://aktin.art-decor.pub/aktin-html-20260923T154812/)
48 Gruppen, 94 Elemente. Erzeugt 2026-11-02.

#### Szenario „Präklinische Notfalldokumentation“

Das Szenario beschreibt die Dokumentation von Einsätzen des Rettungsdienstes und des Notarztdienstes vor der Aufnahme in eine Klinik. Hintergrund, Entwicklung und die geplante Überführung in die AKTIN Akte stehen auf der Seite [Präklinische Notfalldokumentation](prehospital.md). Grundlage ist die Spezifikation **MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1**, Version 7.1.2 (7.1 R2) vom 21.09.2026. Seit der Version 7.0 werden das DIVI-Notfalleinsatzprotokoll und der Minimale Notfalldatensatz (MIND) in einer gemeinsamen Spezifikation mit gemeinsamer Versionsnummer geführt.

Beide sind Sichten auf denselben Gesamtdatensatz:

* Das **DIVI-Notfalleinsatzprotokoll** dient der vollständigen, patientenbezogenen Dokumentation eines Einsatzes durch Notärztinnen und Notärzte und das Rettungsfachpersonal.
* Der **MIND** beschreibt den pseudonymisierten Export für die externe Qualitätssicherung, für Kennzahlen und für Register.

Der Gesamtdatensatz umfasst 262 Datenelemente in 18 Gruppen. Drei Untergruppen fassen zusammengehörige Mehrfachangaben zusammen: Einzelne Medikamentengabe, Einzelne Infusionsgabe und Einzelner Gefäßzugang. Sie sind eine [Korrektur der Modellierung](prehospital.md#korrektur) gegenüber der Spezifikation. Davon gehören 96 Elemente zu beiden Sichten, 139 nur zum DIVI-Notfalleinsatzprotokoll und 27 nur zum MIND. Der Datensatz ist ein Expertenkonsens der Sektion Notfalldokumentation der Deutschen Interdisziplinären Vereinigung für Intensiv- und Notfallmedizin e.V. (DIVI). Die Mitglieder der Expertengruppe sind die Urheber, die Rechte am Datensatz liegen bei der Sektion Notfalldokumentation der DIVI.

In ART-DECOR ist der Datensatz im Projekt **DIVI-Notfalleinsatzprotokoll und MIND** (Präfix notap-) als **DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1** (2.16.840.1.113883.2.6.60.9.1.3) modelliert. Jedes Datenelement führt den Feldnamen aus der Spezifikation und die Zugehörigkeit zu den beiden Sichten: DM für beide, D nur für das DIVI-Notfalleinsatzprotokoll, M nur für den MIND. Weitere Angaben der Spezifikation halten fest, ob ein Feld Pflichtfeld ist, ob es einfach oder mehrfach vorkommt und welchen technischen Default der MIND-Export vorsieht. Die Lesesichten zeigen diese Angaben in der Karte jedes Elements.

Das ART-DECOR-Szenario **DIVI-Notfalleinsatzprotokoll und MIND** (2.16.840.1.113883.2.6.60.9.3.5, gültig ab 2026-11-02, Versions-Label 7.1, Status Entwurf) enthält die Transaktionsgruppe **Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.12) mit zwei Transaktionen:

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| [Erfassung Notfalleinsatzprotokoll](#notfalleinsatz) | 2.16.840.1.113883.2.6.60.9.4.13 | Erfassung des Gesamtdatensatzes im Primärsystem des Einsatzteams | Notärztin oder Notarzt, Rettungsfachpersonal | 262 Elemente |
| [MIND-Export](#mind-export) | 2.16.840.1.113883.2.6.60.9.4.14 | Pseudonymisierter Export für Qualitätssicherung und Register | Notärztin oder Notarzt und Rettungsfachpersonal (Sender), MIND-Register (Empfänger) | 123 Elemente |

**Wertelisten und Sonderwerte.** Die Wertelisten der Spezifikation sind als Code Systems und Value Sets abgebildet und in diesem Leitfaden unter [Terminologien](terminology.md) aufgeführt: 103 Wertelisten mit je einem Code System und einem Value Set sowie ein Code System mit den 280 Kapitel- und Feldnamen. 168 der 262 Datenelemente tragen eine Konzeptliste. Die Spezifikation verwendet Sonderwerte innerhalb des Wertebereichs, zum Beispiel -1 für „nicht gemessen“ oder 99 für „nicht beurteilbar“. Diese Sonderwerte sind in den Konzeptlisten als Ausnahmen gekennzeichnet. Das betrifft auch 26 Elemente, die im Regelfall eine Zahl oder eine Zeichenkette aufnehmen, etwa den systolischen Blutdruck oder den Gemeindeschlüssel des Einsatzortes.

**Stand dieses Releases.** Für das Szenario enthält der Leitfaden die beiden Lesesichten, die daraus abgeleiteten logischen Modelle, das [Questionnaire zur Erfassung](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md), die Terminologien und zwei ConceptMaps zur Medikation. Der MIND-Export in seinem bisherigen Format bleibt zunächst erhalten. Für die interoperable Weitergabe, zum Beispiel bei der Übergabe an die Notaufnahme, werden die erfassten Daten über ConceptMaps und eine Extraktion auf FHIR-Ressourcen abgebildet. Deren Profile bilden eine Synthese aus ISiK und den Anforderungen der Notfalldokumentation und werden mit den Profilen des Szenarios Notaufnahme gemeinsam genutzt. Die Zielprofile und die Extraktion für dieses Szenario sind in diesem Release noch nicht enthalten. Die Planung steht auf der Seite [Präklinische Notfalldokumentation](prehospital.md).

##### Erfassung Notfalleinsatzprotokoll

Die Transaktion **Erfassung Notfalleinsatzprotokoll** (2.16.840.1.113883.2.6.60.9.4.13) beschreibt die Erfassung von 261 der 262 Datenelemente im Primärsystem des Einsatzteams. Nicht enthalten ist das Feld „GCS-Summe“ (5224), das den Wert des Feldes „GCS“ (5208) doppelt führt und im ART-DECOR-Datensatz als abgekündigt gekennzeichnet ist, siehe [Korrektur der Modellierung](prehospital.md#korrektur). Sie ist die Grundlage für das Notfalleinsatzprotokoll und für die Übergabe an die weiterbehandelnde Einrichtung.

* Akteure: Notärztin oder Notarzt, Rettungsfachpersonal
* Kardinalitäten: Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *. Daraus ergeben sich 77 erforderliche und 185 optionale Elemente, 51 Elemente sind wiederholbar. Zwölf Mehrfachfelder der Spezifikation stehen in den drei wiederholbaren Untergruppen und kommen dort je Gruppe höchstens einmal vor.
* Bedingte Pflichtfelder: Bei 28 Elementen hängt die Pflicht laut Spezifikation von anderen Angaben ab, zum Beispiel vom Protokolltyp oder von der Einsatzart. Diese Elemente sind in der Transaktion optional, die Bedingung steht im Kommentar des Elements.
* Klinisch relevante Elemente: 200 der 261 Elemente sind in der Lesesicht als „klinisch“ markiert und tragen eine Priorität von 1 bis 5. Sie enthalten Angaben, die für die weitere Behandlung relevant sind, zum Beispiel Befunde, Diagnosen, Maßnahmen und Medikation. Diese Elemente werden schrittweise aus der QuestionnaireResponse in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“ überführt. Die übrigen 62 Elemente dienen der Einsatzorganisation, der Statistik und der Qualitätssicherung, zum Beispiel die Zeiten des Einsatzablaufs. In ART-DECOR führen die markierten Elemente die Eigenschaft `clinical` mit der Priorität als Wert, zum Beispiel `priority-1`. Kriterien, Zielressourcen und Planung stehen auf der Seite [Präklinische Notfalldokumentation](prehospital.md).
* Logisches Modell: [Erfassung Notfalleinsatzprotokoll 7.1](StructureDefinition-aktin-lm-erfassung-notfalleinsatzprotokoll.md)
* Darstellung in FHIR: Questionnaire [Erfassung Notfalleinsatzprotokoll](Questionnaire-aktin-qq-erfassung-notfalleinsatzprotokoll.md), abgeleitet aus dieser Transaktion

Erfassung Notfalleinsatzprotokoll

| | | | |
| :--- | :--- | :--- | :--- |
| Id | 2.16.840.1.113883.2.6.60.9.4.13 | Gültigkeit ab | 2026-11-02 |
| Status | Entwurf | Versions-Label | 7.1.2 |
| Akteure | Notarzt/Notärztin (stationär), Rettungsfachpersonal (stationär) | | |
| Quelle | ART-DECOR-Projekt „DIVI-Notfalleinsatzprotokoll und MIND“ (notap-), Datensatz „DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1“ (2.16.840.1.113883.2.6.60.9.1.3), 2026 / Version 7.1.2 | | |

Erfassung von 261 der 262 Datenelemente des Gesamtdatensatzes durch das Einsatzteam. Pflichtfelder laut Spezifikation haben die Mindestkardinalität 1, Mehrfachfelder die Höchstkardinalität *.

Informative Lesesicht, erzeugt aus dem ART-DECOR-Projekt. Maßgeblich ist die Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Kardinalität und Konformanz gelten für diese Transaktion. 200 der 261 Elemente sind als klinisch markiert: Sie sind für die weitere Behandlung relevant und Kandidaten für die Extraktion in FHIR-Ressourcen der AKTIN Akte „Notfalldokumentation“. Die Priorität 1 bis 5 gibt die Reihenfolge der Umsetzung an.

Datenelemente

Hauptgruppen

* [Strukturdaten](#ng-g-13-1)
* [Rettungstechnische Daten](#ng-g-13-2)
* [Zeiten Einsatzablauf](#ng-g-13-3)
* [Patientendaten](#ng-g-13-4)
* [Erste Messwerte und Befunde](#ng-g-13-5)
* [Erstbefunde Verlegung](#ng-g-13-6)
* [Einschätzung ärztliche Verlegungsbegleitung](#ng-g-13-7)
* [Diagnosen](#ng-g-13-8)
* [Verletzungen im Detail](#ng-g-13-9)
* [Scores](#ng-g-13-10)
* [Rettungsdienstliche Maßnahmen](#ng-g-13-11)
* [Medikamentöse Therapie](#ng-g-13-12)
* [Abschlussbefunde bei Transport](#ng-g-13-13)
* [Abschlussbefunde bei Transport und ambulanter Versorgung](#ng-g-13-14)
* [Zielklinik](#ng-g-13-15)
* [Einsatzbesonderheiten](#ng-g-13-16)
* [Reanimation](#ng-g-13-17)
* [Reanimation im Detail](#ng-g-13-18)

* 

Strukturdaten
1..1 Rerforderlicheinmal8 Elemente5001

Kapitel Strukturdaten

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Strukturdaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Strukturdaten | Strukturdaten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Protokolltyp (NA/RD)
1..1 RerforderlicheinmalKode5002

Typ des verwendeten Protokolls:

* NA für Notarztdokumentation
* RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen z.B. ProjektID, Rettungsmitteltyp, Einsatzart, Qualifikation Personal.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Protokolltyp |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | Dokument-Header |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Notarztprotokoll / Rettungsdienstprotokoll](ValueSet-aktin-vs-protokolltyp.md) | 2.16.840.1.113883.2.6.60.9.11.1 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notarztprotokoll | NA | Notarztprotokoll | [Notarztprotokoll / Rettungsdienstprotokoll](CodeSystem-aktin-cs-protokolltyp.md) |
| Rettungsdienstprotokoll | RD | Rettungsdienstprotokoll | [Notarztprotokoll / Rettungsdienstprotokoll](CodeSystem-aktin-cs-protokolltyp.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Protokolltyp | Protokolltyp (NA/RD) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Standort Rettungsmittel (AGS)
0..1 RoptionaleinmalIdentifikator5003

Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)

Amtlicher Gemeindeschlüssel des Rettungsmittel-Standorts.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Standortkennung |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / nicht bekannt](ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt.md) | 2.16.840.1.113883.2.6.60.9.11.2 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt.md) |
| nicht bekanntAusnahme | 99999999 | nicht bekannt | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Standortkennung | Standort Rettungsmittel (AGS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Projekt-ID
1..1 Rerforderlicheinmalklinisch · Priorität 1Identifikator5004

ProjektID

Standortspezifische Nummer, die von einer zentralen Stelle vergeben und verwaltet wird. Standortverantwortliche sind aufgefordert, sich dort um eine ID-Zuteilung zu bemühen.

Einmalig in Stammdaten einzupflegen.

Kommentar

Prüfung auf Plausibilität, z.B. Leitstelle, Einsatzart, Rettungsmitteltyp, Protokolltyp.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ProjektID |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Strukturdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ProjektID | Projekt-ID | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Heimatleitstelle
1..1 RerforderlicheinmalZeichenkette5005

Landkreiskennung der Heimatleitstelle (z.B. S für Stuttgart, OG für Offenburg)

Für einen Standort immer konstant und sollte automatisiert beim Export zugeordnet werden.

Einmalig in Stammdaten einzupflegen.

Kommentar

Prüfung auf Plausibilität, z.B. ProjektID und Leitstelle.

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Leitstelle |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Leitstelle | Heimatleitstelle | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dokumentationssoftware und Version
0..1 RoptionaleinmalZeichenkette5006

Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version

Identifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.

Kommentar

Pflichtfeld in BW

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Softwarekennung |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Strukturdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA+RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Softwarekennung | Dokumentationssoftware und Version | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatznummer
0..1 RoptionaleinmalIdentifikator5007

Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50

Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Einsatzes.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzNr |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzNr | Einsatznummer | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Patientennummer
0..1 RoptionaleinmalIdentifikator5008

Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50

Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des Patienten.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PatNr |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PatNr | Patientennummer | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Auftragsnummer
0..1 RoptionaleinmalIdentifikator5009

Text, je nach Zuordnung des Rettungsmittels zu Leitstelle/Standort bzw. nach Projekt festzulegen; Zeichenlimit: 50

Je nach Bundesland / Rettungszweckverband festgelegtes eineindeutiges Kennzeichen des RD-Auftrages.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AuftrNr |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AuftrNr | Auftragsnummer | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Rettungstechnische Daten
1..1 Rerforderlicheinmal26 Elemente5010

Kapitel Rettungstechnische Daten

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RettungstechnischeDaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RettungstechnischeDaten | Rettungstechnische Daten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Primärschlüssel (Auftragsnummer Leitstelle)
1..1 RerforderlicheinmalIdentifikator5011

eindeutiger Primärschlüssel für alle Fälle pro Jahr; Zeichenlimit 20

Innerhalb eines Leitstellenbereiches darf in einem Kalenderjahr kein Primärschlüssel mehrfach vergeben werden.

Es ist unbedingt darauf zu achten, dass im NA-Protokoll die NA-Auftragsnummer und im RD-Protokoll die RD- Auftragsnummer verwendet wird!

Bei mehreren Patienten in einem Einsatz, soll von der "Heimatleitstelle" für jeden Patienten eine separate Auftragsnummer zugeteilt werden. Diese ist ggf. anzufordern. Dort wo dies leitstellen-/abrechnungsseitig nicht möglich ist, soll der Primärschlüssel im jeweiligen Datensatz durch ein eindeutiges Suffix gekennzeichnet werden (bspw.

Auftragsnummer der Leitstelle ergänzt mit -01 bis -99 oder mit -A bis -Z)

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Primaerschluessel |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | RettungstechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Primaerschluessel | Primärschlüssel (Auftragsnummer Leitstelle) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzart
1..1 RerforderlicheinmalKode5012

Art des RD-Einsatzes/Notarzteinsatzes Für die Auswahl des zutreffenden Codes ist der Status zum Zeitpunkt der Alarmierung des dokumentierenden Rettungsmittels durch die Leitstelle maßgeblich.

(d.h. in einem NA-Protokoll dürfen unter EinsatzArt nur Ausprägungen mit dem Inhalt "mit (physisch anwesendem) NA" dokumentiert werden, auch wenn der NA nachgefordert wurde und die primäre Alarmierung des RTW ohne NA erfolgte.

Im RD-Protokoll dürfen - sofern bei Alarmierung des RTW (noch) keine Alarmierung eines NA/TNA erfolgt ist - unter EinsatzArt nur Ausprägungen mit dem Inhalt "ohne NA" dokumentiert werden, auch wenn es später zu einer NA- Nachforderung kam.)

Einsatzarten "mit (physisch anwesendem) NA" (01, 03, 05, 07) bzw. "mit...TNA" (02, 03, 06, 07) sind immer dann auszuwählen, wenn bis zum Zeitpunkt der Alarmierung des dokumentierenden RM ein NA oder ein TNA ebenfalls alarmiert wurden.

Dienstfahrt und Pause sind organisatorische Einsatzarten, die in keinem Bezug zu einem beabsichtigten oder tatsächlichen Patientenkontakt stehen (beispielsweise Fahrt in die Kfz-Werkstatt). Ein Materialtransport, für den ein Patientenbezug hergestellt werden kann (z.B. Transport eines Inkubators durch einen RTW zu einem anderen Einsatz)

ist nicht mit Dienstfahrt zu kodieren.

Wenn ein RTW von der Leitstelle einen Krankentransportauftrag erhalten hat, ist als EinsatzArt Krankentransport auszuwählen.

Codes 09-12 nicht im DIVI Protokoll abgebildet

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Wenn Protokolltyp NA, dann ist EinsatzArt GLEICH (04 ODER 08 ODER 10) unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzArt |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Einsatzart](ValueSet-aktin-vs-einsatzart.md) | 2.16.840.1.113883.2.6.60.9.11.3 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA | 01 | Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz nur mit TNA | 02 | Notfallrettung - Primäreinsatz nur mit TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA | 03 | Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz ohne NA | 04 | Notfallrettung - Primäreinsatz ohne NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung nur mit (physisch anwesendem) NA | 05 | Notfallrettung - Verlegung nur mit (physisch anwesendem) NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung nur mit TNA | 06 | Notfallrettung - Verlegung nur mit TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA | 07 | Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung ohne NA | 08 | Notfallrettung - Verlegung ohne NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Intensivtransport | 09 | Intensivtransport | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Krankentransport | 10 | Krankentransport | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Dienstfahrt | 11 | Dienstfahrt | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Pause | 12 | Pause | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzArt | Einsatzart | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Gemeindeschlüssel Einsatzort
0..1 RoptionaleinmalIdentifikator5013

Amtlicher Gemeindeschlüssel des Einsatzortes

Quelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Gemeindeschluessel |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](ValueSet-aktin-vs-amtlicher-gemeindeschluessel-des-einsatzortes.md) | 2.16.840.1.113883.2.6.60.9.11.4 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |
| Einsatzort im AuslandAusnahme | 99999998 | Einsatzort im Ausland | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |
| nicht bekanntAusnahme | 99999999 | nicht bekannt | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Gemeindeschluessel | Gemeindeschlüssel Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Postleitzahl Einsatzort
0..1 RoptionaleinmalZeichenkette5014

Postleitzahl des Einsatzortes

PLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Postleitzahl |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / nicht bekannt](ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt-2.md) | 2.16.840.1.113883.2.6.60.9.11.5 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt-2.md) |
| nicht bekanntAusnahme | 99999 | nicht bekannt | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Postleitzahl | Postleitzahl Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geokoordinaten Einsatzort
0..1 RoptionaleinmalZeichenkette5015

Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]

Die Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.

Format: 99.999999,99.999999

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GeoEinsatzort |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GeoEinsatzort | Geokoordinaten Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Art des Einsatzortes
0..1 RoptionaleinmalKode5016

Beschreibung des Einsatzortes.

Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzortTyp |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beschreibung des Einsatzortes](ValueSet-aktin-vs-beschreibung-des-einsatzortes.md) | 2.16.840.1.113883.2.6.60.9.11.6 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Wohnung | 01 | Wohnung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Pflegeeinrichtung | 02 | Pflegeeinrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Arbeitsplatz | 03 | Arbeitsplatz | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Arztpraxis | 04 | Arztpraxis | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Straße | 05 | Straße | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| öffentlicher Raum | 06 | öffentlicher Raum | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Krankenhaus | 07 | Krankenhaus | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Massenveranstaltung | 08 | Massenveranstaltung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Bildungseinrichtung | 09 | Bildungseinrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Sportstätte | 10 | Sportstätte | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Geburtshaus/-einrichtung | 11 | Geburtshaus/-einrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| unwegsames Gelände | 12 | unwegsames Gelände | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Sonstige | 98 | Sonstige | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzortTyp | Art des Einsatzortes | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Transportierendes Rettungsmittel
0..1 RoptionaleinmalKode5017

Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)

durchgeführt?

"Transport durch NAW" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)

Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

* Bei Auswahl 01 wird KeinTranspMitPat zum Pflichtfeld
* Bei Auswahl 02 wird KeinTranspOhnePat zum Pflichtfeld Pflicht wenn: EinsatzArt NICHT (11 ODER 12) Wenn EinsatzArt GLEICH (11 ODER 12), sind sämtliche Inhalte in RDTransport außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RDTransport |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Rettungsdienstlicher Transport](ValueSet-aktin-vs-rettungsdienstlicher-transport.md) | 2.16.840.1.113883.2.6.60.9.11.7 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Patiententransport, trotz Patientenkontakt | 01 | kein Patiententransport, trotz Patientenkontakt | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| kein Patiententransport, da kein Patientenkontakt | 02 | kein Patiententransport, da kein Patientenkontakt | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch RTW | 03 | Transport durch RTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch NAW | 04 | Transport durch NAW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch RTH / ITH | 05 | Transport durch RTH / ITH | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch KTW | 06 | Transport durch KTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch N-KTW | 07 | Transport durch N-KTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch S-RTW | 08 | Transport durch S-RTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch ITW | 09 | Transport durch ITW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch sonstige Rettungsmittel | 98 | Transport durch sonstige Rettungsmittel | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RDTransport | Transportierendes Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ärztliche Transportbegleitung
0..* RoptionalwiederholbarKode5018

Ärztliche Begleitung

Wurde der Transport ärztlich begleitet? Wenn ja, von wem?

Pflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

Kombinationen mit 00 sind unzulässig

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AerztlBegleit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ärztliche Transportbegleitung](ValueSet-aktin-vs-aerztliche-transportbegleitung.md) | 2.16.840.1.113883.2.6.60.9.11.8 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine | 00 | keine | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch NA bodengebunden | 01 | Begleitung durch NA bodengebunden | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch NA RTH | 02 | Begleitung durch NA RTH | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch Telenotarzt | 03 | Begleitung durch Telenotarzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch Krankenhaus-Arzt | 04 | Begleitung durch Krankenhaus-Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch niedergelassenen Arzt | 05 | Begleitung durch niedergelassenen Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch sonstigen Arzt | 98 | Begleitung durch sonstigen Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AerztlBegleit | Ärztliche Transportbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Notarzt nachgefordert
0..1 RoptionaleinmalKode5019

Physisch anwesender Notarzt wurde nachgefordert

Betrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).

NA: Wurden Sie nachgefordert?

RD: Haben Sie einen Notarzt nachgefordert?

Falls unbekannt: "nein" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Wenn Protokolltyp GLEICH RD UND EinsatzArt GLEICH (01 ODER 03 ODER 05 ODER 07), dann ist NotarztNachgefordert = 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NotarztNachgefordert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NotarztNachgefordert | Notarzt nachgefordert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Telenotarzt nachgefordert
0..1 RoptionaleinmalKode5020

Tele-Notarzt wurde nachgefordert

Betrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).

NA/RD: Haben Sie einen TNA nachgefordert?

Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Wenn Protokolltyp GLEICH RD UND EinsatzArt GLEICH (02 ODER 03 ODER 06 ODER 07), dann ist TNANachgefordert = 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TNANachgefordert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TNANachgefordert | Telenotarzt nachgefordert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kein Transport trotz Patientenkontakt
0..1 RoptionaleinmalKode5021

Grund für Einsatz ohne Transport trotz Patientenkontakt

Pflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)

02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)

Der Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!

Sobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.

Erfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.

Wenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.

Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH 01 Wenn RDTransport NICHT 01, sind sämtliche Inhalte in KeinTranspMitPat außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KeinTranspMitPat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | PatientenTransport |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Grund für Einsatz ohne Transport trotz Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) | 2.16.840.1.113883.2.6.60.9.11.10 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ambulante Versorgung, keine Klinikbehandlung notwendig | 01 | ambulante Versorgung, keine Klinikbehandlung notwendig | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| primäre Todesfeststellung (ohne CPR durch das dokumentierende RM) | 02 | primäre Todesfeststellung (ohne CPR durch das dokumentierende RM) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patient im Einsatzverlauf verstorben | 03 | Patient im Einsatzverlauf verstorben | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patient lehnt Transport ab | 04 | Patient lehnt Transport ab | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Hilfeleistung | 05 | Hilfeleistung | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| an ambulanten Sektor verwiesen (ÄBD, Hausarzt etc.) | 06 | an ambulanten Sektor verwiesen (ÄBD, Hausarzt etc.) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patientenübergabe an Polizei | 07 | Patientenübergabe an Polizei | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Unterstützung eines anderen Rettungsmittels | 08 | Unterstützung eines anderen Rettungsmittels | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| First Responder | 09 | First Responder | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Einsatzabbruch aus Wettergründen | 10 | Einsatzabbruch aus Wettergründen | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | 11 | Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Rettungsmittel für Transport nicht geeignet | 12 | Rettungsmittel für Transport nicht geeignet | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Transport durch Dritte (z.B. Angehörige, Taxi) | 13 | Transport durch Dritte (z.B. Angehörige, Taxi) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| sonstige | 98 | sonstige | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KeinTranspMitPat | Kein Transport trotz Patientenkontakt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kein Transport ohne Patientenkontakt
0..1 RoptionaleinmalKode5022

Grund für Einsatz ohne Transport, da kein Patientenkontakt

Pflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)

Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH 02 Wenn RDTransport NICHT 02, sind sämtliche Inhalte in KeinTranspOhnePat außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KeinTranspOhnePat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf + EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Grund für Einsatz ohne Transport, da kein Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) | 2.16.840.1.113883.2.6.60.9.11.11 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Von Leitstelle abbestellt / Abbruch vor Erreichen des Notfallorts | 01 | Von Leitstelle abbestellt / Abbruch vor Erreichen des Notfallorts | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Kein Patient vorgefunden oder Patient bereits abtransportiert | 02 | Kein Patient vorgefunden oder Patient bereits abtransportiert | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| (Vorsorgliche) Bereitstellung | 03 | (Vorsorgliche) Bereitstellung | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Gebietsabdeckung | 04 | Gebietsabdeckung | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Personaltransport (Notarztzubringer/LNA, OrgL,…) | 05 | Personaltransport (Notarztzubringer/LNA, OrgL,…) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Materialtransport (Blut, spez. Devices,…) | 06 | Materialtransport (Blut, spez. Devices,…) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Einsatzabbruch aus Wettergründen | 07 | Einsatzabbruch aus Wettergründen | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | 08 | Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| sonstige | 98 | sonstige | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KeinTranspOhnePat | Kein Transport ohne Patientenkontakt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dokumentierendes Rettungsmittel
1..1 RerforderlicheinmalKode5023

Rettungsmitteltyp des dokumentierenden Rettungsmittels

Codierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.

Kommentar

Wenn Protokolltyp NA dann sind DokRM GLEICH (02 ODER 03 ODER 10 ODER 11 ODER 12 ODER 15 ODER 17 ODER 18 ODER 20) unzulässig Wenn Protokolltyp RD dann sind DokRM GLEICH (01 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 13 ODER 14 ODER 16 ODER 19) unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DokRM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Typ des dokumentierenden Rettungsmittels](ValueSet-aktin-vs-typ-des-dokumentierenden-rettungsmittels.md) | 2.16.840.1.113883.2.6.60.9.11.12 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| NEF | 01 | NEF | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| RTW | 02 | RTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| KTW | 03 | KTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| NAW | 04 | NAW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| RTH | 05 | RTH | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| ITH | 06 | ITH | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| ITW | 07 | ITW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Langstreckenflugzeug | 08 | Langstreckenflugzeug | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Ambulanzflugzeug | 09 | Ambulanzflugzeug | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| First Responder | 10 | First Responder | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Bergrettung | 11 | Bergrettung | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Wasserrettung | 12 | Wasserrettung | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Selbstfahrender NA | 13 | Selbstfahrender NA | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Telenotarzt | 14 | Telenotarzt | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Single Responder (Gemeinde-NotSan, REF, AEF,...) | 15 | Single Responder (Gemeinde-NotSan, REF, AEF,...) | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| LNA | 16 | LNA | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| OrgL | 17 | OrgL | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| N-KTW | 18 | N-KTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| MIC | 19 | MIC | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| S-RTW (Schwerlast) | 20 | S-RTW (Schwerlast) | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Sonstige | 98 | Sonstige | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DokRM | Dokumentierendes Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beteiligte Rettungsmittel
0..* RoptionalwiederholbarKode5024

Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s

Codierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeteilRM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Typen der am Einsatz beteiligten Rettungsmittel](ValueSet-aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) | 2.16.840.1.113883.2.6.60.9.11.13 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| NEF | 01 | NEF | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| RTW | 02 | RTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| KTW | 03 | KTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| NAW | 04 | NAW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| RTH | 05 | RTH | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| ITH | 06 | ITH | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| ITW | 07 | ITW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Langstreckenflugzeug | 08 | Langstreckenflugzeug | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Ambulanzflugzeug | 09 | Ambulanzflugzeug | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| First Responder | 10 | First Responder | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Bergrettung | 11 | Bergrettung | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Wasserrettung | 12 | Wasserrettung | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Selbstfahrender NA | 13 | Selbstfahrender NA | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Telenotarzt | 14 | Telenotarzt | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Single Responder (Gemeinde-NotSan, REF, AEF,...) | 15 | Single Responder (Gemeinde-NotSan, REF, AEF,...) | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| LNA | 16 | LNA | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| OrgL | 17 | OrgL | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| N-KTW | 18 | N-KTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| MIC | 19 | MIC | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| S-RTW (Schwerlast) | 20 | S-RTW (Schwerlast) | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Ersthelfer-App | 21 | Ersthelfer-App | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Sonstige | 98 | Sonstige | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeteilRM | Beteiligte Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ärztliche Qualifikation
0..* RoptionalwiederholbarKode5025

Fachrichtung/Qualifikation des Notarztes/Transportarztes

Pflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AerztlQualifikation |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Notärztl./Transportärztl.Fachgebiet/Qualifikation](ValueSet-aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) | 2.16.840.1.113883.2.6.60.9.11.14 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Innere | 01 | Innere | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Chirurgie | 02 | Chirurgie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Anästhesie | 03 | Anästhesie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Pädiatrie | 04 | Pädiatrie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Allgemeinmedizin | 05 | Allgemeinmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Neurologie | 06 | Neurologie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Notfallmedizin | 07 | Zusatzbezeichnung Notfallmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Intensivmedizin | 08 | Zusatzbezeichnung Intensivmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Klinische Akut- und Notfallmedizin | 09 | Zusatzbezeichnung Klinische Akut- und Notfallmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Ärztin/Arzt in Weiterbildung | 10 | Ärztin/Arzt in Weiterbildung | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Fachärztin/-arzt | 11 | Fachärztin/-arzt | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Andere Fachrichtung | 98 | Andere Fachrichtung | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AerztlQualifikation | Ärztliche Qualifikation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Qualifikation Personal
0..1 RoptionaleinmalKode5026

Status des Personals

Qualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.

Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | StatusPersonal |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Status des Personals](ValueSet-aktin-vs-status-des-personals.md) | 2.16.840.1.113883.2.6.60.9.11.15 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Ärztin/Arzt | 01 | Ärztin/Arzt | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Notfallsanitäter/in | 02 | Notfallsanitäter/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Rettungsassistent/in | 03 | Rettungsassistent/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Rettungssanitäter/in | 04 | Rettungssanitäter/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Intensivpflegepersonal | 05 | Intensivpflegepersonal | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Sonstige | 98 | Sonstige | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| StatusPersonal | Qualifikation Personal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzort (Ort)
0..1 RoptionaleinmalZeichenkette5027

Text, Zeichenlimit 50

Bei Einsätzen in Ortschaften Ortsname, sonst Bezeichnung der Straße (7.B. BAB98, B16) oder Name der Gemarkung (z.B. Chiemsee)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzOrtName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzOrtName | Einsatzort (Ort) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzort (Straße)
0..1 RoptionaleinmalZeichenkette5028

Text, Zeichenlimit 100

Bei Einsätzen in Ortschaften Straßenname, sonst Wegekilometer der Straße (z.B. Streckenkilometer 122) oder andere nähere Bezeichnung (z.B. Ostufer)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzStrasseName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzStrasseName | Einsatzort (Straße) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kollaps beobachtet
0..1 Roptionaleinmalklinisch · Priorität 2Kode5029

Ja, wenn der Moment des Kollapses / der Synkope / des akuten Ereignisses von Umstehnden beobachtet wurde. Nicht ausgefüllt wird wie nein behandelt

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KollapsBeobachtet |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KollapsBeobachtet | Kollaps beobachtet | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Notarzt vor Rettungsdienst eingetroffen
0..1 RoptionaleinmalKode5030

J/N, wenn Notarzt und Rettungsdienst zu getrennten Zeitpunkten am Einsatzort angekommen sind. Nicht ausgefüllt wird gewertet, wie unbekannt gewertet.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnkunftVorRettungsdienst |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnkunftVorRettungsdienst | Notarzt vor Rettungsdienst eingetroffen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Name Notärztin oder Notarzt
0..1 RoptionaleinmalZeichenkette5031

Text, Zeichenlimit 100

Klartext Name des Notarztes, ggf. mit Vornamen und Titel

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NotarztName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NotarztName | Name Notärztin oder Notarzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Name Assistenz
0..1 RoptionaleinmalZeichenkette5032

Text, Zeichenlimit 100

Klartext Name des höchstqualifizierten Assistenten, ggf. mit Vornamen und Berufsbezeichnung

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AssistenzName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AssistenzName | Name Assistenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Weitere Teammitglieder
0..* RoptionalwiederholbarZeichenkette5033

Text, Zeichenlimit 100

Ggf. weitere Teammitglieder erfassen, durch Kommata getrennt

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TeamName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TeamName | Weitere Teammitglieder | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Funkrufname Fahrzeug
0..* RoptionalwiederholbarZeichenkette5034

Text, Zeichenlimit 50

Rufname des Fahrzeugs, dessen Einsatz hier dokumentiert wird. Steigt der dokumentierende Notarzt um, so werden hier beide Rufnamen angegeben.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RufnameFahrzeug |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RufnameFahrzeug | Funkrufname Fahrzeug | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Grund Fehleinsatz
0..1 RoptionaleinmalKode5035

Gründe, warum im gegebenen Fall kein Patient behandelt werden konnte bzw. warum ein anders gearteter Einsatz (Geräte-Zubringer etc.) nicht erfolgreich abgeschlossen werden konnte

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | FehleinsatzGrund |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Fehleinsatz](ValueSet-aktin-vs-fehleinsatz.md) | 2.16.840.1.113883.2.6.60.9.11.16 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein FehleinsatzAusnahme | -1 | kein Fehleinsatz | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| kein Patient | 01 | kein Patient | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| Pat. bereits abtransportiert | 02 | Pat. bereits abtransportiert | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| abbestellt | 03 | abbestellt | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| böswillige Alarmierung | 04 | böswillige Alarmierung | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| Einsatzabbruch technisch | 05 | Einsatzabbruch technisch | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| Einsatzabbruch Wetter | 06 | Einsatzabbruch Wetter | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |
| Einsatzabbruch Sonstige | 99 | Einsatzabbruch Sonstige | [Fehleinsatz](CodeSystem-aktin-cs-fehleinsatz.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FehleinsatzGrund | Grund Fehleinsatz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dokumentierende Person
0..1 RoptionaleinmalZeichenkette5036

Text, Zeichenlimit 100

Vorname, Name + ggf. Titel und Funktion des Dokumentierenden/Dokumentationsverantwortlichen, ggf. auch siehe NotarztName oder siehe AssistenzName

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Dokumentierend |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Bemerkungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Dokumentierend | Dokumentierende Person | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Zeiten Einsatzablauf
1..1 Rerforderlicheinmal13 Elemente5037

Kapitel Zeiten Einsatzablauf

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitenEinsatzablauf |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitenEinsatzablauf | Zeiten Einsatzablauf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einsatzdatum
1..1 RerforderlicheinmalDatum5038

Einsatzdatum

Einsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.

Datentyp:
Datum

Eigenschaften:

| |
| :--- |
| Tag, Monat und Jahr |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Einsatzdatum |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Einsatzdatum | Einsatzdatum | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Symptombeginn länger als 24 h
0..1 Roptionaleinmalklinisch · Priorität 1Kode5039

Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?

Pflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

Pflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND EinsatzArt GLEICH (01 ODER 03)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND EinsatzArt GLEICH (02 ODER 04)

UND NotarztNachgefordert GLEICH 02 UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SymptombeginnVor24h |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [unbekannt / Ja / Nein](ValueSet-aktin-vs-unbekannt-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.17 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| unbekanntAusnahme | 00 | unbekannt | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Ja | 01 | Ja | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Nein | 02 | Nein | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SymptombeginnVor24h | Symptombeginn länger als 24 h | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt Symptombeginn
0..1 Roptionaleinmalklinisch · Priorität 1Datum/Zeit5040

Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn

Wenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.

Kommentar

Pflicht wenn:

SymptombeginnVor24h GLEICH 02 UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Symptombeginn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Symptombeginn | Zeitpunkt Symptombeginn | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Symptombeginn gesichert oder geschätzt
0..1 Roptionaleinmalklinisch · Priorität 1Kode5041

Ist der Symptombeginn gesichert oder geschätzt?

Gibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?

Pflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.

Kommentar

Pflicht wenn:

SymptombeginnVor24h GLEICH 02 UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SymptombeginnGesichert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Symptombeginn gesichert / Symptombeginn geschätzt](ValueSet-aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) | 2.16.840.1.113883.2.6.60.9.11.18 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Symptombeginn gesichert | 01 | Symptombeginn gesichert | [Symptombeginn gesichert / Symptombeginn geschätzt](CodeSystem-aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) |
| Symptombeginn geschätzt | 02 | Symptombeginn geschätzt | [Symptombeginn gesichert / Symptombeginn geschätzt](CodeSystem-aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SymptombeginnGesichert | Symptombeginn gesichert oder geschätzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eingang Notruf
0..1 RoptionaleinmalDatum/Zeit5042

Zeitpunkt Eingang Notfallmeldung in LST

Definition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitNotfallmeldung |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitNotfallmeldung | Eingang Notruf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Alarmierung
0..1 RoptionaleinmalDatum/Zeit5043

Zeitpunkt Alarm/Auftragsvergabe

Definition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAlarm |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAlarm | Alarmierung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ausrücken (Status 3)
0..1 RoptionaleinmalDatum/Zeit5044

Zeitpunkt Abfahrt/Abflug Standort; Status 3

Definition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAusruecken |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ZeitenEinsatzablauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAusruecken | Ausrücken (Status 3) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft Einsatzort (Status 4)
0..1 RoptionaleinmalDatum/Zeit5045

Zeitpunkt Ankunft Einsatzort; Status 4

Definition: Ankunft des dokumentierenden RM am Einsatzort.

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAnkunftEinsatzort |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAnkunftEinsatzort | Ankunft Einsatzort (Status 4) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft beim Patienten
0..1 RoptionaleinmalDatum/Zeit5046

Zeitpunkt Ankunft Patient

Definition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND NICHT (EinsatzArt GLEICH 10 ODER KeinTranspMitPat GLEICH [05 ODER 08])

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAnkunftPatientPatientenkontakt |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAnkunftPatientPatientenkontakt | Ankunft beim Patienten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Transportbeginn (Status 7)
0..1 RoptionaleinmalDatum/Zeit5047

Zeitpunkt Transportbeginn; Status 7

Definition: Beginn des Patiententransportes.

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitTransportbeginn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitTransportbeginn | Transportbeginn (Status 7) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft Transportziel (Status 8)
0..1 RoptionaleinmalDatum/Zeit5048

Zeitpunkt Eintreffen Transportziel; Status 8

Definition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitEintreffenTransportziel |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitEintreffenTransportziel | Ankunft Transportziel (Status 8) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Patientenübergabe
0..1 RoptionaleinmalDatum/Zeit5049

Übergabe des Patienten an Weiterbehandler

Definition: Übergabe an Personal der Zielklinik/Praxis oder Übergabe an anderes Rettungsmittel (Übergang der Verantwortung für den Patienten).

Bei Einsätzen ohne Patiententransport optional als Abschluss der Behandlung.

Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat (Übergabezeitpunkt an Klinik bzw. an anderes transportierendes RM, wenn dokumentierender NA den Transport nicht begleitet)

Pflicht für RD-Protokolle, wenn ein Patiententransport durch das dokumentierende RM stattgefunden hat und keine notärztliche Begleitung erfolgt bzw. die Begleitung ausschließlich durch einen TNA durchgeführt wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitUebergabePatient |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitUebergabePatient | Patientenübergabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzende
1..1 RerforderlicheinmalDatum/Zeit5050

Zeitpunkt Einsatzende

Definition: Einsatz ist abgeschlossen (inkl. aller mit dem Einsatz zusammenhängenden Arbeiten wie z.B.

Desinfektionstätigkeiten und Dokumentation).

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitEinsatzende |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitEinsatzende | Einsatzende | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Patientendaten
1..1 Rerforderlicheinmal22 Elemente5051

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich beim dokumentierenden Rettungsmittel um einen Krankentransport, eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND NICHT (EinsatzArt GLEICH 10 ODER KeinTranspMitPat GLEICH [05 ODER 08])

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Patientendaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Patientendaten | Patientendaten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Alter
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5052

Alter des Patienten

Spezifische Dokumentation für Kinder unter einem Monat (siehe Codes)

Angabe in vollendeten Jahren und Lebensmonaten (Bezugspunkt ist die Eintreffzeit).

Ab dem 29. Lebenstag gilt der erste Lebensmonat als vollendet. In diesem Fall ist der Wert 000:01 zu übermitteln Wenn das Alter nicht bekannt ist, soll es geschätzt werden. Auch in seltenen Fällen, wenn die Schätzung des Alters schwierig ist, soll trotzdem eine grobe Vermutung dokumentiert werden

* Wertebereich: 000:01 bis 125:00 (Jahre:Monate)

Exportformat MIND: JJJ:MM (Jahre:Monate), Wertebereich 000:01 bis 125:00; 999:00 = Neugeboren (Geburt bis 28. Tag).

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist 222:00 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 125 | a |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Alter |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 222:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Alter | Alter | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Alter gesichert oder geschätzt
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5053

Ist das Alter gesichert oder geschätzt?

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ValiditaetAlter |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [gesichert / geschätzt](ValueSet-aktin-vs-gesichert-geschaetzt.md) | 2.16.840.1.113883.2.6.60.9.11.19 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| gesichert | 01 | gesichert | [gesichert / geschätzt](CodeSystem-aktin-cs-gesichert-geschaetzt.md) |
| geschätzt | 02 | geschätzt | [gesichert / geschätzt](CodeSystem-aktin-cs-gesichert-geschaetzt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ValiditaetAlter | Alter gesichert oder geschätzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geschlecht
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5054

Geschlecht des Patienten

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Geschlecht |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Geschlecht des Patienten](ValueSet-aktin-vs-geschlecht-des-patienten.md) | 2.16.840.1.113883.2.6.60.9.11.20 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| männlich | 01 | männlich | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| weiblich | 02 | weiblich | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| divers | 03 | divers | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Geschlecht | Geschlecht | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Nachname
0..1 Roptionaleinmalklinisch · Priorität 1Zeichenkette5055

Text, Zeichenlimit 50

Name des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PatName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PatName | Nachname | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pseudonym verwendet
0..1 Roptionaleinmalklinisch · Priorität 3Kode5056

Ja, wenn Patientenname nicht bekannt und ein Pseudonym (ggf. Zählnummer bei MANV) gewählt wurde.

Keine Angabe wird wie Nein gewertet, sofern ein Name eingetragen ist

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PatPseudonym |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PatPseudonym | Pseudonym verwendet | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vorname
0..1 Roptionaleinmalklinisch · Priorität 1Zeichenkette5057

Text, Zeichenlimit 50

Vorname des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PatVorname |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PatVorname | Vorname | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geburtsdatum
0..1 Roptionaleinmalklinisch · Priorität 1Datum5058

Datum, Format: TT/MM/JJJJ (10 Zeichen)

Geburtsdatum des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum

Eigenschaften:

| |
| :--- |
| Tag, Monat und Jahr |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PatGebDat |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PatGebDat | Geburtsdatum | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geburtsdatum geschätzt
0..1 Roptionaleinmalklinisch · Priorität 3Kode5059

Ja, wenn Geburtsdatum geschätzt wurde. Keine Angabe wird wie Nein gewertet, sofern ein Geburtsdatum eingetragen ist

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GebDatGeschaetzt |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GebDatGeschaetzt | Geburtsdatum geschätzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Wohnadresse Straße
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5060

Text, Zeichenlimit 100

Strasse des Wohnorts des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 100 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Strasse |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Strasse | Wohnadresse Straße | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Wohnadresse Postleitzahl
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5061

Text, Zeichenlimit 10

Postleitzahl des Wohnorts des Patienten Text weil Zahl die Länderkennung (z.B. D-) bei länderübergreifenden Einsätzen nicht erlauben würde

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 10 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Plz |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Plz | Wohnadresse Postleitzahl | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Wohnadresse Ort
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5062

Text, Zeichenlimit 50

Ort des Wohnorts des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Ort |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Ort | Wohnadresse Ort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Krankenkasse
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5063

Text, Zeichenlimit 50

Krankenkasse des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Kasse |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Kasse | Krankenkasse | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kassennummer
0..1 Roptionaleinmalklinisch · Priorität 2Identifikator5064

Text, Zeichenlimit 50

Krankenkassen-Nummer der Krankenkasse des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KasseNr |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KasseNr | Kassennummer | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Versichertennummer
0..1 Roptionaleinmalklinisch · Priorität 2Identifikator5065

Text, Zeichenlimit 50

Versicherungs-Nummer des Patienten

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VersNr |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VersNr | Versichertennummer | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Notfallgeschehen und Anamnese
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5066

Text, Zeichenlimit 2000

Anamnese, klinische Untersuchung und weitere relevante Angaben zum Einsatz, sofern diese im Protokoll nicht an anderer Stelle erfasst werden können (Beispiel: Anwesenheit von aggressiven Angehörigen, Behinderung durch Schaulustige etc.)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 2000 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Notfallgeschehen |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Notfallgeschehen | Notfallgeschehen und Anamnese | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

BMI unter 40
0..1 Roptionaleinmalklinisch · Priorität 4Kode5067

Ja, wenn geschätzter Body-Mass-Index kleiner als 40 ist. Nein, wenn geschätzter Body-Mass-Index gleich oder größer als 40 ist.

Keine Angabe wird nicht gewertet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BMIunter40 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BMIunter40 | BMI unter 40 | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Versorgungssituation vor dem Notfall
0..1 Roptionaleinmalklinisch · Priorität 3Kode5068

Angaben zur Versorgungssituation des Patienten vor dem Einsatzereignis

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Versorgungssituation |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Versorgungssituation](ValueSet-aktin-vs-versorgungssituation.md) | 2.16.840.1.113883.2.6.60.9.11.21 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht bekanntAusnahme | -1 | nicht bekannt | [Versorgungssituation](CodeSystem-aktin-cs-versorgungssituation.md) |
| unabhängig | 01 | unabhängig | [Versorgungssituation](CodeSystem-aktin-cs-versorgungssituation.md) |
| Pflege zuhause | 02 | Pflege zuhause | [Versorgungssituation](CodeSystem-aktin-cs-versorgungssituation.md) |
| Pflege in Institution | 03 | Pflege in Institution | [Versorgungssituation](CodeSystem-aktin-cs-versorgungssituation.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Versorgungssituation | Versorgungssituation vor dem Notfall | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Antikoagulation vor dem Notfall
0..1 Roptionaleinmalklinisch · Priorität 2Kode5069

Angaben zur Einnahme von Antikoagulantien durch den Patienten vor dem Einsatzereignis

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AntikoagulanzienVorEreignis |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Antikoagulanzien vor dem Notfallereignis](ValueSet-aktin-vs-antikoagulanzien-vor-dem-notfallereignis.md) | 2.16.840.1.113883.2.6.60.9.11.22 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht bekanntAusnahme | -1 | nicht bekannt | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| TZ-Aggregationshemmer | 01 | TZ-Aggregationshemmer | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| Vit.K Antagonist | 02 | Vit.K Antagonist | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| Heparin(oide) | 03 | Heparin(oide) | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| DOAK Thrombinhemmer | 04 | DOAK Thrombinhemmer | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| DOAK Xa-Hemmer | 05 | DOAK Xa-Hemmer | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |
| Sonstige bzw. unklar welche | 99 | Sonstige bzw. unklar welche | [Antikoagulanzien vor dem Notfallereignis](CodeSystem-aktin-cs-antikoagulanzien-vor-dem-notfallereignis.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AntikoagulanzienVorEreignis | Antikoagulation vor dem Notfall | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ersthelfermaßnahmen
0..1 Roptionaleinmalklinisch · Priorität 3Kode5070

Angaben zum Einsatz von Ersthelfermaßnahmen vor dem Eintreffen professioneller Hilfe

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Ersthelfermassnahmen |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ersthelfermaßnahmen](ValueSet-aktin-vs-ersthelfermassnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.23 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht bekanntAusnahme | -1 | nicht bekannt | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen.md) |
| suffizient | 01 | suffizient | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen.md) |
| insuffizient | 02 | insuffizient | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen.md) |
| Keine | 03 | Keine | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Ersthelfermassnahmen | Ersthelfermaßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dialysepflicht
0..1 Roptionaleinmalklinisch · Priorität 3Kode5071

Ja, wenn beim Patienten vor dem Einsatzereignis Dialysepflichtigkeit bestand. Keine Angabe wird wie Nein gewertet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Dialysepflichtigkeit |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Dialysepflichtigkeit | Dialysepflicht | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Bekannte Infektiosität
0..1 Roptionaleinmalklinisch · Priorität 2Kode5072

Ja, wenn beim Patienten vor dem Einsatzereignis gesundheits- bzw. hygienisch relevante, chronische Infektionen bekannt waren. Keine Angabe wird wie Nein gewertet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Infektiositaet |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Infektiositaet | Bekannte Infektiosität | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vitale Probleme (cABCDE)
0..* Roptionalwiederholbarklinisch · Priorität 2Kode5073

Auflistung der vital bedrohlichen Probleme des Patienten nach dem cABCDE-Schema

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VitalProblem |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Vitale Probleme nach ABCDE](ValueSet-aktin-vs-vitale-probleme-nach-abcde.md) | 2.16.840.1.113883.2.6.60.9.11.24 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht erfasstAusnahme | -1 | nicht erfasst | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |
| A | 01 | A | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |
| B | 02 | B | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |
| C | 03 | C | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |
| D | 04 | D | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |
| E | 05 | E | [Vitale Probleme nach ABCDE](CodeSystem-aktin-cs-vitale-probleme-nach-abcde.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VitalProblem | Vitale Probleme (cABCDE) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Erste Messwerte und Befunde
1..1 Rerforderlicheinmal41 Elemente5074

Erste gemessenene Werte bzw. erste erhobene Befunde

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

UND EinsatzArt NICHT (05 ODER 07 ODER 10)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ErsteMesswerteUndBefunde |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ErsteMesswerteUndBefunde | Erste Messwerte und Befunde | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Bewusstseinslage
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5075

Bewusstseinslage

Es ist die jeweils beste Ausprägung zu wählen

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Bewusstsein1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Bewusstseinslage](ValueSet-aktin-vs-bewusstseinslage.md) | 2.16.840.1.113883.2.6.60.9.11.25 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| analgosediert/Narkose | 01 | analgosediert/Narkose | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| wach | 02 | wach | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Ansprache | 03 | reagiert auf Ansprache | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Schmerzreiz | 04 | reagiert auf Schmerzreiz | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| bewusstlos | 05 | bewusstlos | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| Sonstige | 98 | Sonstige | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Bewusstsein1 | Bewusstseinslage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS
1..1 Rerforderlicheinmalklinisch · Priorität 1Zähler5076

Glasgow Coma Scale

Bei Seitendifferenz bessere Seite

* Wertebereich: 3 bis 15

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 3 | 15 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GlasgowComaScale1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht untersucht / nicht beurteilbar](ValueSet-aktin-vs-nicht-untersucht-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.26 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GlasgowComaScale1 | GCS | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Neurologische Auffälligkeiten
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5077

Neurologische Auffälligkeiten

* sNIHSS-EMS Items und BEFAST werden abgebildet.
* die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00, -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeiten1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Akute neurologische Auffälligkeiten (ZNS, PNS)](ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns.md) | 2.16.840.1.113883.2.6.60.9.11.27 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| keine | 00 | keine | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | 01 | Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | 02 | Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | 03 | Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sehstörung/Doppelbilder | 04 | Sehstörung/Doppelbilder | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | 05 | Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Schluckstörung | 06 | Schluckstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sensibilitätsstörung | 07 | Sensibilitätsstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Gangunsicherheit/Schwindel | 08 | Gangunsicherheit/Schwindel | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Herdblick | 09 | Herdblick | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Übelkeit/Erbrechen | 10 | Übelkeit/Erbrechen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Kopfschmerzen | 11 | Kopfschmerzen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Meningismus | 12 | Meningismus | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Babinski Zeichen | 13 | Babinski Zeichen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Querschnittsymptomatik | 14 | Querschnittsymptomatik | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| vorbestehendes neurolog. Defizit | 97 | vorbestehendes neurolog. Defizit | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sonstige | 98 | Sonstige | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeiten1 | Neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck systolisch
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5078

Systolischer Blutdruck; Messwert in mmHg

Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SystolischerBlutdruck1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SystolischerBlutdruck1 | Blutdruck systolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

EKG-Befund
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5079

EKG-Befund

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKGBefund1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [EKG-Befund](ValueSet-aktin-vs-ekg-befund.md) | 2.16.840.1.113883.2.6.60.9.11.29 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein EKG durchgeführtAusnahme | -1 | kein EKG durchgeführt | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sinusrhythmus | 01 | Sinusrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| absolute Arrhythmie | 02 | absolute Arrhythmie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block II | 03 | AV-Block II | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block III | 04 | AV-Block III | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| schmale QRS-Tachykardie | 05 | schmale QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| breite QRS-Tachykardie | 06 | breite QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Kammerflimmern | 07 | Kammerflimmern | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| pulslose elektrische Aktivität | 08 | pulslose elektrische Aktivität | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Asystolie | 09 | Asystolie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schrittmacherrhythmus | 10 | Schrittmacherrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| signifikante ST-Hebungen | 11 | signifikante ST-Hebungen | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schenkelblock | 12 | Schenkelblock | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sonstige | 98 | Sonstige | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| nicht durchführbar/nicht beurteilbarAusnahme | 99 | nicht durchführbar/nicht beurteilbar | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKGBefund1 | EKG-Befund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzfrequenz
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5080

Herzfrequenz; Messwert in /min

Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde).

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Werte GRÖSSER 0 bei EKGBefund1 GLEICH 09 sind unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Herzfrequenz1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.30 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 999 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Herzfrequenz1 | Herzfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemfrequenz
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5081

Atemfrequenz; Messwert in /min

Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute.

* Wertebereich: 0 bis 98

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Werte GRÖSSER 0 bei Atmung1 GLEICH 08 sind unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 98 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemfrequenz1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemfrequenz1 | Atemfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sauerstoffsättigung (SpO₂)
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5082

Sauerstoffsättigung; Messwert in %

Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Der Erstbefund der Sauerstoffsättigung sollte möglichst vor Therapie mit Sauerstoff ermittelt werden.

* Wertebereich: 0 bis 100

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 100 | % |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Sauerstoffsaettigung1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Sauerstoffsaettigung1 | Sauerstoffsättigung (SpO₂) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Rekapillarisierungszeit
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5083

Rekapillarisierungszeit; Messwert in s

* Wertebereich: 1 bis 10

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 1 | 10 | s |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Rekapillarisierungszeit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / größer 10 Sekunden](ValueSet-aktin-vs-nicht-gemessen-groesser-10-sekunden.md) | 2.16.840.1.113883.2.6.60.9.11.32 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / größer 10 Sekunden](CodeSystem-aktin-cs-nicht-gemessen-groesser-10-sekunden.md) |
| größer 10 SekundenAusnahme | 11 | größer 10 Sekunden | [nicht gemessen / größer 10 Sekunden](CodeSystem-aktin-cs-nicht-gemessen-groesser-10-sekunden.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Rekapillarisierungszeit | Rekapillarisierungszeit | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz (NRS)
1..1 Rerforderlicheinmalklinisch · Priorität 1Zähler5084

Schmerzempfinden nach Numerischer Rating Scala (NRS)

Erstbefund des Schmerzempfindens vor dem Einleiten von Maßnahmen.

* Wertebereich: 0 bis 10

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Wenn Bewusstsein1 GLEICH 05, dann ist Schmerzempfinden GLEICH (01 bis 10) unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 10 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzempfinden1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzempfinden1 | Schmerz (NRS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz tolerabel
0..1 Roptionaleinmalklinisch · Priorität 1Kode5085

Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzerleben |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [tolerabel / nicht tolerabel](ValueSet-aktin-vs-tolerabel-nicht-tolerabel.md) | 2.16.840.1.113883.2.6.60.9.11.33 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| tolerabel | 00 | tolerabel | [tolerabel / nicht tolerabel](CodeSystem-aktin-cs-tolerabel-nicht-tolerabel.md) |
| nicht tolerabel | 01 | nicht tolerabel | [tolerabel / nicht tolerabel](CodeSystem-aktin-cs-tolerabel-nicht-tolerabel.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzerleben | Schmerz tolerabel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutzucker
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5086

Blutzucker; Messwert in mg/dl bzw. mmol/l

Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999

* Wertebereich: 0 bis 900 bei Einheit mg/dl
* Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Bei Auswahl 0 bis 900 bzw. 0.0 bis 50.0 wird BlutzuckerEinheit zum Pflichtfeld Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 0 | 900 | mg/dL |  |
| 0.0 | 50.0 | mmol/L | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Blutzuckerwert1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Blutzucker](ValueSet-aktin-vs-blutzucker.md) | 2.16.840.1.113883.2.6.60.9.11.34 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| lowAusnahme | 997 | low | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| highAusnahme | 998 | high | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Blutzuckerwert1 | Blutzucker | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einheit Blutzucker
0..1 Roptionaleinmalklinisch · Priorität 1Kode5087

Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert

Kommentar

Pflicht wenn:

Blutzuckerwert1 ODER Blutzuckerwert2 ENTHÄLT (0 bis 900 bzw. 0.0 bis 50.0)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BlutzuckerEinheit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [mg/dl / mmol/l](ValueSet-aktin-vs-mg-dl-mmol-l.md) | 2.16.840.1.113883.2.6.60.9.11.35 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| mg/dl | 01 | mg/dl | [mg/dl / mmol/l](CodeSystem-aktin-cs-mg-dl-mmol-l.md) |
| mmol/l | 02 | mmol/l | [mg/dl / mmol/l](CodeSystem-aktin-cs-mg-dl-mmol-l.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BlutzuckerEinheit | Einheit Blutzucker | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Körpertemperatur
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5088

Temperatur; Messwert in Grad Celsius

Bedeutet Temperatur-Messung durchgeführt, wenn Angabe im Wertebereich oder 99.9.

Keine explizite Ortsangabe, wenn möglich zentral (Tympanon)

* Wertebereich: 20.0 bis 50.0

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 20.0 | 50.0 | Cel | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Temperatur |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.36 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1.0 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar-2.md) |
| nicht messbarAusnahme | 99.9 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Temperatur | Körpertemperatur | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atmung (klinisch)
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5089

Klinische Befunde Atmung

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atmung1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Klinische Befunde Atmung](ValueSet-aktin-vs-klinische-befunde-atmung.md) | 2.16.840.1.113883.2.6.60.9.11.37 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| unauffällige Spontanatmung | 00 | unauffällige Spontanatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Dyspnoe | 01 | Dyspnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Zyanose | 02 | Zyanose | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Spastik | 03 | Spastik | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Rasselgeräusche | 04 | Rasselgeräusche | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Stridor | 05 | Stridor | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Atemwegsverlegung | 06 | Atemwegsverlegung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Schnappatmung | 07 | Schnappatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Apnoe | 08 | Apnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Beatmung | 09 | Beatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Hyperventilation | 10 | Hyperventilation | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Sonstige | 98 | Sonstige | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atmung1 | Atmung (klinisch) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Hautbefund
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5090

Hautbefunde

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Hautbefunde |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Hautbefunde](ValueSet-aktin-vs-hautbefunde.md) | 2.16.840.1.113883.2.6.60.9.11.38 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| unauffällig | 00 | unauffällig | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Kalt-Schweissigkeit | 01 | Kalt-Schweissigkeit | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Stehende Hautfalten | 02 | Stehende Hautfalten | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Ödeme | 03 | Ödeme | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| blass/fahl | 04 | blass/fahl | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Dekubitus | 05 | Dekubitus | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Exanthem/Erythem | 06 | Exanthem/Erythem | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Marmorierung | 07 | Marmorierung | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Ikterus | 08 | Ikterus | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Sonstige | 98 | Sonstige | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Hautbefunde | Hautbefund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Psychischer Zustand
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5091

Psychischer Zustand

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Psyche1 |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Psychischer Zustand](ValueSet-aktin-vs-psychischer-zustand.md) | 2.16.840.1.113883.2.6.60.9.11.39 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| unauffällig | 00 | unauffällig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| aggressiv | 01 | aggressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| depressiv | 02 | depressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| wahnhaft | 03 | wahnhaft | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verwirrt | 04 | verwirrt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verlangsamt | 05 | verlangsamt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| manisch | 06 | manisch | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| erregt | 07 | erregt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| ängstlich | 08 | ängstlich | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| suizidal | 09 | suizidal | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| motorisch unruhig | 10 | motorisch unruhig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| Sonstige | 98 | Sonstige | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Psyche1 | Psychischer Zustand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5092

Pupillenweite

Es ist die klinisch relevanteste Ausprägung zu dokumentieren

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Pupillenweite1 |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite](ValueSet-aktin-vs-prae-pupillenweite.md) | 2.16.840.1.113883.2.6.60.9.11.40 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits eng | 01 | beidseits eng | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits mittelweit | 02 | beidseits mittelweit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits weit | 03 | beidseits weit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Anisokorie | 04 | Anisokorie | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| entrundet | 05 | entrundet | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Sonstige | 98 | Sonstige | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Pupillenweite1 | Pupillenweite | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5093

Lichtreaktion

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Lichtreaktion1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion](ValueSet-aktin-vs-lichtreaktion.md) | 2.16.840.1.113883.2.6.60.9.11.41 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits prompt | 00 | beidseits prompt | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits träge | 01 | beidseits träge | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits keine | 02 | beidseits keine | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Seitendifferenz | 03 | Seitendifferenz | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Sonstige | 98 | Sonstige | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Lichtreaktion1 | Lichtreaktion | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

etCO₂ unter Beatmung
0..1 Roptionaleinmalklinisch · Priorität 1Quantität5094

erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen)

Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert)

dokumentiert ist .

* Wertebereich: 0 bis 120

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 120 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EtCO2Wert1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EtCO2Wert1 | etCO₂ unter Beatmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt Erstbefund
0..1 Roptionaleinmalklinisch · Priorität 1Datum/Zeit5095

Angabe von Datum und Uhrzeit

Zeit zu der begonnen wurde, die die ersten Werte des Kapitels ErsteMesswerteNeuro erfasst wurden

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitErsteWerte |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitErsteWerte | Zeitpunkt Erstbefund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS Augenöffnen
0..1 Roptionaleinmalklinisch · Priorität 1Kode5096

Erste Werte: GCS-Stadium für Augen öffnen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSAugenOeffnen1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Augen öffnen](ValueSet-aktin-vs-augen-oeffnen.md) | 2.16.840.1.113883.2.6.60.9.11.42 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |
| nicht vorhanden | 00 | nicht vorhanden | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |
| auf Druck | 01 | auf Druck | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |
| auf Geräusch | 02 | auf Geräusch | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |
| Spontan | 03 | Spontan | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Augen öffnen](CodeSystem-aktin-cs-augen-oeffnen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSAugenOeffnen1 | GCS Augenöffnen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS verbale Reaktion
0..1 Roptionaleinmalklinisch · Priorität 1Kode5097

Erste Werte: GCS-Stadium für Beste verbale Reaktion

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSVerbaleReaktion1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beste verbale Reaktion](ValueSet-aktin-vs-beste-verbale-reaktion.md) | 2.16.840.1.113883.2.6.60.9.11.43 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| keine | 00 | keine | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| Laute | 01 | Laute | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| Wörter | 02 | Wörter | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| Konversationsfähig verwirrt | 03 | Konversationsfähig verwirrt | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| Konversationsfähig orientiert | 04 | Konversationsfähig orientiert | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Beste verbale Reaktion](CodeSystem-aktin-cs-beste-verbale-reaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSVerbaleReaktion1 | GCS verbale Reaktion | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS Motorik Arm rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5098

Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSMotorischArmRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beste motorische Reaktion](ValueSet-aktin-vs-beste-motorische-reaktion.md) | 2.16.840.1.113883.2.6.60.9.11.44 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| keine | 00 | keine | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Streckt | 01 | Streckt | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt abnormal | 02 | Beugt abnormal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt normal | 03 | Beugt normal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| lokalisiert | 04 | lokalisiert | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| folgt Aufforderung | 05 | folgt Aufforderung | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSMotorischArmRechts1 | GCS Motorik Arm rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS Motorik Arm links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5099

Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSMotorischArmLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beste motorische Reaktion](ValueSet-aktin-vs-beste-motorische-reaktion.md) | 2.16.840.1.113883.2.6.60.9.11.44 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| keine | 00 | keine | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Streckt | 01 | Streckt | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt abnormal | 02 | Beugt abnormal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt normal | 03 | Beugt normal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| lokalisiert | 04 | lokalisiert | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| folgt Aufforderung | 05 | folgt Aufforderung | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSMotorischArmLinks1 | GCS Motorik Arm links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS Motorik Bein rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5100

Erste Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSMotorischBeinRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beste motorische Reaktion](ValueSet-aktin-vs-beste-motorische-reaktion.md) | 2.16.840.1.113883.2.6.60.9.11.44 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| keine | 00 | keine | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Streckt | 01 | Streckt | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt abnormal | 02 | Beugt abnormal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt normal | 03 | Beugt normal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| lokalisiert | 04 | lokalisiert | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| folgt Aufforderung | 05 | folgt Aufforderung | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSMotorischBeinRechts1 | GCS Motorik Bein rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS Motorik Bein links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5101

Erste Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GCSMotorischBeinLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beste motorische Reaktion](ValueSet-aktin-vs-beste-motorische-reaktion.md) | 2.16.840.1.113883.2.6.60.9.11.44 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| keine | 00 | keine | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Streckt | 01 | Streckt | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt abnormal | 02 | Beugt abnormal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| Beugt normal | 03 | Beugt normal | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| lokalisiert | 04 | lokalisiert | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| folgt Aufforderung | 05 | folgt Aufforderung | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Beste motorische Reaktion](CodeSystem-aktin-cs-beste-motorische-reaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GCSMotorischBeinLinks1 | GCS Motorik Bein links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige neurologische Auffälligkeiten
0..* Roptionalwiederholbarklinisch · Priorität 1Zeichenkette5102

Text, Zeichenlimit 200

Erste Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeitenSonstige1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeitenSonstige1 | Sonstige neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Arm rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5103

Erste Werte: Kraft der Extremitätenbewegung des rechten Armes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungArmRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungArmRechts1 | Kraft Arm rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Arm links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5104

Erste Werte: Kraft der Extremitätenbewegung des linken Armes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungArmLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungArmLinks1 | Kraft Arm links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Bein rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5105

Erste Werte: Kraft der Extremitätenbewegung des rechten Beines

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungBeinRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungBeinRechts1 | Kraft Bein rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Bein links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5106

Erste Werte: Kraft der Extremitätenbewegung des linken Beines

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungBeinLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungBeinLinks1 | Kraft Bein links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5107

Erste Werte: Beurteilung der Pupillenweite rechts

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PupillenweiteRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite rechts](ValueSet-aktin-vs-pupillenweite-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.46 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| keine | 00 | keine | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| eng | 01 | eng | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| mittel | 02 | mittel | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| weit | 03 | weit | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| entrundet | 04 | entrundet | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PupillenweiteRechts1 | Pupillenweite rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5108

Erste Werte: Beurteilung der Pupillenweite links

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PupillenweiteLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite rechts](ValueSet-aktin-vs-pupillenweite-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.46 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| keine | 00 | keine | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| eng | 01 | eng | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| mittel | 02 | mittel | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| weit | 03 | weit | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| entrundet | 04 | entrundet | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PupillenweiteLinks1 | Pupillenweite links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion rechts
0..1 Roptionaleinmalklinisch · Priorität 1Kode5109

Erste Werte: Beurteilung der Pupillenreaktion rechts

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LichtreaktionRechts1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion rechts](ValueSet-aktin-vs-lichtreaktion-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.47 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| keine | 00 | keine | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| träge | 01 | träge | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| prompt | 02 | prompt | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LichtreaktionRechts1 | Lichtreaktion rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion links
0..1 Roptionaleinmalklinisch · Priorität 1Kode5110

Erste Werte: Beurteilung der Pupillenreaktion links

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LichtreaktionLinks1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion rechts](ValueSet-aktin-vs-lichtreaktion-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.47 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| keine | 00 | keine | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| träge | 01 | träge | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| prompt | 02 | prompt | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LichtreaktionLinks1 | Lichtreaktion links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck diastolisch
0..1 Roptionaleinmalklinisch · Priorität 1Quantität5111

Zahl

Erste Werte: Diastolischer Blutdruck

* Wertebereich: 0 bis 250

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 250 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiastolischerBlutdruck1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiastolischerBlutdruck1 | Blutdruck diastolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

SpO₂ bei Raumluft gemessen
0..1 Roptionaleinmalklinisch · Priorität 1Kode5112

Erste Werte: Ja = Sauerstoffsättigung bei Raumluft gemessen, Nein = Sauerstoffsättigung unter O2-Gabe gemessen, leer = Wertung wie bei Raumluft-Messung

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SauerstoffsaettigungRaumluft1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SauerstoffsaettigungRaumluft1 | SpO₂ bei Raumluft gemessen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzaktion rhythmisch
0..1 Roptionaleinmalklinisch · Priorität 1Kode5113

Erste Werte: Ja = Herzaktion rhythmisch, Nein = Herzaktion arrhythmisch, leer = unbekannt

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | HerzfrequenzRhythmisch1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| HerzfrequenzRhythmisch1 | Herzaktion rhythmisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

qSOFA-Score
0..1 Roptionaleinmalklinisch · Priorität 1Zähler5114

Wert des qSOFA bei Beginn des Einsatzes

* Wertebereich: 00 bis 03

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 3 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | qSOFA |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht errechenbar](ValueSet-aktin-vs-nicht-errechenbar.md) | 2.16.840.1.113883.2.6.60.9.11.48 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht errechenbarAusnahme | 99 | nicht errechenbar | [nicht errechenbar](CodeSystem-aktin-cs-nicht-errechenbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| qSOFA | qSOFA-Score | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

NEWS2-Score
0..1 Roptionaleinmalklinisch · Priorität 1Zähler5115

NEWS2 Score-Wert für Sepsisverdacht zu Beginn des Einsatzes

* Wertebereich: 00 bis 20

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 20 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NEWS2Score |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht errechenbar](ValueSet-aktin-vs-nicht-errechenbar.md) | 2.16.840.1.113883.2.6.60.9.11.48 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht errechenbarAusnahme | 99 | nicht errechenbar | [nicht errechenbar](CodeSystem-aktin-cs-nicht-errechenbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NEWS2Score | NEWS2-Score | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Erstbefunde Verlegung
1..1 Rerforderlicheinmal9 Elemente5116

Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.

(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

Kommentar

Die Abhängigkeiten des gesamten Kapitels betreffen nur das Bundesland Baden-Württemberg Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt GLEICH (05 ODER 07 ODER 09)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ErstbefundeVerlegung |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ErstbefundeVerlegung | Erstbefunde Verlegung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Beatmung bei Verlegung
1..1 Rerforderlicheinmalklinisch · Priorität 5Kode5117

Beatmung (außer Heimbeatmung)

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VBeatmung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VBeatmung | Beatmung bei Verlegung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Differenzierte Beatmung (FiO₂ > 0,4)
0..1 Roptionaleinmalklinisch · Priorität 5Kode5118

differenzierte Beatmung

Differenzierte Beatmung bedeutet FiO2 > 0,4.

Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Beatmung dokumentiert wurde.

Kommentar

Pflicht wenn:

VBeatmung GLEICH 01 Wenn VBeatmung GLEICH 01, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VBeatmungDetail |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VBeatmungDetail | Differenzierte Beatmung (FiO₂ > 0,4) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Katecholaminpflichtig
1..1 Rerforderlicheinmalklinisch · Priorität 5Kode5119

Katecholaminpflichtigkeit

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KatecholaminPflicht |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KatecholaminPflicht | Katecholaminpflichtig | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Mehr als ein Katecholamin
0..1 Roptionaleinmalklinisch · Priorität 5Kode5120

differenzierte Katecholamin-Therapie

Differenzierte Katecholamin-Therapie bedeutet mehr als ein Katecholamin.

Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Katecholaminpflichtigkeit dokumentiert wurde.

Kommentar

Pflicht wenn:

KatecholaminPflicht GLEICH 01 Wenn KatecholaminPflicht GLEICH 01, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KatecholaminTherapie |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KatecholaminTherapie | Mehr als ein Katecholamin | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Laufende Sedierung oder Narkose
1..1 Rerforderlicheinmalklinisch · Priorität 5Kode5121

fortlaufende Sedierung/Narkose

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | FortlaufendSedierung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FortlaufendSedierung | Laufende Sedierung oder Narkose | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vigilanzminderung (GCS < 9)
1..1 Rerforderlicheinmalklinisch · Priorität 5Kode5122

deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen

Deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen gilt bei GCS < 9.

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VigilanzMinderung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VigilanzMinderung | Vigilanzminderung (GCS < 9) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Invasive Blutdruckmessung
1..1 Rerforderlicheinmalklinisch · Priorität 5Kode5123

invasive Blutdruckmessung

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | InvasivBlutdruck |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| InvasivBlutdruck | Invasive Blutdruckmessung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Spezielle Devices
1..* Rerforderlichwiederholbarklinisch · Priorität 5Kode5124

spezielle Devices

Siehe Exporthinweise zu Option "Sonstige".

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SpezDevices |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Spezielle Devices](ValueSet-aktin-vs-spezielle-devices.md) | 2.16.840.1.113883.2.6.60.9.11.49 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine speziellen Devices eingesetztAusnahme | -1 | keine speziellen Devices eingesetzt | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| Impella | 01 | Impella | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| externer Schrittmacher | 02 | externer Schrittmacher | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| IABP | 03 | IABP | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| ECMO | 04 | ECMO | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| Sonstige | 98 | Sonstige | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SpezDevices | Spezielle Devices | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Perfusoren
1..1 Rerforderlicheinmalklinisch · Priorität 5Zähler5125

Anzahl der Perfusoren; Einstellige numerische Angabe (0 bis 9)

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 9 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnzahlPerfusor |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnzahlPerfusor | Anzahl Perfusoren | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einschätzung ärztliche Verlegungsbegleitung
1..1 Rerforderlicheinmal3 Elemente5126

Pflicht für NA-Protokolle, wenn laut Feld EinsatzArt eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.

(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

Kommentar

Die Abhängigkeiten des gesamten Kapitels betreffen nur das Bundesland Baden-Württemberg Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt GLEICH (05 ODER 07 ODER 09)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinschaetzungVerlegungsarzt |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinschaetzungVerlegungsarzt | Einschätzung ärztliche Verlegungsbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Indikation Arztbegleitung
1..1 RerforderlicheinmalKode5127

Indikation Arztbegleitung gegeben

Kommentar

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | IndikationArztbegleitung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| IndikationArztbegleitung | Indikation Arztbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitliche Dringlichkeit
1..1 RerforderlicheinmalKode5128

Einschätzung der zeitlichen Dringlichkeit durch; Transportarzt

Kommentar

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZDringlichkeit |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zeitliche Dringlichkeit](ValueSet-aktin-vs-zeitliche-dringlichkeit.md) | 2.16.840.1.113883.2.6.60.9.11.50 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notfall - schnellstmöglich, vitale Indikation | 01 | Notfall - schnellstmöglich, vitale Indikation | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |
| dringlich - zeitnah, keine vitale Indikation | 02 | dringlich - zeitnah, keine vitale Indikation | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |
| planbar - Stunden oder Tage, nicht dringlich | 03 | planbar - Stunden oder Tage, nicht dringlich | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZDringlichkeit | Zeitliche Dringlichkeit | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Indikation Intensivtransport
1..* RerforderlichwiederholbarKode5129

Indikation Intensivtransport

Siehe Exporthinweise zu Option "Sonstige".

Die Antwort NEIN ist implausibel, wenn im Kapitel "ErstbefundeVerlegung" sowohl eine Beatmung als auch eine Katecholaminpflichtigkeit dokumentiert sind.

Kommentar

Wenn VBeatmung GLEICH 01 UND KatecholaminPflicht GLEICH 01, dann ist Code 00 unzulässig.

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | IndikationIT |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Indikation Intensivtransport](ValueSet-aktin-vs-indikation-intensivtransport.md) | 2.16.840.1.113883.2.6.60.9.11.51 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nein | 00 | nein | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, Patientenzustand | 01 | ja, Patientenzustand | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, intensivmedizinische Personalqualifikation erforderlich | 02 | ja, intensivmedizinische Personalqualifikation erforderlich | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, medizintechnische Ausstattung der Regelrettung nicht ausreichend | 03 | ja, medizintechnische Ausstattung der Regelrettung nicht ausreichend | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, Sonstiges | 98 | ja, Sonstiges | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| IndikationIT | Indikation Intensivtransport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Diagnosen
1..1 Rerforderlicheinmal13 Elemente5130

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Hinweis für BW: Wenn eine Diagnose, für die ein Indikator zur Eignung der Zielklinik oder zur leitliniengerechten Versorgung dieser Diagnose existiert, im Diagnosen-Feld dokumentiert ist, wird auch eine entsprechend geeignete Zielklinik und leitliniengerechte Versorgung erwartet. Eher unwahrscheinliche Differentialdiagnosen sollen im Freitext dokumentiert werden.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Diagnosen |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Diagnosen | Diagnosen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Verdachtsdiagnosen
1..* Rerforderlichwiederholbarklinisch · Priorität 1Kode5131

Verdachtsdiagnose(n)

Hier sollen nur einsatzrelevante Diagnosen und keine Vorerkrankungen dokumentiert werden.

* (Verdachts-)Diagnose der Notärztin/des Notarztes bzw. der Notfallsanitäterin/des Notfallsanitäters
* Verstorbene Patienten können mit 1220 = Herz-Kreislauf-Stillstand oder 1813 = SIDS codiert werden.
* Bei einer Anaphylaxie Grad 4 soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden.
* Bei tödlichen Verletzungen soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden.
* Bitte die Differenzierung zwischen hypertensivem Notfall (mit Organschäden und Lebensgefahr, z.B. AP- Beschwerden, Lungenödem, neurologische Symptome) und hypertensiver Entgleisung (ohne Organschäden/Lebensgefahr) beachten!

Kommentar

Wenn Kapitel "Diagnosen" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Diagnose |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Diagnose |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Verdachtsdiagnosen](ValueSet-aktin-vs-verdachtsdiagnosen.md) | 2.16.840.1.113883.2.6.60.9.11.52 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Hirninfarkt, TIA, intrakranielle Blutung (1101 bis 1104) | 1100 | Hirninfarkt, TIA, intrakranielle Blutung (1101 bis 1104) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| TIA | 1101 | TIA | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hirninfarkt | 1102 | Hirninfarkt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ICB (klin. Diagn.) | 1103 | ICB (klin. Diagn.) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| SAB (klin. Diagn.) | 1104 | SAB (klin. Diagn.) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Krampfanfall | 1105 | Krampfanfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Fieberkrampf | 1106 | Fieberkrampf | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Status Epilepticus | 1107 | Status Epilepticus | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Meningitis - Encephalitis | 1108 | Meningitis - Encephalitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung ZNS | 1198 | sonstige Erkrankung ZNS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ACS | 1201 | ACS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| STEMI VW | 1202 | STEMI VW | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| STEMI HW | 1203 | STEMI HW | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Thoraxschmerz unklarer Genese | 1204 | Thoraxschmerz unklarer Genese | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Kardiogener Schock | 1205 | Kardiogener Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| tachykarde Rhythmusstörung | 1206 | tachykarde Rhythmusstörung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| bradykarde Rhythmusstörung | 1207 | bradykarde Rhythmusstörung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| PM-Fehlfunktion | 1208 | PM-Fehlfunktion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ICD-Fehlfunktion | 1209 | ICD-Fehlfunktion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Lungenembolie | 1210 | Lungenembolie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Herzinsuffizienz | 1211 | Herzinsuffizienz | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Lungenödem | 1212 | Lungenödem | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hypertensive Entgleisung | 1213 | hypertensive Entgleisung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hypertensiver Notfall | 1214 | hypertensiver Notfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Aortenaneurysma/-dissektion | 1215 | Aortenaneurysma/-dissektion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hypotonie | 1216 | Hypotonie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| orthostatische Fehlregulation | 1217 | orthostatische Fehlregulation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Synkope | 1218 | Synkope | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Thrombose/arterieller Verschluss | 1219 | Thrombose/arterieller Verschluss | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Herz-Kreislauf-Stillstand | 1220 | Herz-Kreislauf-Stillstand | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hämorrhagischer Schock | 1221 | hämorrhagischer Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Herz-Kreislauf | 1298 | sonstige Erkrankung Herz-Kreislauf | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Asthma (Anfall) | 1301 | Asthma (Anfall) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Status Asthmaticus | 1302 | Status Asthmaticus | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| exacerbierte COPD | 1303 | exacerbierte COPD | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Aspiration | 1304 | Aspiration | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Pneumonie/Bronchitis | 1305 | Pneumonie/Bronchitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Epiglottitis | 1306 | Epiglottitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Pseudokrupp | 1307 | Pseudokrupp | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| anderer respiratorischer Infekt | 1308 | anderer respiratorischer Infekt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hyperventilationssyndrom | 1309 | Hyperventilationssyndrom | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Spontanpneumothorax | 1310 | Spontanpneumothorax | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hämoptysis | 1311 | Hämoptysis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Dyspnoe unklarer Ursache | 1312 | Dyspnoe unklarer Ursache | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Atmung | 1398 | sonstige Erkrankung Atmung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akutes Abdomen | 1401 | akutes Abdomen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| obere GI Blutung | 1402 | obere GI Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| untere GI Blutung | 1403 | untere GI Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Kolik (Galle, Niere,...) | 1404 | Kolik (Galle, Niere,...) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| (Infektiöse) Gastroenteritis | 1405 | (Infektiöse) Gastroenteritis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Mesenterialinfarkt | 1406 | Mesenterialinfarkt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Abdomen | 1498 | sonstige Erkrankung Abdomen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Depression, Angst | 1501 | Depression, Angst | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Manie, Psychose | 1502 | Manie, Psychose | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Entzugssymptomatik, Delir | 1503 | Entzugssymptomatik, Delir | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Suizidalität | 1504 | Suizidalität | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| psychosoziale Krise | 1505 | psychosoziale Krise | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Psychiatrie | 1598 | sonstige Erkrankung Psychiatrie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hypoglykämie | 1601 | Hypoglykämie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hyperglykämie | 1602 | Hyperglykämie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Urämie/ANV | 1603 | Urämie/ANV | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Exsikkose | 1604 | Exsikkose | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Elektrolytstörungen | 1605 | Elektrolytstörungen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Stoffwechsel | 1698 | sonstige Erkrankung Stoffwechsel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schwangerschaft > 35. SSW (zur Entbindung in die Klinik) | 1701 | Schwangerschaft > 35. SSW (zur Entbindung in die Klinik) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schwangerschaftskomplikation (z. B. Eklampsie) | 1702 | Schwangerschaftskomplikation (z. B. Eklampsie) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Präklinische Geburt | 1703 | Präklinische Geburt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Extrauterine Gravidität | 1704 | Extrauterine Gravidität | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| vaginale Blutung | 1705 | vaginale Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Gynäkologie | 1798 | sonstige Erkrankung Gynäkologie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Anaphylaxie Grad 1/2 | 1801 | Anaphylaxie Grad 1/2 | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Anaphylaxie Grad 3/4 | 1802 | Anaphylaxie Grad 3/4 | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Alkohol | 1803 | Intoxikation Alkohol | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Drogen | 1804 | Intoxikation Drogen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Medikamente | 1805 | Intoxikation Medikamente | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Intoxikation | 1806 | sonstige Intoxikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akzidentelle Intoxikation | 1807 | akzidentelle Intoxikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Sepsis/sept. Schock | 1808 | Sepsis/sept. Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hochkontagiöse Erreger (SARS, HKLE,...) | 1809 | Hochkontagiöse Erreger (SARS, HKLE,...) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Infektionserkrankungen | 1810 | sonstige Infektionserkrankungen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hitzeerschöpfung, Hitzschlag | 1811 | Hitzeerschöpfung, Hitzschlag | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Unterkühlung/Erfrierung | 1812 | Unterkühlung/Erfrierung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| SIDS | 1813 | SIDS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akute Lumbago | 1814 | akute Lumbago | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Palliative Situation | 1815 | Palliative Situation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| medizinische Behandlungskomplikation | 1816 | medizinische Behandlungskomplikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Epistaxis/HNO-Erkrankung | 1817 | Epistaxis/HNO-Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| urologische Erkrankung | 1818 | urologische Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Augenerkrankung | 1819 | Augenerkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstiger akuter Schmerzzustand | 1820 | sonstiger akuter Schmerzzustand | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schock unklarer Genese | 1821 | Schock unklarer Genese | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Erysipel | 1822 | Erysipel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung | 1898 | sonstige Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| führendes soziales Problem | 1899 | führendes soziales Problem | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| keine Erkrankung/Verletzung feststellbar | 9999 | keine Erkrankung/Verletzung feststellbar | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2001 | SHT: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2002 | SHT: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2003 | SHT: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2004 | SHT: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2101 | Trauma Gesicht/Kopf/Hals: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2102 | Trauma Gesicht/Kopf/Hals: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2103 | Trauma Gesicht/Kopf/Hals: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2104 | Trauma Gesicht/Kopf/Hals: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2201 | Trauma HWS: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2202 | Trauma HWS: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2203 | Trauma HWS: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2204 | Trauma HWS: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2301 | Trauma Thorax: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2302 | Trauma Thorax: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2303 | Trauma Thorax: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2304 | Trauma Thorax: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2401 | Trauma Abdomen: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2402 | Trauma Abdomen: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2403 | Trauma Abdomen: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2404 | Trauma Abdomen: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2501 | Trauma BWS/LWS: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2502 | Trauma BWS/LWS: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2503 | Trauma BWS/LWS: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2504 | Trauma BWS/LWS: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2601 | Trauma Becken: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2602 | Trauma Becken: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2603 | Trauma Becken: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2604 | Trauma Becken: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2701 | Trauma obere Extremität: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2702 | Trauma obere Extremität: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2703 | Trauma obere Extremität: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2704 | Trauma obere Extremität: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2801 | Trauma untere Extremität: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2802 | Trauma untere Extremität: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2803 | Trauma untere Extremität: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2804 | Trauma untere Extremität: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2901 | Trauma Weichteile: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2902 | Trauma Weichteile: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2903 | Trauma Weichteile: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2904 | Trauma Weichteile: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2911 | Trauma Gefäßverletzungen: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2912 | Trauma Gefäßverletzungen: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2913 | Trauma Gefäßverletzungen: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2914 | Trauma Gefäßverletzungen: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Verbrennung/Verbrühung | 3001 | Verbrennung/Verbrühung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Inhalationstrauma/Rauchgasinhalation | 3002 | Inhalationstrauma/Rauchgasinhalation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Elektrounfall | 3003 | Elektrounfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Verätzung | 3004 | Verätzung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| (Beinahe-) Ertrinken | 3005 | (Beinahe-) Ertrinken | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Tauchunfall | 3006 | Tauchunfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Sonstige | 3098 | Sonstige | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Diagnose | Verdachtsdiagnosen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose ZNS
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5132

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich ZNS- Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_ZNS |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_ZNS | Sonstige Diagnose ZNS | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Herz-Kreislauf
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5133

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Herz/Kreislauf-Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_HerzKreislauf |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_HerzKreislauf | Sonstige Diagnose Herz-Kreislauf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Atmung
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5134

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Erkrankungen der Atmungsorgane

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Atmung |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Atmung | Sonstige Diagnose Atmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Abdomen
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5135

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich abdominelle Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Abdomen |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Abdomen | Sonstige Diagnose Abdomen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Psychiatrie
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5136

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich psychiatrische Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Psychiatrie |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Psychiatrie | Sonstige Diagnose Psychiatrie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Stoffwechsel
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5137

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich Stoffwechsel- Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Stoffwechsel |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Stoffwechsel | Sonstige Diagnose Stoffwechsel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Pädiatrie
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5138

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich pädiatrische Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Paediatrie |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Paediatrie | Sonstige Diagnose Pädiatrie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose Gynäkologie
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5139

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich gynäkologische Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Gynaekologie |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Gynaekologie | Sonstige Diagnose Gynäkologie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Diagnose, übrige
0..* Roptionalwiederholbarklinisch · Priorität 4Zeichenkette5140

Text, Zeichenlimit 200

Raum zur Erfassung einer im strukturierten Diagnosenbereich nicht wählbaren Diagnose aus dem Bereich sonstiger Erkrankungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiagnoseSonstige_Sonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiagnoseSonstige_Sonstige | Sonstige Diagnose, übrige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Heimbeatmung
0..1 Roptionaleinmalklinisch · Priorität 3Kode5141

Ja = Heimbeatmung verfügbar bzw. genutzt, Nein = keine Heimbeatmung verfügbar bzw. genutzt, leer = unbekannt

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Heimbeatmung |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Heimbeatmung | Heimbeatmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Heimsauerstoff
0..1 Roptionaleinmalklinisch · Priorität 3Kode5142

Ja = Heimsauerstoff verfügbar bzw. genutzt, Nein = kein Heimsauerstoff verfügbar bzw. genutzt, leer = unbekannt

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Heimsauerstoff |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Heimsauerstoff | Heimsauerstoff | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Erstdiagnosen (Freitext)
0..1 Roptionaleinmalklinisch · Priorität 2Zeichenkette5143

Text, Zeichenlimit 500

Raum für frei formulierbare Diagnosen und Symptome

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 500 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Erstdiagnosen |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Erstdiagnosen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Erstdiagnosen | Erstdiagnosen (Freitext) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Verletzungen im Detail
1..1 Rerforderlicheinmal12 Elemente5144

Pflicht für NA- und RD-Protokolle, wenn mindestens eine Verletzung aus Diagnosecodeliste mit führender 2 vorhanden.

Kommentar

Pflicht wenn:

Mindestens ein Diagnose-Code GLEICH 2nnn

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VerletzungenDetails |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VerletzungenDetails | Verletzungen im Detail | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Verletzungsmuster
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5145

Verletzungsmuster

Polytrauma: Gleichzeitig entstandene Verletzungen mehrerer Körperregionen oder Organsysteme, wobei wenigstens eine Verletzung oder die Kombination mehrerer lebensbedrohlich ist.

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Verletzungsmuster |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Verletzungsmuster](ValueSet-aktin-vs-verletzungsmuster.md) | 2.16.840.1.113883.2.6.60.9.11.53 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Einzelverletzung | 01 | Einzelverletzung | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |
| Mehrfachverletzung | 02 | Mehrfachverletzung | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |
| Polytrauma (nach Tscherne) | 03 | Polytrauma (nach Tscherne) | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Verletzungsmuster | Verletzungsmuster | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallursache
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5146

Unfallursache

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallursache |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallursache (Präklinik)](ValueSet-aktin-vs-unfallursache.md) | 2.16.840.1.113883.2.6.60.9.11.54 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Unfall | 01 | Unfall | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| Verdacht auf Gewaltanwendung | 02 | Verdacht auf Gewaltanwendung | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| Verdacht auf Suizid(versuch) | 03 | Verdacht auf Suizid(versuch) | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallursache | Unfallursache | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallmechanismus
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5147

Unfallmechanismus

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallmechanismus |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallmechanismus](ValueSet-aktin-vs-unfallmechanismus.md) | 2.16.840.1.113883.2.6.60.9.11.55 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| stumpf | 01 | stumpf | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| penetrierend | 02 | penetrierend | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| Amputation | 03 | Amputation | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallmechanismus | Unfallmechanismus | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallhergang
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5148

Unfallhergang

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallhergang |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallhergang](ValueSet-aktin-vs-unfallhergang.md) | 2.16.840.1.113883.2.6.60.9.11.56 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| PKW-Insasse | 01 | PKW-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| LKW-Insasse | 02 | LKW-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Bus-Insasse | 03 | Bus-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Motorradfahrer/-sozius | 04 | Motorradfahrer/-sozius | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Fahrrad | 05 | Fahrrad | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| unterstütztes Fahrrad (E-Bike/Pedelec) | 06 | unterstütztes Fahrrad (E-Bike/Pedelec) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| E-Scooter | 07 | E-Scooter | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Fußgänger angefahren | 08 | Fußgänger angefahren | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| sonstiger Verkehrsunfall | 09 | sonstiger Verkehrsunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| (Ab)Sturz mit Fallhöhe mehr als 3m (Kinder jünger als 2 Jahre: Fallhöhe mehr als 90cm, Kinder 2-14 Jahre: Fallhöhe mehr als 1,5m) | 10 | (Ab)Sturz mit Fallhöhe mehr als 3m (Kinder jünger als 2 Jahre: Fallhöhe mehr als 90cm, Kinder 2-14 Jahre: Fallhöhe mehr als 1,5m) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| (Ab)Sturz mit Fallhöhe maximal 3m (Kinder jünger als 2 Jahre: Fallhöhe maximal 90cm, Kinder 2-14 Jahre: Fallhöhe maximal 1,5m) | 11 | (Ab)Sturz mit Fallhöhe maximal 3m (Kinder jünger als 2 Jahre: Fallhöhe maximal 90cm, Kinder 2-14 Jahre: Fallhöhe maximal 1,5m) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| ebenerdiger Sturz | 12 | ebenerdiger Sturz | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Schlagverletzung (Gegenstand, Ast,…) | 13 | Schlagverletzung (Gegenstand, Ast,…) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Schussverletzung | 14 | Schussverletzung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Stichverletzung | 15 | Stichverletzung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Gewaltverbrechen | 16 | Gewaltverbrechen | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Explosion/Verpuffung (thermomech. Kombiverletzung) | 17 | Explosion/Verpuffung (thermomech. Kombiverletzung) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Verschüttung | 18 | Verschüttung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Arbeitsunfall | 19 | Arbeitsunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Sportunfall | 20 | Sportunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| andere Unfallarten | 98 | andere Unfallarten | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallhergang | Unfallhergang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Helm getragen
0..1 Roptionaleinmalklinisch · Priorität 3Kode5149

Helm Patient

Hat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | HelmPat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [unbekannt / Ja / Nein](ValueSet-aktin-vs-unbekannt-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.17 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| unbekanntAusnahme | 00 | unbekannt | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Ja | 01 | Ja | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Nein | 02 | Nein | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| HelmPat | Helm getragen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Penetrierende Verletzung
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5150

Werteliste, ob und ggf. wo penetrierende Verletzungen vorliegen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Penetrierend |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Penetrierende Verletzung](ValueSet-aktin-vs-penetrierende-verletzung.md) | 2.16.840.1.113883.2.6.60.9.11.57 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |
| keine | 00 | keine | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |
| Kopf, Gesicht, Hals | 01 | Kopf, Gesicht, Hals | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |
| Thorax | 02 | Thorax | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |
| Abdomen | 03 | Abdomen | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Penetrierende Verletzung](CodeSystem-aktin-cs-penetrierende-verletzung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Penetrierend | Penetrierende Verletzung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Instabile Verletzung
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5151

Werteliste, ob und ggf. wo instabile Verletzungen vorliegen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Instabil |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Instabile Verletzung](ValueSet-aktin-vs-instabile-verletzung.md) | 2.16.840.1.113883.2.6.60.9.11.58 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Instabile Verletzung](CodeSystem-aktin-cs-instabile-verletzung.md) |
| keine | 00 | keine | [Instabile Verletzung](CodeSystem-aktin-cs-instabile-verletzung.md) |
| Thorax | 01 | Thorax | [Instabile Verletzung](CodeSystem-aktin-cs-instabile-verletzung.md) |
| Becken | 02 | Becken | [Instabile Verletzung](CodeSystem-aktin-cs-instabile-verletzung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Instabile Verletzung](CodeSystem-aktin-cs-instabile-verletzung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Instabil | Instabile Verletzung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sensomotorisches Defizit
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5152

Werteliste, ob und ggf. wo sensomotorische Defizite vorliegen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SensomotorDefizit |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Sensomotorisches Defizit](ValueSet-aktin-vs-sensomotorisches-defizit.md) | 2.16.840.1.113883.2.6.60.9.11.59 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Sensomotorisches Defizit](CodeSystem-aktin-cs-sensomotorisches-defizit.md) |
| keine | 00 | keine | [Sensomotorisches Defizit](CodeSystem-aktin-cs-sensomotorisches-defizit.md) |
| HWS | 01 | HWS | [Sensomotorisches Defizit](CodeSystem-aktin-cs-sensomotorisches-defizit.md) |
| BWS, LWS | 02 | BWS, LWS | [Sensomotorisches Defizit](CodeSystem-aktin-cs-sensomotorisches-defizit.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Sensomotorisches Defizit](CodeSystem-aktin-cs-sensomotorisches-defizit.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SensomotorDefizit | Sensomotorisches Defizit | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Amputation
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5153

Werteliste, ob und ggf. wo Amputationsverletzungen vorliegen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Amputation |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Amputation](ValueSet-aktin-vs-amputation.md) | 2.16.840.1.113883.2.6.60.9.11.60 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Amputation](CodeSystem-aktin-cs-amputation.md) |
| keine | 00 | keine | [Amputation](CodeSystem-aktin-cs-amputation.md) |
| Arm | 01 | Arm | [Amputation](CodeSystem-aktin-cs-amputation.md) |
| Bein | 02 | Bein | [Amputation](CodeSystem-aktin-cs-amputation.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Amputation](CodeSystem-aktin-cs-amputation.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Amputation | Amputation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallart (Zusatz)
0..1 Roptionaleinmalklinisch · Priorität 3Kode5154

Werteliste zum Unfallhergang

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallhergang2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallart](ValueSet-aktin-vs-unfallart.md) | 2.16.840.1.113883.2.6.60.9.11.61 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Fraktur von > 2 gr. Röhrenknochen | 01 | Fraktur von > 2 gr. Röhrenknochen | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Verätzung | 02 | Verätzung | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Einklemmung | 03 | Einklemmung | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Inhalationstrauma | 04 | Inhalationstrauma | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Elektrounfall | 05 | Elektrounfall | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| (Beinahe-)Ertrinken | 06 | (Beinahe-)Ertrinken | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Tauchunfall | 07 | Tauchunfall | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |
| Hochrasanztrauma | 08 | Hochrasanztrauma | [Unfallart](CodeSystem-aktin-cs-unfallart.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallhergang2 | Unfallart (Zusatz) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Verletzung
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5155

Text, Zeichenlimit 200

Raum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren "sonstigen" Verletzung

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VerletzungenSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VerletzungenSonstige | Sonstige Verletzung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Gewalteinwirkung
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5156

Text, Zeichenlimit 200

Raum zur Erfassung einer bei den strukturierten Verletzungen nicht wählbaren "sonstigen" Gewalteinwirkung

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GewaltSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GewaltSonstige | Sonstige Gewalteinwirkung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Scores
1..1 Rerforderlicheinmal2 Elemente5157

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

UND EinsatzArt NICHT (05 ODER 07 ODER 10)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Scores |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Scores | Scores | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

NACA-Score
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5158

Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.

Kommentar

Wenn Kapitel "Scores" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NACAScore |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Scores |
| DIVI-Kapitel | Erstdiagnosen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [NACA-Score](ValueSet-aktin-vs-naca-score.md) | 2.16.840.1.113883.2.6.60.9.11.62 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| geringfügige Störung | 01 | geringfügige Störung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| ambulante Abklärung | 02 | ambulante Abklärung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| stationäre Behandlung | 03 | stationäre Behandlung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| akute Lebensgefahr nicht auszuschließen | 04 | akute Lebensgefahr nicht auszuschließen | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| akute Lebensgefahr | 05 | akute Lebensgefahr | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| primär erfolgreiche Reanimation | 06 | primär erfolgreiche Reanimation | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| Tod | 07 | Tod | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NACAScore | NACA-Score | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

M-NACA-Score (berechnet)
0..1 RoptionaleinmalKode5159

M-NACAScore

Objektivierung des NACA Scores.

Soll aus dokumentierten Feldern berechnet werden!

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MNACAScore |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Scores |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [M-NACA Score](ValueSet-aktin-vs-m-naca-score.md) | 2.16.840.1.113883.2.6.60.9.11.63 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| leichte Störung | 02 | leichte Störung | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| mäßige Störung | 03 | mäßige Störung | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| drohende Lebensgefahr | 04 | drohende Lebensgefahr | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| akute Lebensgefahr | 05 | akute Lebensgefahr | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| erfolgreiche Reanimation | 06 | erfolgreiche Reanimation | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| Biolog. Tod vorliegend - erfolglose Reanimation | 07 | Biolog. Tod vorliegend - erfolglose Reanimation | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| nicht errechenbarAusnahme | 99 | nicht errechenbar | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MNACAScore | M-NACA-Score (berechnet) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Rettungsdienstliche Maßnahmen
1..1 Rerforderlicheinmal38 Elemente5160

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RDMassnahmen |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RDMassnahmen | Rettungsdienstliche Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Atemwegsmaßnahmen
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5161

Airway Maßnahmen

bei vorbestehendem Tracheostoma ohne eigene Maßnahmen soll "keine Maßnahmen durchgeführt" codiert werden

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Airway |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Airway Maßnahmen](ValueSet-aktin-vs-airway-massnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.64 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Maßnahmen durchgeführtAusnahme | -1 | keine Maßnahmen durchgeführt | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Freimachen/Freihalten der Atemwege (z.B. Guedel/WendlTubus)/Absaugen | 01 | Freimachen/Freihalten der Atemwege (z.B. Guedel/WendlTubus)/Absaugen | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Maskenbeatmung unmöglich | 02 | Maskenbeatmung unmöglich | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| supraglott. Atemwegshilfe SGA | 03 | supraglott. Atemwegshilfe SGA | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Atemwegszugang erschwert | 04 | Atemwegszugang erschwert | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Endotrachealtubus | 05 | Endotrachealtubus | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Intubation erschwert, mehr als 2 Versuche | 06 | Intubation erschwert, mehr als 2 Versuche | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Koniotomie/chir. Atemweg | 07 | Koniotomie/chir. Atemweg | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Trachealkanülenwechsel | 08 | Trachealkanülenwechsel | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Sonstige | 98 | Sonstige | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Airway | Atemwegsmaßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemunterstützung und Beatmung
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5162

Atemunterstützung - Beatmung

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemunterst |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Atemunterstützung - Beatmung](ValueSet-aktin-vs-atemunterstuetzung-beatmung.md) | 2.16.840.1.113883.2.6.60.9.11.65 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Atemunterstützung durchgeführtAusnahme | -1 | keine Atemunterstützung durchgeführt | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| Sauerstoffgabe (Sonde/Maske) | 01 | Sauerstoffgabe (Sonde/Maske) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| manuell unterstützte Spontanatmung (Maske/Beutel) | 02 | manuell unterstützte Spontanatmung (Maske/Beutel) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel) | 03 | manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| maschinell unterstützte Maskenbeatmung (NIV) | 04 | maschinell unterstützte Maskenbeatmung (NIV) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| maschinelle invasive Beatmung (unterstützt oder kontrolliert) | 05 | maschinelle invasive Beatmung (unterstützt oder kontrolliert) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| Sonstige | 98 | Sonstige | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemunterst | Atemunterstützung und Beatmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Gefäßzugang
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5163

Medikamentenzugang

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | CirculationZugang |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medikamentenzugang](ValueSet-aktin-vs-medikamentenzugang.md) | 2.16.840.1.113883.2.6.60.9.11.66 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Zugang gelegtAusnahme | -1 | kein Zugang gelegt | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| PVK | 01 | PVK | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| ZVK | 02 | ZVK | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Shaldon- oder anderer großlumiger Katheter | 03 | Shaldon- oder anderer großlumiger Katheter | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| IO Punktion | 04 | IO Punktion | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Zugang vorhanden/durch Andere | 97 | Zugang vorhanden/durch Andere | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Sonstige | 98 | Sonstige | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| CirculationZugang | Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Spezielle Maßnahmen
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5164

Spezielle Maßnahmen

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SpezMassn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Spezielle Maßnahmen](ValueSet-aktin-vs-spezielle-massnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.67 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine speziellen Maßnahmen durchgeführtAusnahme | -1 | keine speziellen Maßnahmen durchgeführt | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kühlung lokal | 01 | Kühlung lokal | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kühlung systemisch | 02 | Kühlung systemisch | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Wärmemanagement | 03 | Wärmemanagement | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Entbindung | 04 | Entbindung | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Neugeborenenversorgung | 05 | Neugeborenenversorgung | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Krisenintervention | 06 | Krisenintervention | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kardioversion | 07 | Kardioversion | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Notfallnarkose | 08 | Notfallnarkose | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Tourniquet | 09 | Tourniquet | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Hämostyptica | 10 | Hämostyptica | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Thoraxdrainage/Entlastungspunktion | 11 | Thoraxdrainage/Entlastungspunktion | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Thorakotomie | 12 | Thorakotomie | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| REBOA (resuscitative endovascular balloon occlusion of the aorta) | 13 | REBOA (resuscitative endovascular balloon occlusion of the aorta) | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Sonstige | 98 | Sonstige | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SpezMassn | Spezielle Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

12-Kanal-EKG
0..* Roptionalwiederholbarklinisch · Priorität 2Kode5165

Dokumentation eines 12-Kanal-EKGs

Pflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese

Kommentar

Pflicht wenn:

Diagnose ENTHÄLT (1201 ODER 1202 ODER 1203 ODER 1204)

Wenn EKG12Kanal Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKG12Kanal |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [12-Kanal-EKG](ValueSet-aktin-vs-12-kanal-ekg.md) | 2.16.840.1.113883.2.6.60.9.11.68 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein 12-Kanal-EKG durchgeführtAusnahme | -1 | kein 12-Kanal-EKG durchgeführt | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| durch eigenes RM vor Ort | 01 | durch eigenes RM vor Ort | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| durch Andere | 02 | durch Andere | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| telemetrische Übermittlung an Zielklinik | 03 | telemetrische Übermittlung an Zielklinik | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| nicht durchführbarAusnahme | 04 | nicht durchführbar | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKG12Kanal | 12-Kanal-EKG | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Medizintechnik
1..* Rerforderlichwiederholbarklinisch · Priorität 3Kode5166

Medizintechnik

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Medizintechnik |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medizintechnik](ValueSet-aktin-vs-medizintechnik.md) | 2.16.840.1.113883.2.6.60.9.11.69 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Medizintechnik eingesetztAusnahme | -1 | keine Medizintechnik eingesetzt | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| invasive RR-Messung | 01 | invasive RR-Messung | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| ZVD | 02 | ZVD | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| ICP | 03 | ICP | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Ultraschall (Sono/Echo) | 04 | Ultraschall (Sono/Echo) | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Notfallpacer | 05 | Notfallpacer | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Spritzenpumpe(n) | 06 | Spritzenpumpe(n) | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Videolaryngoskopie | 07 | Videolaryngoskopie | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Transportinkubator | 08 | Transportinkubator | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Sonstige | 98 | Sonstige | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Medizintechnik | Medizintechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lagerung und Rettungstechnik
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5167

Lagerungs- und Rettungstechnik

Mit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LagTrans |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lagerungs- und Rettungstechnik](ValueSet-aktin-vs-lagerungs-und-rettungstechnik.md) | 2.16.840.1.113883.2.6.60.9.11.70 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Lagerungs- und RettungstechnikAusnahme | -1 | keine Lagerungs- und Rettungstechnik | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| OK Hochlagerung | 01 | OK Hochlagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Flachlagerung | 02 | Flachlagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Schocklagerung | 03 | Schocklagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| stabile Seitenlage | 04 | stabile Seitenlage | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| sitzender Transport | 05 | sitzender Transport | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Cervicalstütze/HWS-Immobilisation | 06 | Cervicalstütze/HWS-Immobilisation | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Spineboard | 07 | Spineboard | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Schaufeltrage | 08 | Schaufeltrage | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Vakuummatratze | 09 | Vakuummatratze | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| (Extremitäten-)Schienung | 10 | (Extremitäten-)Schienung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Reposition | 11 | Reposition | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Verband | 12 | Verband | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Beckenschlinge | 13 | Beckenschlinge | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Sonstige | 98 | Sonstige | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LagTrans | Lagerung und Rettungstechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eigenverantwortliche heilkundliche Maßnahmen
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5168

Durchführung heilkundlicher Maßnahmen

Hiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint

Kommentar

Pflicht wenn:

Protokolltyp GLEICH RD UND DokRM GLEICH (02 ODER 15)

Wenn DurchfHeilkundlMassn Pflicht, dann ist -2 unzulässig.

Kombinationen mit 03 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DurchfHeilkundlMassn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [ja, Medikamentengabe / ja, Maßnahmen / nein](ValueSet-aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) | 2.16.840.1.113883.2.6.60.9.11.71 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ja, Medikamentengabe | 01 | ja, Medikamentengabe | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |
| ja, Maßnahmen | 02 | ja, Maßnahmen | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |
| nein | 03 | nein | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DurchfHeilkundlMassn | Eigenverantwortliche heilkundliche Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Behandlungspfad
0..* RoptionalwiederholbarKode5169

Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)

Kommentar

Pflicht wenn:

Protokolltyp GLEICH RD UND DurchfHeilkundlMassn GLEICH (01 ODER 02)

Wenn Behandlungspfad Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Behandlungspfad |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | RDMassnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Behandlungspfad | Behandlungspfad | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemwegsmaßnahmen (Detail)
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5170

Werteliste zu erweiterten Airway-Massnahmen (in Ergänzung zu Feld Airway)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Airway2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Airway Maßnahmen2](ValueSet-aktin-vs-airway-massnahmen2.md) | 2.16.840.1.113883.2.6.60.9.11.72 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Maßnahmen durchgeführtAusnahme | -1 | keine Maßnahmen durchgeführt | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| mechanisches Freimachen/Freihalten der Atemwege | 01 | mechanisches Freimachen/Freihalten der Atemwege | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Absaugen | 02 | Absaugen | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Präoxygenieren | 03 | Präoxygenieren | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Wendl-Tubus | 04 | Wendl-Tubus | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Guedel-Tubus | 05 | Guedel-Tubus | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Larynxmaske | 06 | Larynxmaske | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Larynxtubus | 07 | Larynxtubus | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Endotracheale Intubation oral | 08 | Endotracheale Intubation oral | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Endotracheale Intubation nasal | 09 | Endotracheale Intubation nasal | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |
| Sonstige | 98 | Sonstige | [Airway Maßnahmen2](CodeSystem-aktin-cs-airway-massnahmen2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Airway2 | Atemwegsmaßnahmen (Detail) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Tubusgröße
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5171

Zahl, in mm, Format nn.n

Größe des Endotrachealtubus, falls dieser zur Anwendung kam (bei mehreren Intubationsversuchen wird der Tubus, der zur Beatmung endotracheal verblieb, genommen)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| | |
| :--- | :--- |
| mm | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EndotrachealGroesse |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EndotrachealGroesse | Tubusgröße | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sauerstoff (l/min)
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5172

Zahl, in Liter, Format nn.n

Applizierte Menge Sauerstoff in Litern/Minute, falls dieser zur Anwendung kam

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| | |
| :--- | :--- |
| L/min | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SauerstoffgabeLiterMin |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SauerstoffgabeLiterMin | Sauerstoff (l/min) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Intubationsversuche
0..1 Roptionaleinmalklinisch · Priorität 3Zähler5173

Zahl, Format nn

Anzahl Intubationsversuche, falls intubiert wurde

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 99 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | IntubationVersuchAnzahl |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| IntubationVersuchAnzahl | Anzahl Intubationsversuche | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vorhandene Zugänge
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5174

Werteliste der bereits liegenden Zugänge

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | CirculationZugang2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Circulation Zugang2](ValueSet-aktin-vs-circulation-zugang2.md) | 2.16.840.1.113883.2.6.60.9.11.73 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Maßnahmen durchgeführtAusnahme | -1 | keine Maßnahmen durchgeführt | [Circulation Zugang2](CodeSystem-aktin-cs-circulation-zugang2.md) |
| PVK vorhanden | 01 | PVK vorhanden | [Circulation Zugang2](CodeSystem-aktin-cs-circulation-zugang2.md) |
| ZVK vorhanden | 02 | ZVK vorhanden | [Circulation Zugang2](CodeSystem-aktin-cs-circulation-zugang2.md) |
| IO vorhanden | 03 | IO vorhanden | [Circulation Zugang2](CodeSystem-aktin-cs-circulation-zugang2.md) |
| Transnasal-Applikator | 04 | Transnasal-Applikator | [Circulation Zugang2](CodeSystem-aktin-cs-circulation-zugang2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| CirculationZugang2 | Vorhandene Zugänge | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einzelner Gefäßzugang
0..* Roptionalwiederholbar8 Elemente5283

Ein einzelner Gefäßzugang mit Art, Ort, Seite, Größe und Anzahl. Die Gruppe wird je Zugang wiederholt.

Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt die Angaben zum Gefäßzugang als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt.

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GefaesszugangEintrag |

Quelle:
AKTIN-Modellierung in ART-DECOR, Ergänzung zur Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GefaesszugangEintrag | Einzelner Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Art Gefäßzugang
0..1 Roptionaleinmalklinisch · Priorität 3Kode5175

Werteliste der vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangArt |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zugang Art](ValueSet-aktin-vs-zugang-art.md) | 2.16.840.1.113883.2.6.60.9.11.74 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| PVK | 01 | PVK | [Zugang Art](CodeSystem-aktin-cs-zugang-art.md) |
| ZVK | 02 | ZVK | [Zugang Art](CodeSystem-aktin-cs-zugang-art.md) |
| intraossär | 03 | intraossär | [Zugang Art](CodeSystem-aktin-cs-zugang-art.md) |
| arteriell | 04 | arteriell | [Zugang Art](CodeSystem-aktin-cs-zugang-art.md) |
| Sonstige | 98 | Sonstige | [Zugang Art](CodeSystem-aktin-cs-zugang-art.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangArt | Art Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Art Gefäßzugang, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5176

Text, Zeichenlimit 50

Name eines in der Werteliste nicht aufgeführten, vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß- Zuganges

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangArtSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangArtSonstige | Art Gefäßzugang, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ort Gefäßzugang
0..1 Roptionaleinmalklinisch · Priorität 3Kode5177

Werteliste der Orte, an denen die vom Dokumentierenden bzw. in seiner Verantwortung gelegten Gefäß-Zugänge in den Patienten eingebracht wurden

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangOrt |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zugang Ort](ValueSet-aktin-vs-zugang-ort.md) | 2.16.840.1.113883.2.6.60.9.11.75 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Handrücken | 01 | Handrücken | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Unterarm | 02 | Unterarm | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Ellenbeuge | 03 | Ellenbeuge | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Oberarm | 04 | Oberarm | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Hals | 05 | Hals | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Kopf | 06 | Kopf | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Bein | 07 | Bein | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Fuss | 08 | Fuss | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| V. basilica/cephalica | 09 | V. basilica/cephalica | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| V. subclavia | 10 | V. subclavia | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| V. jugularis int. | 11 | V. jugularis int. | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| V. jugularis ext. | 12 | V. jugularis ext. | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| V. femoralis | 13 | V. femoralis | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Tibia proximal | 14 | Tibia proximal | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Tibia distal | 15 | Tibia distal | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Humerus proximal | 16 | Humerus proximal | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Sternum | 17 | Sternum | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| A. radialis | 18 | A. radialis | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| A. femoralis | 19 | A. femoralis | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |
| Sonstige | 98 | Sonstige | [Zugang Ort](CodeSystem-aktin-cs-zugang-ort.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangOrt | Ort Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ort Gefäßzugang, sonstiger
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5178

Text, Zeichenlimit 50

Name eines Ortes, der in der Liste der Gefäß-Zugangs-Lokalisation nicht aufgeführt wird, an dem vom Dokumentierenden bzw. in seiner Verantwortung ein Gefäß-Zugänge gelegt wurde

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangOrtSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangOrtSonstige | Ort Gefäßzugang, sonstiger | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Seite Gefäßzugang
0..1 Roptionaleinmalklinisch · Priorität 3Kode5179

Körperseite an der der Zugang eingebracht wurde bei unpaariger Zugangsoption (z.B. Kopf) wird 03 gewählt

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangSeite |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zugang Seite](ValueSet-aktin-vs-zugang-seite.md) | 2.16.840.1.113883.2.6.60.9.11.76 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| links | 01 | links | [Zugang Seite](CodeSystem-aktin-cs-zugang-seite.md) |
| rechts | 02 | rechts | [Zugang Seite](CodeSystem-aktin-cs-zugang-seite.md) |
| keine Seite | 03 | keine Seite | [Zugang Seite](CodeSystem-aktin-cs-zugang-seite.md) |
| unbekanntAusnahme | 97 | unbekannt | [Zugang Seite](CodeSystem-aktin-cs-zugang-seite.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangSeite | Seite Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Größe Gefäßzugang
0..1 Roptionaleinmalklinisch · Priorität 3Kode5180

Größe des dokumentierten Zuganges

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangGroesse |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zugang Größe](ValueSet-aktin-vs-zugang-groesse.md) | 2.16.840.1.113883.2.6.60.9.11.77 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| 24G | 01 | 24G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 22G | 02 | 22G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 20G | 03 | 20G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 18G | 04 | 18G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 18G kurz | 05 | 18G kurz | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 17G | 06 | 17G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 16G | 07 | 16G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 14G | 08 | 14G | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 15mm | 09 | 15mm | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 25mm | 10 | 25mm | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| 45mm | 11 | 45mm | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |
| Sonstige | 98 | Sonstige | [Zugang Größe](CodeSystem-aktin-cs-zugang-groesse.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangGroesse | Größe Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Größe Gefäßzugang, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5181

Text, Zeichenlimit: 50, Einheit: G (Durchmesser)

Größe des dokumentierten Zuganges falls in der Liste ZugangGröße nicht aufgeführt

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 50 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangGroesseSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangGroesseSonstige | Größe Gefäßzugang, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Gefäßzugänge
0..1 Roptionaleinmalklinisch · Priorität 3Zähler5182

Zahl, Format nn

Anzahl vom Dokumentierenden gelegte Zugänge insgesamt

Kommentar

* gemeinsame Wertepaare Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 99 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangAnzahl |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangAnzahl | Anzahl Gefäßzugänge | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Zugang erschwert
0..1 Roptionaleinmalklinisch · Priorität 3Kode5183

Werteliste zum erschwerten endotrachealzugang

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZugangErschwert |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zugang erschwert](ValueSet-aktin-vs-zugang-erschwert.md) | 2.16.840.1.113883.2.6.60.9.11.78 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Zugang erschwert | 01 | Zugang erschwert | [Zugang erschwert](CodeSystem-aktin-cs-zugang-erschwert.md) |
| mehr als 2 Versuche | 02 | mehr als 2 Versuche | [Zugang erschwert](CodeSystem-aktin-cs-zugang-erschwert.md) |
| unmöglich - Verfahrenswechsel | 03 | unmöglich - Verfahrenswechsel | [Zugang erschwert](CodeSystem-aktin-cs-zugang-erschwert.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZugangErschwert | Zugang erschwert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beatmungsform
0..1 Roptionaleinmalklinisch · Priorität 3Kode5184

Werteliste zur Art der Beatmung

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Beatmung |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beatmung](ValueSet-aktin-vs-beatmung.md) | 2.16.840.1.113883.2.6.60.9.11.79 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Maßnahmen durchgeführtAusnahme | -1 | keine Maßnahmen durchgeführt | [Beatmung](CodeSystem-aktin-cs-beatmung.md) |
| Manuell | 01 | Manuell | [Beatmung](CodeSystem-aktin-cs-beatmung.md) |
| Maschinell kontrolliert | 02 | Maschinell kontrolliert | [Beatmung](CodeSystem-aktin-cs-beatmung.md) |
| Maschinell assistiert | 03 | Maschinell assistiert | [Beatmung](CodeSystem-aktin-cs-beatmung.md) |
| NIV | 04 | NIV | [Beatmung](CodeSystem-aktin-cs-beatmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Beatmung | Beatmungsform | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

FiO₂ maximal
0..1 Roptionaleinmalklinisch · Priorität 3Dezimalzahl5185

Zahl

maximale O2-Konzentration bei Beatmung während des Einsatzes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Dezimalzahl

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeatmungFiO2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeatmungFiO2 | FiO₂ maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beatmungsfrequenz maximal
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5186

Zahl

Maximale Atemfrequenz bei Beatmung (assistiert oder kontrolliert) während des Einsatzes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeatmungAF |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeatmungAF | Beatmungsfrequenz maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemminutenvolumen maximal
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5187

Zahl, L/Min

Maximales Atemminutenvolumen bei Beatmung während des Einsatzes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| L/min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeatmungAMV |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeatmungAMV | Atemminutenvolumen maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

PEEP maximal
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5188

Zahl, mBar

Maximaler PEEP bei Beatmung während des Einsatzes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| mbar |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeatmungPEEP |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeatmungPEEP | PEEP maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Spitzendruck maximal
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5189

Zahl, mBar

Maximaler Spitzendruck bei Beatmung während des Einsatzes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| |
| :--- |
| mbar |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeatmungPmax |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeatmungPmax | Spitzendruck maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Art des Defibrillators
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5190

Werteliste für die Art der eingesetzten Defibrillatoren

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DefiArtGeraet |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Defi Geräteart](ValueSet-aktin-vs-defi-geraeteart.md) | 2.16.840.1.113883.2.6.60.9.11.80 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Defibrillation | 01 | Defibrillation | [Defi Geräteart](CodeSystem-aktin-cs-defi-geraeteart.md) |
| Kardioversion | 02 | Kardioversion | [Defi Geräteart](CodeSystem-aktin-cs-defi-geraeteart.md) |
| Defi | 03 | Defi | [Defi Geräteart](CodeSystem-aktin-cs-defi-geraeteart.md) |
| AED | 04 | AED | [Defi Geräteart](CodeSystem-aktin-cs-defi-geraeteart.md) |
| publicAED | 05 | publicAED | [Defi Geräteart](CodeSystem-aktin-cs-defi-geraeteart.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DefiArtGeraet | Art des Defibrillators | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt erster Schock
0..1 Roptionaleinmalklinisch · Priorität 3Datum/Zeit5191

Angabe von Datum und Uhrzeit

Zeitpunkt der ersten Schockapplikation

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DefiSchockZ1 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DefiSchockZ1 | Zeitpunkt erster Schock | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Schocks
0..1 Roptionaleinmalklinisch · Priorität 3Zähler5192

Zahl, Format nn

Anzahl der abgegebenen Schocks (Kardioversion plus Defibrillation)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 99 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DefiSchockAnzahl |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DefiSchockAnzahl | Anzahl Schocks | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Energie maximal
0..1 Roptionaleinmalklinisch · Priorität 3Quantität5193

Zahl, Format nnn

Maximale Energie der abgegebenen Schocks

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 10 | 500 | J |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DefiSchockEnergie |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DefiSchockEnergie | Energie maximal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Weitere Maßnahmen
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5194

Weitere durchgeführte Maßnahmen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MassnahmenWeitere |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [weitere Massnahmen](ValueSet-aktin-vs-weitere-massnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.81 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Impella | 01 | Impella | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| IABP | 02 | IABP | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| ECMO | 03 | ECMO | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Thoraxdrainage rechts | 04 | Thoraxdrainage rechts | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Thoraxdrainage links | 05 | Thoraxdrainage links | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Entlastungspunktion rechts | 06 | Entlastungspunktion rechts | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Entlastungspunktion links | 07 | Entlastungspunktion links | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Thorakotomie | 08 | Thorakotomie | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Thoraxverschlusspflaster | 09 | Thoraxverschlusspflaster | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Magensonde | 10 | Magensonde | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| Blasenkatheter | 11 | Blasenkatheter | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |
| besondere Hygienemaßnahmen | 12 | besondere Hygienemaßnahmen | [weitere Massnahmen](CodeSystem-aktin-cs-weitere-massnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MassnahmenWeitere | Weitere Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lagerung, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5195

Text, Zeichenlimit 200

Lagerungsmethoden bzw. eingesetzte Lagerungshilfsmitteln

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MassnahmenLagerungSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MassnahmenLagerungSonstige | Lagerung, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Spritzenpumpen
0..1 Roptionaleinmalklinisch · Priorität 3Zähler5196

Zahl, Format nn

Anzahl eingesetzter Spritzenpumpen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 99 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MassnahmenSpritzenpumpenAnzahl |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MassnahmenSpritzenpumpenAnzahl | Anzahl Spritzenpumpen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige Maßnahmen
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5197

Text, Zeichenlimit 200

Weitere eingesetzte Massnahmen, die in den Wertelsiten und Feldern im Massnahmen-Kapitel nicht vorgesehen sind.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MassnahmenSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MassnahmenSonstige | Sonstige Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Heilkundliche Maßnahmen (Freitext)
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5198

Text, Zeichenlimit 200

Medikation, die im Rahmen der Durchführung heilkundlicher Maßnahmen vom Rettungsdienst ohne Arzt gegeben wurde

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DurchfHeilkundlMassnText |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DurchfHeilkundlMassnText | Heilkundliche Maßnahmen (Freitext) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Medikamentöse Therapie
1..1 Rerforderlicheinmal6 Elemente5199

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MedikamentoeseTherapie |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MedikamentoeseTherapie | Medikamentöse Therapie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einzelne Medikamentengabe
1..* Rerforderlichwiederholbar2 Elemente5281

Eine einzelne Medikamentengabe: das Medikament mit Applikationsweg und die zugehörige Dosis. Die Gruppe wird je Medikament wiederholt.

Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MedikamentengabeEintrag |

Quelle:
AKTIN-Modellierung in ART-DECOR, Ergänzung zur Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MedikamentengabeEintrag | Einzelne Medikamentengabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Medikamente
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5200

Medikamentencodes für Art des Medikaments und Applikationsweg

Nur einsatzrelevante Medikamente dokumentieren.

Auch eine Vorbehandlung durch Andere soll dokumentiert werden, da diese für verschiedene Indikatoren relevant sein kann (für jede Medikamenten-Gruppe separat dokumentierbar).

Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

Kommentar

Wenn Kapitel "MedikamentoeseTherapie" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 999999 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Medikamentengabe |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | MedikamentoeseTherapie |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medikamente](ValueSet-aktin-vs-medikamente.md) | 2.16.840.1.113883.2.6.60.9.11.82 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Fentanyl i.v. | 1001iv | Fentanyl i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl i.o. | 1001io | Fentanyl i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl i.m. | 1001im | Fentanyl i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl s.c. | 1001sc | Fentanyl s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl nasal | 1001nl | Fentanyl nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl sublingual/bukkal | 1001sl | Fentanyl sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl transdermal | 1001td | Fentanyl transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.v. | 1002iv | Morphin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.o. | 1002io | Morphin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.m. | 1002im | Morphin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin s.c. | 1002sc | Morphin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin nasal | 1002nl | Morphin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin oral | 1002po | Morphin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin transdermal | 1002td | Morphin transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.v. | 1003iv | Piritramid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.o. | 1003io | Piritramid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.m. | 1003im | Piritramid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid s.c. | 1003sc | Piritramid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil i.v. | 1004iv | Sufentanil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil i.o. | 1004io | Sufentanil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil nasal | 1004nl | Sufentanil nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil sublingual/bukkal | 1004sl | Sufentanil sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.v. | 1005iv | anderes Opioid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.o. | 1005io | anderes Opioid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.m. | 1005im | anderes Opioid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid s.c. | 1005sc | anderes Opioid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid nasal | 1005nl | anderes Opioid nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid oral | 1005po | anderes Opioid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid sublingual/bukkal | 1005sl | anderes Opioid sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid rektal | 1005rl | anderes Opioid rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid transdermal | 1005td | anderes Opioid transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol i.v. | 1006iv | Metamizol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol i.o. | 1006io | Metamizol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol oral | 1006po | Metamizol oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol i.v. | 1007iv | Paracetamol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol i.o. | 1007io | Paracetamol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol oral | 1007po | Paracetamol oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol rektal | 1007rl | Paracetamol rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon i.v. | 1008iv | Oxycodon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon i.o. | 1008io | Oxycodon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon s.c. | 1008sc | Oxycodon s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon oral | 1008po | Oxycodon oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon sublingual/bukkal | 1008sl | Oxycodon sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.v. | 1009iv | Ketamin/Esketamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.o. | 1009io | Ketamin/Esketamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.m. | 1009im | Ketamin/Esketamin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin s.c. | 1009sc | Ketamin/Esketamin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin nasal | 1009nl | Ketamin/Esketamin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin inhalativ | 1009ih | Ketamin/Esketamin inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin rektal | 1009rl | Ketamin/Esketamin rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) i.v. | 1010iv | NSAID (z.B. Ibuprofen, Diclofenac) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) i.o. | 1010io | NSAID (z.B. Ibuprofen, Diclofenac) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) oral | 1010po | NSAID (z.B. Ibuprofen, Diclofenac) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) rektal | 1010rl | NSAID (z.B. Ibuprofen, Diclofenac) rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lokalanästhetikum (z.B. Lidocain) s.c. | 1011sc | Lokalanästhetikum (z.B. Lidocain) s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lokalanästhetikum (z.B. Lidocain) transdermal | 1011td | Lokalanästhetikum (z.B. Lidocain) transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Analgetika (sämtliche Applikationsformen) | 1097xx | vorbehandelt mit Analgetika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.v. | 1098iv | sonstiges Analgetikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.o. | 1098io | sonstiges Analgetikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.m. | 1098im | sonstiges Analgetikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum s.c. | 1098sc | sonstiges Analgetikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum nasal | 1098nl | sonstiges Analgetikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum inhalativ | 1098ih | sonstiges Analgetikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum oral | 1098po | sonstiges Analgetikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum sublingual/bukkal | 1098sl | sonstiges Analgetikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum rektal | 1098rl | sonstiges Analgetikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum transdermal | 1098td | sonstiges Analgetikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker i.v. | 1101iv | Betablocker i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker i.o. | 1101io | Betablocker i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker oral | 1101po | Betablocker oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron i.v. | 1102iv | Amiodaron i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron i.o. | 1102io | Amiodaron i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron oral | 1102po | Amiodaron oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Adenosin i.v. | 1103iv | Adenosin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Adenosin i.o. | 1103io | Adenosin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin i.v. | 1104iv | Atropin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin i.o. | 1104io | Atropin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil i.v. | 1105iv | Verapamil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil i.o. | 1105io | Verapamil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil oral | 1105po | Verapamil oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ajmalin i.v. | 1106iv | Ajmalin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ajmalin i.o. | 1106io | Ajmalin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Digitalisglykosid i.v. | 1107iv | Digitalisglykosid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Digitalisglykosid i.o. | 1107io | Digitalisglykosid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lidocain i.v. | 1108iv | Lidocain i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lidocain i.o. | 1108io | Lidocain i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen) | 1197xx | vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.v. | 1198iv | sonstiges Antiarrhythmikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.o. | 1198io | sonstiges Antiarrhythmikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.m. | 1198im | sonstiges Antiarrhythmikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum s.c. | 1198sc | sonstiges Antiarrhythmikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum nasal | 1198nl | sonstiges Antiarrhythmikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum inhalativ | 1198ih | sonstiges Antiarrhythmikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum oral | 1198po | sonstiges Antiarrhythmikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum sublingual/bukkal | 1198sl | sonstiges Antiarrhythmikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum rektal | 1198rl | sonstiges Antiarrhythmikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum transdermal | 1198td | sonstiges Antiarrhythmikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil i.v. | 1201iv | Flumazenil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil i.o. | 1201io | Flumazenil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil nasal | 1201nl | Flumazenil nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Carbo medicinalis (Kohle) oral | 1202po | Carbo medicinalis (Kohle) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.v. | 1203iv | Naloxon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.o. | 1203io | Naloxon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.m. | 1203im | Naloxon i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon s.c. | 1203sc | Naloxon s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon nasal | 1203nl | Naloxon nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Physostigmin i.v. | 1204iv | Physostigmin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Physostigmin i.o. | 1204io | Physostigmin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin (als Antidot) i.v. | 1205iv | Atropin (als Antidot) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin (als Antidot) i.o. | 1205io | Atropin (als Antidot) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Obidoxim i.v. | 1206iv | Obidoxim i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Obidoxim i.o. | 1206io | Obidoxim i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Hydroxocobalamin i.v. | 1207iv | Hydroxocobalamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Hydroxocobalamin i.o. | 1207io | Hydroxocobalamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumthiosulfat i.v. | 1208iv | Natriumthiosulfat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumthiosulfat i.o. | 1208io | Natriumthiosulfat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 4-Dimethylaminophenol (4-DMAP) i.v. | 1209iv | 4-Dimethylaminophenol (4-DMAP) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 4-Dimethylaminophenol (4-DMAP) i.o. | 1209io | 4-Dimethylaminophenol (4-DMAP) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Toloniumchlorid (Toluidinblau) i.v. | 1210iv | Toloniumchlorid (Toluidinblau) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Toloniumchlorid (Toluidinblau) i.o. | 1210io | Toloniumchlorid (Toluidinblau) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methylthioniniumchlorid (Methylenblau) i.v. | 1211iv | Methylthioniniumchlorid (Methylenblau) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methylthioniniumchlorid (Methylenblau) i.o. | 1211io | Methylthioniniumchlorid (Methylenblau) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antidota (sämtliche Applikationsformen) | 1297xx | vorbehandelt mit Antidota (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.v. | 1298iv | sonstiges Antidot i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.o. | 1298io | sonstiges Antidot i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.m. | 1298im | sonstiges Antidot i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot s.c. | 1298sc | sonstiges Antidot s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot nasal | 1298nl | sonstiges Antidot nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot inhalativ | 1298ih | sonstiges Antidot inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot oral | 1298po | sonstiges Antidot oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot sublingual/bukkal | 1298sl | sonstiges Antidot sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot rektal | 1298rl | sonstiges Antidot rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot transdermal | 1298td | sonstiges Antidot transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat i.v. | 1301iv | Dimenhydrinat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat i.o. | 1301io | Dimenhydrinat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat oral | 1301po | Dimenhydrinat oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat rektal | 1301rl | Dimenhydrinat rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid i.v. | 1302iv | Metoclopramid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid i.o. | 1302io | Metoclopramid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid oral | 1302po | Metoclopramid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) i.v. | 1303iv | 5HT3 Antagonist (z. B. Ondansetron) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) i.o. | 1303io | 5HT3 Antagonist (z. B. Ondansetron) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) oral | 1303po | 5HT3 Antagonist (z. B. Ondansetron) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) rektal | 1303rl | 5HT3 Antagonist (z. B. Ondansetron) rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antiemetika (sämtliche Applikationsformen) | 1397xx | vorbehandelt mit Antiemetika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.v. | 1398iv | sonstiges Antiemetikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.o. | 1398io | sonstiges Antiemetikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.m. | 1398im | sonstiges Antiemetikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum s.c. | 1398sc | sonstiges Antiemetikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum nasal | 1398nl | sonstiges Antiemetikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum inhalativ | 1398ih | sonstiges Antiemetikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum oral | 1398po | sonstiges Antiemetikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum sublingual/bukkal | 1398sl | sonstiges Antiemetikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum rektal | 1398rl | sonstiges Antiemetikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum transdermal | 1398td | sonstiges Antiemetikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonazepam i.v. | 1401iv | Clonazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonazepam i.o. | 1401io | Clonazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.v. | 1402iv | Diazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.o. | 1402io | Diazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.m. | 1402im | Diazepam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam s.c. | 1402sc | Diazepam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam oral | 1402po | Diazepam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam sublingual/bukkal | 1402sl | Diazepam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam nasal | 1402nl | Diazepam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam rektal | 1402rl | Diazepam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.v. | 1403iv | Lorazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.o. | 1403io | Lorazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.m. | 1403im | Lorazepam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam s.c. | 1403sc | Lorazepam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam oral | 1403po | Lorazepam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam sublingual/bukkal | 1403sl | Lorazepam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam nasal | 1403nl | Lorazepam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam rektal | 1403rl | Lorazepam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.v. | 1404iv | Midazolam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.o. | 1404io | Midazolam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.m. | 1404im | Midazolam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam s.c. | 1404sc | Midazolam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam oral | 1404po | Midazolam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam sublingual/bukkal | 1404sl | Midazolam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam nasal | 1404nl | Midazolam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam rektal | 1404rl | Midazolam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Phenytoin i.v. | 1405iv | Phenytoin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Phenytoin i.o. | 1405io | Phenytoin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Levetiracetam i.v. | 1406iv | Levetiracetam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Levetiracetam i.o. | 1406io | Levetiracetam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen) | 1497xx | vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.v. | 1498iv | sonstiges Sedativum/Antiepileptikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.o. | 1498io | sonstiges Sedativum/Antiepileptikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.m. | 1498im | sonstiges Sedativum/Antiepileptikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum s.c. | 1498sc | sonstiges Sedativum/Antiepileptikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum nasal | 1498nl | sonstiges Sedativum/Antiepileptikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum inhalativ | 1498ih | sonstiges Sedativum/Antiepileptikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum oral | 1498po | sonstiges Sedativum/Antiepileptikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum sublingual/bukkal | 1498sl | sonstiges Sedativum/Antiepileptikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum rektal | 1498rl | sonstiges Sedativum/Antiepileptikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum transdermal | 1498td | sonstiges Sedativum/Antiepileptikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Urapidil i.v. | 1501iv | Urapidil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Urapidil i.o. | 1501io | Urapidil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat i.v. | 1502iv | Glyceroltrinitrat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat i.o. | 1502io | Glyceroltrinitrat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat sublingual/bukkal | 1502sl | Glyceroltrinitrat sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin i.v. | 1503iv | Clonidin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin i.o. | 1503io | Clonidin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin oral | 1503po | Clonidin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen) | 1597xx | vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.v. | 1598iv | sonstiges Antihypertensivum/Vasodilatans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.o. | 1598io | sonstiges Antihypertensivum/Vasodilatans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.m. | 1598im | sonstiges Antihypertensivum/Vasodilatans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans s.c. | 1598sc | sonstiges Antihypertensivum/Vasodilatans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans nasal | 1598nl | sonstiges Antihypertensivum/Vasodilatans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans inhalativ | 1598ih | sonstiges Antihypertensivum/Vasodilatans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans oral | 1598po | sonstiges Antihypertensivum/Vasodilatans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal | 1598sl | sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans rektal | 1598rl | sonstiges Antihypertensivum/Vasodilatans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans transdermal | 1598td | sonstiges Antihypertensivum/Vasodilatans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol i.v. | 1601iv | Salbutamol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol i.o. | 1601io | Salbutamol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol inhalativ | 1601ih | Salbutamol inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol i.v. | 1602iv | Reproterol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol i.o. | 1602io | Reproterol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol inhalativ | 1602ih | Reproterol inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.v. | 1603iv | Ipratropiumbromid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.o. | 1603io | Ipratropiumbromid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.m. | 1603im | Ipratropiumbromid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid s.c. | 1603sc | Ipratropiumbromid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid inhalativ | 1603ih | Ipratropiumbromid inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin i.v. | 1604iv | Theophyllin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin i.o. | 1604io | Theophyllin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin oral | 1604po | Theophyllin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen) | 1697xx | vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.v. | 1698iv | sonstiges Bronchodilatans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.o. | 1698io | sonstiges Bronchodilatans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.m. | 1698im | sonstiges Bronchodilatans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans s.c. | 1698sc | sonstiges Bronchodilatans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans nasal | 1698nl | sonstiges Bronchodilatans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans inhalativ | 1698ih | sonstiges Bronchodilatans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans oral | 1698po | sonstiges Bronchodilatans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans sublingual/bukkal | 1698sl | sonstiges Bronchodilatans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans rektal | 1698rl | sonstiges Bronchodilatans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans transdermal | 1698td | sonstiges Bronchodilatans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Furosemid i.v. | 1701iv | Furosemid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Furosemid i.o. | 1701io | Furosemid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Diuretika (sämtliche Applikationsformen) | 1797xx | vorbehandelt mit Diuretika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.v. | 1798iv | sonstiges Diuretikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.o. | 1798io | sonstiges Diuretikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.m. | 1798im | sonstiges Diuretikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum s.c. | 1798sc | sonstiges Diuretikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum nasal | 1798nl | sonstiges Diuretikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum inhalativ | 1798ih | sonstiges Diuretikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum oral | 1798po | sonstiges Diuretikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum sublingual/bukkal | 1798sl | sonstiges Diuretikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum rektal | 1798rl | sonstiges Diuretikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum transdermal | 1798td | sonstiges Diuretikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.v. | 1801iv | Epinephrin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.o. | 1801io | Epinephrin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.m. | 1801im | Epinephrin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin s.c. | 1801sc | Epinephrin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin nasal | 1801nl | Epinephrin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin inhalativ | 1801ih | Epinephrin inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Norepinephrin i.v. | 1802iv | Norepinephrin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Norepinephrin i.o. | 1802io | Norepinephrin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Cafedrin/Theoadrenalin i.v. | 1803iv | Cafedrin/Theoadrenalin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Cafedrin/Theoadrenalin i.o. | 1803io | Cafedrin/Theoadrenalin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dobutamin i.v. | 1804iv | Dobutamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dobutamin i.o. | 1804io | Dobutamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Vasopressin i.v. | 1805iv | Vasopressin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Vasopressin i.o. | 1805io | Vasopressin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Katecholaminen (sämtliche Applikationsformen) | 1897xx | vorbehandelt mit Katecholaminen (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.v. | 1898iv | sonstige Katecholamine i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.o. | 1898io | sonstige Katecholamine i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.m. | 1898im | sonstige Katecholamine i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine s.c. | 1898sc | sonstige Katecholamine s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine nasal | 1898nl | sonstige Katecholamine nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine inhalativ | 1898ih | sonstige Katecholamine inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine oral | 1898po | sonstige Katecholamine oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine sublingual/bukkal | 1898sl | sonstige Katecholamine sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine rektal | 1898rl | sonstige Katecholamine rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine transdermal | 1898td | sonstige Katecholamine transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason i.v. | 1901iv | Dexametason i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason i.o. | 1901io | Dexametason i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason inhalativ | 1901ih | Dexametason inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon i.v. | 1902iv | Methyl-/Prednisolon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon i.o. | 1902io | Methyl-/Prednisolon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon inhalativ | 1902ih | Methyl-/Prednisolon inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon rektal | 1902rl | Methyl-/Prednisolon rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen) | 1997xx | vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.v. | 1998iv | sonstiges Corticoid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.o. | 1998io | sonstiges Corticoid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.m. | 1998im | sonstiges Corticoid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid s.c. | 1998sc | sonstiges Corticoid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid nasal | 1998nl | sonstiges Corticoid nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid inhalativ | 1998ih | sonstiges Corticoid inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid oral | 1998po | sonstiges Corticoid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid sublingual/bukkal | 1998sl | sonstiges Corticoid sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid rektal | 1998rl | sonstiges Corticoid rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid transdermal | 1998td | sonstiges Corticoid transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.v. | 2001iv | Suxamethonium i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.o. | 2001io | Suxamethonium i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.m. | 2001im | Suxamethonium i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Rocuronium i.v. | 2002iv | Rocuronium i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Rocuronium i.o. | 2002io | Rocuronium i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen) | 2097xx | vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.v. | 2098iv | sonstiges Muskelrelaxans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.o. | 2098io | sonstiges Muskelrelaxans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.m. | 2098im | sonstiges Muskelrelaxans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans s.c. | 2098sc | sonstiges Muskelrelaxans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans nasal | 2098nl | sonstiges Muskelrelaxans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans inhalativ | 2098ih | sonstiges Muskelrelaxans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans oral | 2098po | sonstiges Muskelrelaxans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans sublingual/bukkal | 2098sl | sonstiges Muskelrelaxans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans rektal | 2098rl | sonstiges Muskelrelaxans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans transdermal | 2098td | sonstiges Muskelrelaxans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Etomidat i.v. | 2101iv | Etomidat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Etomidat i.o. | 2101io | Etomidat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Propofol i.v. | 2102iv | Propofol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Propofol i.o. | 2102io | Propofol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiopental i.v. | 2103iv | Thiopental i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiopental i.o. | 2103io | Thiopental i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Narkotika (sämtliche Applikationsformen) | 2197xx | vorbehandelt mit Narkotika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.v. | 2198iv | sonstiges Narkotikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.o. | 2198io | sonstiges Narkotikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.m. | 2198im | sonstiges Narkotikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum s.c. | 2198sc | sonstiges Narkotikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum nasal | 2198nl | sonstiges Narkotikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum inhalativ | 2198ih | sonstiges Narkotikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum oral | 2198po | sonstiges Narkotikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum sublingual/bukkal | 2198sl | sonstiges Narkotikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum rektal | 2198rl | sonstiges Narkotikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum transdermal | 2198td | sonstiges Narkotikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.v. | 2201iv | Haloperidol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.o. | 2201io | Haloperidol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.m. | 2201im | Haloperidol i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.v. | 2202iv | Promethazin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.o. | 2202io | Promethazin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.m. | 2202im | Promethazin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen) | 2297xx | vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.v. | 2298iv | sonstige Psychopharmaka i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.o. | 2298io | sonstige Psychopharmaka i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.m. | 2298im | sonstige Psychopharmaka i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka s.c. | 2298sc | sonstige Psychopharmaka s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka nasal | 2298nl | sonstige Psychopharmaka nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka inhalativ | 2298ih | sonstige Psychopharmaka inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka oral | 2298po | sonstige Psychopharmaka oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka sublingual/bukkal | 2298sl | sonstige Psychopharmaka sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka rektal | 2298rl | sonstige Psychopharmaka rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka transdermal | 2298td | sonstige Psychopharmaka transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin i.v. | 2301iv | UF Heparin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin i.o. | 2301io | UF Heparin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin s.c. | 2301sc | UF Heparin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NM Heparin s.c. | 2302sc | NM Heparin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen) | 2397xx | vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.v. | 2398iv | sonstige Antikoagulanzien i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.o. | 2398io | sonstige Antikoagulanzien i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.m. | 2398im | sonstige Antikoagulanzien i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien s.c. | 2398sc | sonstige Antikoagulanzien s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien oral | 2398po | sonstige Antikoagulanzien oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure i.v. | 2401iv | Acetylsalicylsäure i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure i.o. | 2401io | Acetylsalicylsäure i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure oral | 2401po | Acetylsalicylsäure oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. i.v. | 2402iv | Clopidogrel o.a. i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. i.o. | 2402io | Clopidogrel o.a. i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. oral | 2402po | Clopidogrel o.a. oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen) | 2497xx | vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.v. | 2498iv | sonstige TZ-Aggregationshemmer i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.o. | 2498io | sonstige TZ-Aggregationshemmer i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.m. | 2498im | sonstige TZ-Aggregationshemmer i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer s.c. | 2498sc | sonstige TZ-Aggregationshemmer s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer oral | 2498po | sonstige TZ-Aggregationshemmer oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer sublingual/bukkal | 2498sl | sonstige TZ-Aggregationshemmer sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tenecteplase i.v. | 2601iv | Tenecteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tenecteplase i.o. | 2601io | Tenecteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Alteplase i.v. | 2602iv | Alteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Alteplase i.o. | 2602io | Alteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reteplase i.v. | 2603iv | Reteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reteplase i.o. | 2603io | Reteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen) | 2697xx | vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.v. | 2698iv | sonstiges Thrombolytikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.o. | 2698io | sonstiges Thrombolytikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.m. | 2698im | sonstiges Thrombolytikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum s.c. | 2698sc | sonstiges Thrombolytikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose i.v. | 2501iv | Glukose i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose i.o. | 2501io | Glukose i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose oral | 2501po | Glukose oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) i.v. | 2502iv | H1 Blocker (z.B. Dimetinden) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) i.o. | 2502io | H1 Blocker (z.B. Dimetinden) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) oral | 2502po | H1 Blocker (z.B. Dimetinden) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) i.v. | 2503iv | H2 Blocker (z.B. Ranitidin) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) i.o. | 2503io | H2 Blocker (z.B. Ranitidin) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) oral | 2503po | H2 Blocker (z.B. Ranitidin) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin i.v. | 2504iv | Butylscopolamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin i.o. | 2504io | Butylscopolamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin oral | 2504po | Butylscopolamin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) i.v. | 2505iv | Antibiotikum (z. B. Ceftriaxon) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) i.o. | 2505io | Antibiotikum (z. B. Ceftriaxon) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) oral | 2505po | Antibiotikum (z. B. Ceftriaxon) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden i.v. | 2506iv | Biperiden i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden i.o. | 2506io | Biperiden i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden oral | 2506po | Biperiden oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin i.v. | 2507iv | Oxytocin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin i.o. | 2507io | Oxytocin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin nasal | 2507nl | Oxytocin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) i.v. | 2508iv | Fenoterol (als Tokolytikum) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) i.o. | 2508io | Fenoterol (als Tokolytikum) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) inhalativ | 2508ih | Fenoterol (als Tokolytikum) inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid i.v. | 2509iv | Kaliumchlorid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid i.o. | 2509io | Kaliumchlorid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid oral | 2509po | Kaliumchlorid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat i.v. | 2510iv | Calciumgluconat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat i.o. | 2510io | Calciumgluconat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat transdermal | 2510td | Calciumgluconat transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Magnesiumsulfat i.v. | 2511iv | Magnesiumsulfat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Magnesiumsulfat i.o. | 2511io | Magnesiumsulfat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin i.v. | 2512iv | Insulin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin i.o. | 2512io | Insulin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin s.c. | 2512sc | Insulin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure i.v. | 2513iv | Tranexamsäure i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure i.o. | 2513io | Tranexamsäure i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure nasal | 2513nl | Tranexamsäure nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumhydrogencarbonat i.v. | 2514iv | Natriumhydrogencarbonat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumhydrogencarbonat i.o. | 2514io | Natriumhydrogencarbonat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Erythrozytenkonzentrat i.v. | 2515iv | Erythrozytenkonzentrat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Erythrozytenkonzentrat i.o. | 2515io | Erythrozytenkonzentrat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| FFP i.v. | 2516iv | FFP i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| FFP i.o. | 2516io | FFP i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| PPSB i.v. | 2517iv | PPSB i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| PPSB i.o. | 2517io | PPSB i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fibronogen i.v. | 2518iv | Fibronogen i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fibronogen i.o. | 2518io | Fibronogen i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lyoplasma i.v. | 2519iv | Lyoplasma i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lyoplasma i.o. | 2519io | Lyoplasma i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiamin i.v. | 2520iv | Thiamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiamin i.o. | 2520io | Thiamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Simethicon oral | 2521po | Simethicon oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| abschwellende Nasentropfen (z.B. Xylometazolin) nasal | 2522nl | abschwellende Nasentropfen (z.B. Xylometazolin) nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen) | 2597xx | vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.v. | 2598iv | sonstige Medikamente i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.o. | 2598io | sonstige Medikamente i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.m. | 2598im | sonstige Medikamente i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente s.c. | 2598sc | sonstige Medikamente s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente nasal | 2598nl | sonstige Medikamente nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente inhalativ | 2598ih | sonstige Medikamente inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente oral | 2598po | sonstige Medikamente oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente sublingual/bukkal | 2598sl | sonstige Medikamente sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente rektal | 2598rl | sonstige Medikamente rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente transdermal | 2598td | sonstige Medikamente transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| kein Medikament | 999999 | kein Medikament | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Medikamentengabe | Medikamente | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dosis
0..1 Roptionaleinmalklinisch · Priorität 1Zeichenkette5202

Text, Zeichenlimit 20

Dosis der Medikamentengabe inklusive Einheit

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 20 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MedikamentengabeDosis |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MedikamentengabeDosis | Dosis | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einzelne Infusionsgabe
1..* Rerforderlichwiederholbar2 Elemente5282

Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.

Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | InfusionsgabeEintrag |

Quelle:
AKTIN-Modellierung in ART-DECOR, Ergänzung zur Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| InfusionsgabeEintrag | Einzelne Infusionsgabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Infusionen
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5201

Medikamentencodes für Art der Infusion und Applikationsweg

Nur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

Kommentar

Wenn Kapitel "MedikamentoeseTherapie" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 999999 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Infusionsgabe |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | MedikamentoeseTherapie |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Infusionen](ValueSet-aktin-vs-infusionen.md) | 2.16.840.1.113883.2.6.60.9.11.83 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Isotone Kochsalzlösung i.v. | 3001iv | Isotone Kochsalzlösung i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Isotone Kochsalzlösung i.o. | 3001io | Isotone Kochsalzlösung i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Isotone Kochsalzlösung s.c. | 3001sc | Isotone Kochsalzlösung s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung i.v. | 3002iv | Vollelektrolytlösung i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung i.o. | 3002io | Vollelektrolytlösung i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung s.c. | 3002sc | Vollelektrolytlösung s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| vorbehandelt mit Kristalloid (sämtliche Applikationsformen) | 3097xx | vorbehandelt mit Kristalloid (sämtliche Applikationsformen) | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid i.v. | 3098iv | sonstiges Kristalloid i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid i.o. | 3098io | sonstiges Kristalloid i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid s.c. | 3098sc | sonstiges Kristalloid s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| HÄS i.v. | 3101iv | HÄS i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| HÄS i.o. | 3101io | HÄS i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| SVR/Hyperosmol. NaCl i.v. | 3102iv | SVR/Hyperosmol. NaCl i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| SVR/Hyperosmol. NaCl i.o. | 3102io | SVR/Hyperosmol. NaCl i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Gelatine i.v. | 3103iv | Gelatine i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Gelatine i.o. | 3103io | Gelatine i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| vorbehandelt mit Kolloid (sämtliche Applikationsformen) | 3197xx | vorbehandelt mit Kolloid (sämtliche Applikationsformen) | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige i.v. | 3198iv | sonstige i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige i.o. | 3198io | sonstige i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige s.c. | 3198sc | sonstige s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| keine Infusion | 999999 | keine Infusion | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Infusionsgabe | Infusionen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Infusionsmenge
0..1 Roptionaleinmalklinisch · Priorität 1Zeichenkette5203

Text, Zeichenlimit 20

Menge der Infusionsgabe in ml

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 20 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | InfusionsgabeMenge |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| InfusionsgabeMenge | Infusionsmenge | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Lysetherapie
0..1 Roptionaleinmalklinisch · Priorität 2Kode5204

Werteliste

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Lysetherapie |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ersthelfermaßnahmen](ValueSet-aktin-vs-ersthelfermassnahmen-2.md) | 2.16.840.1.113883.2.6.60.9.11.84 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine LyseAusnahme | -1 | keine Lyse | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen-2.md) |
| Lyse vor Kreislaufstillstand | 01 | Lyse vor Kreislaufstillstand | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen-2.md) |
| Lyse während Kreislaufstillstand | 02 | Lyse während Kreislaufstillstand | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen-2.md) |
| Lyse nach ROSC | 03 | Lyse nach ROSC | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen-2.md) |
| Lysezeitpunkt nicht bekannt | 99 | Lysezeitpunkt nicht bekannt | [Ersthelfermaßnahmen](CodeSystem-aktin-cs-ersthelfermassnahmen-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Lysetherapie | Lysetherapie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beginn Lysetherapie
0..1 Roptionaleinmalklinisch · Priorität 2Datum/Zeit5205

Angabe von Datum und Uhrzeit

Datum und Uhrzeit - wenn Lysetherapiebeginn nicht bekannt leer

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LysetherapieBeginn |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LysetherapieBeginn | Beginn Lysetherapie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Abschlussbefunde bei Transport
1..1 Rerforderlicheinmal34 Elemente5206

Abschlussbefunde bei Transport

Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat. Sofern der dokumentierende NA den Transport nicht begleitet, müssen die Befunde zum Zeitpunkt der Übergabe an das andere Rettungsmittel dokumentiert werden (d.h. für Feld OrtPatUeberg i.d.R. 15 = Einsatzstelle).

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AbschlussBefundeBT |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AbschlussBefundeBT | Abschlussbefunde bei Transport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Bewusstseinslage
1..1 Rerforderlicheinmalklinisch · Priorität 1Kode5207

Bewusstseinslage

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Bewusstsein2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Bewusstseinslage](ValueSet-aktin-vs-bewusstseinslage.md) | 2.16.840.1.113883.2.6.60.9.11.25 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| analgosediert/Narkose | 01 | analgosediert/Narkose | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| wach | 02 | wach | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Ansprache | 03 | reagiert auf Ansprache | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Schmerzreiz | 04 | reagiert auf Schmerzreiz | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| bewusstlos | 05 | bewusstlos | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| Sonstige | 98 | Sonstige | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Bewusstsein2 | Bewusstseinslage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS
1..1 Rerforderlicheinmalklinisch · Priorität 1Zähler5208

Glasgow Coma Scale

Bei Seitendifferenz bessere Seite.

* Wertebereich: 3 bis 15

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 3 | 15 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GlasgowComaScale2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht untersucht / nicht beurteilbar](ValueSet-aktin-vs-nicht-untersucht-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.26 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GlasgowComaScale2 | GCS | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Neurologische Auffälligkeiten
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5209

Neurologische Auffälligkeiten

* sNIHSS-EMS Items und BEFAST werden abgebildet.
* die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00, -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeiten2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Akute neurologische Auffälligkeiten (ZNS, PNS)](ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) | 2.16.840.1.113883.2.6.60.9.11.85 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| keine | 00 | keine | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | 01 | Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | 02 | Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | 03 | Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sehstörung/Doppelbilder | 04 | Sehstörung/Doppelbilder | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | 05 | Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Schluckstörung | 06 | Schluckstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sensibilitätsstörung | 07 | Sensibilitätsstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Gangunsicherheit/Schwindel | 08 | Gangunsicherheit/Schwindel | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Herdblick | 09 | Herdblick | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Übelkeit/Erbrechen | 10 | Übelkeit/Erbrechen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Kopfschmerzen | 11 | Kopfschmerzen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Meningismus | 12 | Meningismus | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Babinski Zeichen | 13 | Babinski Zeichen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Querschnittsymptomatik | 14 | Querschnittsymptomatik | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| gegenüber Erstbefund keine Änderungen | 96 | gegenüber Erstbefund keine Änderungen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sonstige | 98 | Sonstige | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeiten2 | Neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck systolisch
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5210

Systolischer Blutdruck; Messwert in mmHg

Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SystolischerBlutdruck2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SystolischerBlutdruck2 | Blutdruck systolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

EKG-Befund
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5211

EKG-Befund

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig Kombinationen mit -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKGBefund2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [EKG-Befund](ValueSet-aktin-vs-ekg-befund.md) | 2.16.840.1.113883.2.6.60.9.11.29 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein EKG durchgeführtAusnahme | -1 | kein EKG durchgeführt | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sinusrhythmus | 01 | Sinusrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| absolute Arrhythmie | 02 | absolute Arrhythmie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block II | 03 | AV-Block II | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block III | 04 | AV-Block III | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| schmale QRS-Tachykardie | 05 | schmale QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| breite QRS-Tachykardie | 06 | breite QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Kammerflimmern | 07 | Kammerflimmern | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| pulslose elektrische Aktivität | 08 | pulslose elektrische Aktivität | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Asystolie | 09 | Asystolie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schrittmacherrhythmus | 10 | Schrittmacherrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| signifikante ST-Hebungen | 11 | signifikante ST-Hebungen | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schenkelblock | 12 | Schenkelblock | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sonstige | 98 | Sonstige | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| nicht durchführbar/nicht beurteilbarAusnahme | 99 | nicht durchführbar/nicht beurteilbar | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKGBefund2 | EKG-Befund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzfrequenz
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5212

Herzfrequenz; Messwert in /min

Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde).

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Wenn EKGBefund2 GLEICH 09, dann sind Werte GRÖSSER 0 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Herzfrequenz2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.30 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 999 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Herzfrequenz2 | Herzfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemfrequenz
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5213

Atemfrequenz; Messwert in /min

Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute.

* Wertebereich: 0 bis 98

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Wenn Atmung2 GLEICH 08, dann sind Werte GRÖSSER 0 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 98 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemfrequenz2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemfrequenz2 | Atemfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sauerstoffsättigung (SpO₂)
1..1 Rerforderlicheinmalklinisch · Priorität 1Quantität5214

Sauerstoffsättigung; Messwert in %

Dieser Wert wird ggf. unter Sauerstofftherapie gemessen Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 100

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 100 | % |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Sauerstoffsaettigung2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Sauerstoffsaettigung2 | Sauerstoffsättigung (SpO₂) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz (NRS)
1..1 Rerforderlicheinmalklinisch · Priorität 1Zähler5215

Schmerzempfinden nach Numerischer Rating Scala (NRS)

* Wertebereich: 0 bis 10

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 10 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzempfinden2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzempfinden2 | Schmerz (NRS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atmung (klinisch)
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5216

Klinische Befunde Atmung

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atmung2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Klinische Befunde Atmung](ValueSet-aktin-vs-klinische-befunde-atmung.md) | 2.16.840.1.113883.2.6.60.9.11.37 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| unauffällige Spontanatmung | 00 | unauffällige Spontanatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Dyspnoe | 01 | Dyspnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Zyanose | 02 | Zyanose | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Spastik | 03 | Spastik | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Rasselgeräusche | 04 | Rasselgeräusche | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Stridor | 05 | Stridor | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Atemwegsverlegung | 06 | Atemwegsverlegung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Schnappatmung | 07 | Schnappatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Apnoe | 08 | Apnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Beatmung | 09 | Beatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Hyperventilation | 10 | Hyperventilation | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Sonstige | 98 | Sonstige | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atmung2 | Atmung (klinisch) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Psychischer Zustand
1..* Rerforderlichwiederholbarklinisch · Priorität 2Kode5217

Psychischer Zustand

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Psyche2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Psychischer Zustand](ValueSet-aktin-vs-psychischer-zustand.md) | 2.16.840.1.113883.2.6.60.9.11.39 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| unauffällig | 00 | unauffällig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| aggressiv | 01 | aggressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| depressiv | 02 | depressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| wahnhaft | 03 | wahnhaft | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verwirrt | 04 | verwirrt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verlangsamt | 05 | verlangsamt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| manisch | 06 | manisch | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| erregt | 07 | erregt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| ängstlich | 08 | ängstlich | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| suizidal | 09 | suizidal | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| motorisch unruhig | 10 | motorisch unruhig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| Sonstige | 98 | Sonstige | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Psyche2 | Psychischer Zustand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5218

Pupillenweite

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Pupillenweite2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite](ValueSet-aktin-vs-prae-pupillenweite.md) | 2.16.840.1.113883.2.6.60.9.11.40 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits eng | 01 | beidseits eng | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits mittelweit | 02 | beidseits mittelweit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits weit | 03 | beidseits weit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Anisokorie | 04 | Anisokorie | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| entrundet | 05 | entrundet | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Sonstige | 98 | Sonstige | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Pupillenweite2 | Pupillenweite | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5219

Lichtreaktion

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Lichtreaktion2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion](ValueSet-aktin-vs-lichtreaktion.md) | 2.16.840.1.113883.2.6.60.9.11.41 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits prompt | 00 | beidseits prompt | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits träge | 01 | beidseits träge | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits keine | 02 | beidseits keine | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Seitendifferenz | 03 | Seitendifferenz | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Sonstige | 98 | Sonstige | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Lichtreaktion2 | Lichtreaktion | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sondersignal bei Transport
0..1 RoptionaleinmalKode5220

Sondersignal bei Transport:

Sondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 01 ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 02 ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SoSiTransport |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SoSiTransport | Sondersignal bei Transport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Übergabeort
1..1 RerforderlicheinmalKode5221

Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.

15 = Einsatzstelle zutreffend.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | OrtPatUeberg |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ort Patienten-Übergabe](ValueSet-aktin-vs-ort-patienten-uebergabe.md) | 2.16.840.1.113883.2.6.60.9.11.86 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ZNA/INA/PINA | 01 | ZNA/INA/PINA | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| INZ/KINZ | 02 | INZ/KINZ | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Schockraum | 03 | Schockraum | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Intensivstation | 04 | Intensivstation | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Allgemeinstation | 05 | Allgemeinstation | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Herzkatheterlabor (HKL) | 06 | Herzkatheterlabor (HKL) | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Stroke Unit | 07 | Stroke Unit | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| CT | 08 | CT | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| OP direkt | 09 | OP direkt | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Fachambulanz | 10 | Fachambulanz | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Chest Pain Unit (CPU) | 11 | Chest Pain Unit (CPU) | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Kreisssaal | 12 | Kreisssaal | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Arztpraxis | 13 | Arztpraxis | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Notfall-/Bereitschaftspraxis | 14 | Notfall-/Bereitschaftspraxis | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Einsatzstelle | 15 | Einsatzstelle | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Sonstige | 98 | Sonstige | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| OrtPatUeberg | Übergabeort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt Abschlussbefund
0..1 Roptionaleinmalklinisch · Priorität 1Datum/Zeit5222

Angabe von Datum und Uhrzeit

Zeit zu der begonnen wurde, die die abschließenden Werte des Kapitels AbschließendeMesswerteNeuro erfasst wurden

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitWerte2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitWerte2 | Zeitpunkt Abschlussbefund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Neurologischer Verlauf
0..* Roptionalwiederholbarklinisch · Priorität 3Kode5223

Abschließende Werte: Werteliste zum Neurologischen Verlauf

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologieVerlauf |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht untersucht / unverändert / neu erhoben](ValueSet-aktin-vs-neurologie-verlauf.md) | 2.16.840.1.113883.2.6.60.9.11.87 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [nicht untersucht / unverändert / neu erhoben](CodeSystem-aktin-cs-neurologie-verlauf.md) |
| unverändert | 01 | unverändert | [nicht untersucht / unverändert / neu erhoben](CodeSystem-aktin-cs-neurologie-verlauf.md) |
| neu erhoben | 02 | neu erhoben | [nicht untersucht / unverändert / neu erhoben](CodeSystem-aktin-cs-neurologie-verlauf.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologieVerlauf | Neurologischer Verlauf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sonstige neurologische Auffälligkeiten
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5225

Text, Zeichenlimit 200

Abschließende Werte: Text für sonstige neurologische Auffälligkeiten, die im strukturierten Bereich nicht erfasst werden können.

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeitenSonstige2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeitenSonstige2 | Sonstige neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Arm rechts
0..1 Roptionaleinmalklinisch · Priorität 3Kode5226

Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Arm

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungArmRechts2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungArmRechts2 | Kraft Arm rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Arm links
0..1 Roptionaleinmalklinisch · Priorität 3Kode5227

Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Arm

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungArmLinks2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungArmLinks2 | Kraft Arm links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Bein rechts
0..1 Roptionaleinmalklinisch · Priorität 3Kode5228

Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am rechten Bein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungBeinRechts2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungBeinRechts2 | Kraft Bein rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kraft Bein links
0..1 Roptionaleinmalklinisch · Priorität 3Kode5229

Abschließende Werte: GCS-Stadium für Beste motorische Reaktion am linken Bein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ExtremitaetenbewegungBeinLinks2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Extremitätenbewegung](ValueSet-aktin-vs-extremitaetenbewegung.md) | 2.16.840.1.113883.2.6.60.9.11.45 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| keine Bewegung | 00 | keine Bewegung | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| kein Anheben | 01 | kein Anheben | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| einseitiges Absinken | 02 | einseitiges Absinken | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Extremitätenbewegung](CodeSystem-aktin-cs-extremitaetenbewegung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ExtremitaetenbewegungBeinLinks2 | Kraft Bein links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite rechts
0..1 Roptionaleinmalklinisch · Priorität 3Kode5230

Abschließende Werte: Beurteilung der Pupillenweite rechts

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PupillenweiteRechts2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite rechts](ValueSet-aktin-vs-pupillenweite-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.46 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| keine | 00 | keine | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| eng | 01 | eng | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| mittel | 02 | mittel | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| weit | 03 | weit | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| entrundet | 04 | entrundet | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PupillenweiteRechts2 | Pupillenweite rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite links
0..1 Roptionaleinmalklinisch · Priorität 3Kode5231

Abschließende Werte: Beurteilung der Pupillenweite links

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PupillenweiteLinks2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite rechts](ValueSet-aktin-vs-pupillenweite-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.46 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| keine | 00 | keine | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| eng | 01 | eng | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| mittel | 02 | mittel | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| weit | 03 | weit | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| entrundet | 04 | entrundet | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite rechts](CodeSystem-aktin-cs-pupillenweite-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PupillenweiteLinks2 | Pupillenweite links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion rechts
0..1 Roptionaleinmalklinisch · Priorität 3Kode5232

Abschließende Werte: Beurteilung der Lichtreaktion rechts

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LichtreaktionRechts2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion rechts](ValueSet-aktin-vs-lichtreaktion-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.47 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| keine | 00 | keine | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| träge | 01 | träge | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| prompt | 02 | prompt | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LichtreaktionRechts2 | Lichtreaktion rechts | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion links
0..1 Roptionaleinmalklinisch · Priorität 3Kode5233

Abschließende Werte: Beurteilung der Lichtreaktion links

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LichtreaktionLinks2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion rechts](ValueSet-aktin-vs-lichtreaktion-rechts.md) | 2.16.840.1.113883.2.6.60.9.11.47 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| keine | 00 | keine | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| träge | 01 | träge | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| prompt | 02 | prompt | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion rechts](CodeSystem-aktin-cs-lichtreaktion-rechts.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LichtreaktionLinks2 | Lichtreaktion links | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck diastolisch
0..1 Roptionaleinmalklinisch · Priorität 1Quantität5234

Zahl

Abschließende Werte: Diastolischer Blutdruck

* Wertebereich: 0 bis 250

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 250 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DiastolischerBlutdruck2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DiastolischerBlutdruck2 | Blutdruck diastolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

SpO₂ bei Raumluft gemessen
0..1 Roptionaleinmalklinisch · Priorität 1Kode5235

Abschließende Werte: wurde die Sättigung unter Raumluft gemessen?

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SauerstoffsaettigungRaumluft2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SauerstoffsaettigungRaumluft2 | SpO₂ bei Raumluft gemessen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzaktion rhythmisch
0..1 Roptionaleinmalklinisch · Priorität 3Kode5236

Abschließende Werte: waren die Herzraktionen rhythmisch?

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | HerzfrequenzRhythmisch2 |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| HerzfrequenzRhythmisch2 | Herzaktion rhythmisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Übergabeort, sonstiger
0..1 RoptionaleinmalZeichenkette5237

Text, Zeichenlimit 200

Abschließende Werte: wo fand die Patientenübergabe statt?

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | OrtPatUebergSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Bemerkungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| OrtPatUebergSonstige | Übergabeort, sonstiger | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Übergabe verzögert
0..1 RoptionaleinmalKode5238

Abschließende Werte: wurde die Patientenübergabe verzögert?

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | UebergVerzoegert |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Bemerkungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| UebergVerzoegert | Übergabe verzögert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Übernehmende Person
0..1 RoptionaleinmalZeichenkette5239

Text, Zeichenlimit 75

Abschließende Werte: Klarname der Person, an die die Patientin/der Patient übergeben wurde

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 75 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | UebergName |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Bemerkungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| UebergName | Übernehmende Person | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Bemerkungen
0..1 Roptionaleinmalklinisch · Priorität 4Text5240

Langtext, Zeichenlimit 2000

Abschließende Werte: Bemerkungen

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Text

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Bemerkungen |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Bemerkungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Bemerkungen | Bemerkungen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Abschlussbefunde bei Transport und ambulanter Versorgung
0..1 Roptionaleinmal2 Elemente5241

Abschlussbefunde bei Transport und ambulanter Versorgung

Pflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05 ODER Diagnose ENTHÄLT 1601 (Hypoglykämie)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AbschlussBefundeBTAV |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AbschlussBefundeBTAV | Abschlussbefunde bei Transport und ambulanter Versorgung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Blutzucker (letzter Wert)
0..1 Roptionaleinmalklinisch · Priorität 1Quantität5242

Blutzucker; Messwert in mg/dl bzw. mmol/l

Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999

* Wertebereich: 0 bis 900 bei Einheit mg/dl
* Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Bei Auswahl 0 bis 900 bzw. 0.0 bis 50.0 wird BlutzuckerEinheit zum Pflichtfeld Pflicht wenn:

Diagnose ENTHÄLT 1601 Wenn Blutzuckerwert2 Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 0 | 900 | mg/dL |  |
| 0.0 | 50.0 | mmol/L | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Blutzuckerwert2 |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Blutzucker](ValueSet-aktin-vs-blutzucker.md) | 2.16.840.1.113883.2.6.60.9.11.34 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| lowAusnahme | 997 | low | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| highAusnahme | 998 | high | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Blutzuckerwert2 | Blutzucker (letzter Wert) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

etCO₂ (letzter Wert)
0..1 Roptionaleinmalklinisch · Priorität 2Quantität5243

etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen):

Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert.

* Wertebereich: 0 bis 120

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05 Wenn EtCO2Wert2 Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 120 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EtCO2Wert2 |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EtCO2Wert2 | etCO₂ (letzter Wert) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Zielklinik
1..1 Rerforderlicheinmal5 Elemente5244

Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.

Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 01)

ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 02)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Zielklinik |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Zielklinik | Zielklinik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Kennung Zielklinik
1..1 RerforderlicheinmalIdentifikator5245

Kennung der Zielklinik

* Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit "0" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik.
* Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich.
* Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden.
* 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW
* 770000000-779999999 = Standortnummer

Kommentar

Wenn Kapitel "Zielklinik" Pflicht, dann ist -2 unzulässig.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NummerZK |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Zielklinik |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Kennung der Zielklinik](ValueSet-aktin-vs-kennung-der-zielklinik.md) | 2.16.840.1.113883.2.6.60.9.11.88 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| sonstige ZielklinikAusnahme | 000009998 | sonstige Zielklinik | [Kennung der Zielklinik](CodeSystem-aktin-cs-kennung-der-zielklinik.md) |
| anderes Transportziel (z.B. Arztpraxis)Ausnahme | 000009999 | anderes Transportziel (z.B. Arztpraxis) | [Kennung der Zielklinik](CodeSystem-aktin-cs-kennung-der-zielklinik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NummerZK | Kennung Zielklinik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Voranmeldung erfolgt
0..1 RoptionaleinmalKode5246

Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt.

* Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal.
* Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Wenn Kapitel "Zielklinik" Pflicht, dann ist -2 unzulässig.

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 01 ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 02 ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnmeldungPatient |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Zielklinik |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnmeldungPatient | Voranmeldung erfolgt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Voranmeldung bei Ressource
0..1 RoptionaleinmalKode5247

Werteliste zur speziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnmeldungWo |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Anmeldung wo](ValueSet-aktin-vs-anmeldung-wo.md) | 2.16.840.1.113883.2.6.60.9.11.89 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine AnmeldungAusnahme | -1 | keine Anmeldung | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |
| Stroke Unit | 01 | Stroke Unit | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |
| Herzkatheter | 02 | Herzkatheter | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |
| Traumazentrum | 03 | Traumazentrum | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |
| Schockraum | 04 | Schockraum | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |
| Sonstige benötigte Ressource | 99 | Sonstige benötigte Ressource | [Anmeldung wo](CodeSystem-aktin-cs-anmeldung-wo.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnmeldungWo | Voranmeldung bei Ressource | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Voranmeldung, sonstige Ressource
0..1 RoptionaleinmalZeichenkette5248

Text, Zeichenlimit 200

Speziellen Ressource des Krankenhauses, die eine spezifische Voranmeldung erfordert aber in der zugehörigen Liste nicht aufgeführt ist

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnmeldungWoSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnmeldungWoSonstige | Voranmeldung, sonstige Ressource | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Transportziel (Freitext)
0..1 RoptionaleinmalZeichenkette5249

Text, Zeichenlimit 200

Name des Transportziels, ggf. mit Adresse

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Transportziel |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Transportziel | Transportziel (Freitext) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einsatzbesonderheiten
1..1 Rerforderlicheinmal2 Elemente5250

Kapitel Einsatzbesonderheiten

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzBesonderheiten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzBesonderheiten | Einsatzbesonderheiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einsatzbesonderheiten
1..* RerforderlichwiederholbarKode5251

Einsatzbesonderheiten

* Abweichung von medizinischen Standards,
* Abweichung vom Zeitablauf,
* erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Kombinationen mit 00 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Einsatzbesonderheiten |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | EinsatzBesonderheiten |
| DIVI-Kapitel | Einsatzverlauf + Bemerkungen + EinsattechnDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Einsatzbesonderheiten](ValueSet-aktin-vs-einsatzbesonderheiten.md) | 2.16.840.1.113883.2.6.60.9.11.90 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine | 00 | keine | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| nächste geeignete Klink nicht aufnahmebereit | 01 | nächste geeignete Klink nicht aufnahmebereit | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Pat. lehnt indizierte Maßnahmen ab | 02 | Pat. lehnt indizierte Maßnahmen ab | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| bewusster Therapieverzicht | 03 | bewusster Therapieverzicht | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| indizierte Maßnahme aufgrund Kontraindikation nicht durchgeführt | 04 | indizierte Maßnahme aufgrund Kontraindikation nicht durchgeführt | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Infektionstransport (mit Desinfektionsmaßnahmen) | 05 | Infektionstransport (mit Desinfektionsmaßnahmen) | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| aufwendiger Infektionstransport - über die reguläre Ausstattung hinausgehende Infektionsschutzmaßnahmen/- ausrüstung erforderlich | 06 | aufwendiger Infektionstransport - über die reguläre Ausstattung hinausgehende Infektionsschutzmaßnahmen/- ausrüstung erforderlich | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Schwerlasttransport | 07 | Schwerlasttransport | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Zwangsunterbringung | 08 | Zwangsunterbringung | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| aufwendige technische Rettung | 09 | aufwendige technische Rettung | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Einsatz mit LNA/OrgL | 10 | Einsatz mit LNA/OrgL | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| mehrere Patienten | 11 | mehrere Patienten | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| MANV | 12 | MANV | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| kein Notarzt in angemessener Zeit verfügbar | 13 | kein Notarzt in angemessener Zeit verfügbar | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| erschwerter Patientenzugang | 14 | erschwerter Patientenzugang | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| verzögerte Patientenübergabe | 15 | verzögerte Patientenübergabe | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Gewalt gegen Einsatzkräfte | 16 | Gewalt gegen Einsatzkräfte | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Wahl der Zielklinik durch Dritte (z.B. HA, Klinikarzt,...) | 17 | Wahl der Zielklinik durch Dritte (z.B. HA, Klinikarzt,...) | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Wahl der Zielklinik verursacht durch Patientenwunsch | 18 | Wahl der Zielklinik verursacht durch Patientenwunsch | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Einsatzabbruch (dieses Einsatzes) wegen Folgeeinsatz | 19 | Einsatzabbruch (dieses Einsatzes) wegen Folgeeinsatz | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| dieser Einsatz ist ein Folgeeinsatz | 20 | dieser Einsatz ist ein Folgeeinsatz | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Sonstige | 98 | Sonstige | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Einsatzbesonderheiten | Einsatzbesonderheiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zustand vor dem Notfall
0..1 Roptionaleinmalklinisch · Priorität 3Kode5252

Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PreEmergencyStatus |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | EinsatzBesonderheiten |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zustand vor Eintritt des Notfalls](ValueSet-aktin-vs-zustand-vor-eintritt-des-notfalls.md) | 2.16.840.1.113883.2.6.60.9.11.91 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ohne Vorerkrankungen (VE) | 01 | ohne Vorerkrankungen (VE) | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| VE ohne nennenswerte Einschränkung des tgl. Lebens | 02 | VE ohne nennenswerte Einschränkung des tgl. Lebens | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| VE mit nennenswerter Einschränkung des tgl. Lebens | 03 | VE mit nennenswerter Einschränkung des tgl. Lebens | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| normales tgl. Leben unmöglich | 04 | normales tgl. Leben unmöglich | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| Pat. wird in den nächsten 24 Std. sterben, mit und ohne medizinische/-r Hilfe | 05 | Pat. wird in den nächsten 24 Std. sterben, mit und ohne medizinische/-r Hilfe | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PreEmergencyStatus | Zustand vor dem Notfall | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Reanimation
1..1 Rerforderlicheinmal1 Element5253

Pflicht für NA-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand, ein SIDS, eine primäre Todesfeststellung (ohne CPR) oder "Patient im Einsatzverlauf verstorben" dokumentiert wurde.

Pflicht für RD-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand dokumentiert wurde, oder bei einer Todesfeststellung bzw. einer Dokumentation des Todes im Einsatzverlauf, aber nur wenn eine Notfallrettung ohne erkennbare primäre NA-Beteiligung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND (Diagnose ENTHÄLT (1220 ODER 1813)

ODER KeinTranspMitPat GLEICH [02 ODER 03])

ODER Protokolltyp GLEICH RD UND (Diagnose ENTHÄLT (1220 ODER 1813)

ODER KeinTranspMitPat GLEICH [02 ODER 03])

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimation |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimation | Reanimation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Reanimationssituation
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5254

Wurde eine Reanimation durchgeführt?

Eine begonnene Reanimation ist mit 01 oder 02 oder 03 zu dokumentieren.

Bei primärer Todesfeststellung (ohne CPR) ist nur "Reanimation nicht durchgeführt..." zulässig.

Ohne Patientenkontakt ist nur "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" zulässig.

Bei Diagnose Herz-Kreislauf-Stillstand oder SIDS bzw. bei Dokumentation "Patient im Einsatzverlauf verstorben" ist "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Wenn KeinTranspMitPat GLEICH 02, dann ist Reanimationssituation GLEICH (00 ODER 01 ODER 02 ODER 03 ODER 04) unzulässig.

Wenn RDTransport GLEICH 02, dann ist nur Reanimationssituation GLEICH 00 zulässig.

Wenn Diagnose ENTHÄLT (1220 ODER 1813) ODER KeinTranspMitPat GLEICH 03 dann ist Reanimationssituation GLEICH 00 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimationssituation |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Reanimation |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](ValueSet-aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der.md) | 2.16.840.1.113883.2.6.60.9.11.92 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Reanimationssituation (kein Tod/kein Kreislaufstillstand) | 00 | keine Reanimationssituation (kein Tod/kein Kreislaufstillstand) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt durch dokumentierendes Rettungsmittel | 01 | Reanimation durchgeführt durch dokumentierendes Rettungsmittel | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über fehlendes Therapieziel eingestellt | 02 | Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über fehlendes Therapieziel eingestellt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über mutmaßlichen Patientenwillen eingestellt | 03 | Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über mutmaßlichen Patientenwillen eingestellt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durch Andere durchgeführt mit fortbestehendem ROSC bei eigenem Eintreffen | 04 | Reanimation durch Andere durchgeführt mit fortbestehendem ROSC bei eigenem Eintreffen | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, weil sichere Todeszeichen | 05 | Reanimation nicht durchgeführt, weil sichere Todeszeichen | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, aufgrund mutmaßlichen Patientenwillens (z.B. DNR-Order) | 06 | Reanimation nicht durchgeführt, aufgrund mutmaßlichen Patientenwillens (z.B. DNR-Order) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, weil aussichtslose Grunderkrankung bekannt | 07 | Reanimation nicht durchgeführt, weil aussichtslose Grunderkrankung bekannt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, wegen aussichtsloser sonstiger Faktoren (z.B. Zeit überschritten) | 08 | Reanimation nicht durchgeführt, wegen aussichtsloser sonstiger Faktoren (z.B. Zeit überschritten) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimationssituation | Reanimationssituation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Reanimation im Detail
1..1 Rerforderlicheinmal25 Elemente5255

Pflicht für NA-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat.

Pflicht für RD-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (01 ODER 02 ODER 03)

ODER Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (01 ODER 02 ODER 03)

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

UND NotarztNachgefordert GLEICH 02

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationDetails |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationDetails | Reanimation im Detail | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Reanimationstechnik
1..* Rerforderlichwiederholbarklinisch · Priorität 3Kode5256

Kommentar

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimationstechnik |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Reanimationstechnik](ValueSet-aktin-vs-reanimationstechnik.md) | 2.16.840.1.113883.2.6.60.9.11.93 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keineAusnahme | -1 | keine | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Einsatz eines public access AED | 01 | Einsatz eines public access AED | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Einsatz eines feedback-Systems | 02 | Einsatz eines feedback-Systems | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Mechanisches Thoraxkompressionsgerät | 03 | Mechanisches Thoraxkompressionsgerät | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| extrakorporale CPR (eCPR) | 04 | extrakorporale CPR (eCPR) | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimationstechnik | Reanimationstechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vermutete Ursache Kreislaufstillstand
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5257

Vermutete Ursache des Kreislaufstillstandes

Die internationalen Vorgaben des Utstein-Style Protokolls unterscheiden die Ursachen eines Kreislaufstillstandes in mehreren Sektionen. Gefragt ist die aus Sicht des Notarztes vermutliche Ursache.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | URKRSTST |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Vermutete Ursache des Kreislaufstillstandes](ValueSet-aktin-vs-vermutete-ursache-des-kreislaufstillstandes.md) | 2.16.840.1.113883.2.6.60.9.11.94 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kardial | 01 | kardial | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Trauma | 02 | Trauma | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Ertrinken | 03 | Ertrinken | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Hypoxie | 04 | Hypoxie | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Intoxikation | 05 | Intoxikation | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| ICB/SAB | 06 | ICB/SAB | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| SIDS | 07 | SIDS | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Verbluten | 08 | Verbluten | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Stroke | 09 | Stroke | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| metabolisch | 10 | metabolisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Sepsis | 11 | Sepsis | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Anaphylaxie | 12 | Anaphylaxie | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Stromschlag | 13 | Stromschlag | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| sonstiges nicht medizinisch | 97 | sonstiges nicht medizinisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| sonstiges medizinisch | 98 | sonstiges medizinisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| URKRSTST | Vermutete Ursache Kreislaufstillstand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zusammenhang mit Sport
0..1 Roptionaleinmalklinisch · Priorität 4Kode5258

Zusammenhang mit sportlicher Aktivität:

Besteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SPORT |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SPORT | Zusammenhang mit Sport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eintreffen First Responder
0..1 RoptionaleinmalDatum/Zeit5259

Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit

Eintreffzeit eines First Responders als "Vorausversorger" neben dem regulären Rettungsdienst am Einsatzort.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZEOFR |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZEOFR | Eintreffen First Responder | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kollaps beobachtet durch
1..1 Rerforderlicheinmalklinisch · Priorität 3Kode5260

Person Kollaps beobachtet

Wer hat den Kollaps beobachtet? Ersthelfer entspricht dem nichtmedizinischen Personal bzw. Laien.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCKB |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Kollaps beobachtet durch](ValueSet-aktin-vs-kollaps-beobachtet-durch.md) | 2.16.840.1.113883.2.6.60.9.11.95 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht beobachtetAusnahme | -1 | nicht beobachtet | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| First Responder | 03 | First Responder | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| Sonstige | 98 | Sonstige | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCKB | Kollaps beobachtet durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzdruckmassage begonnen durch
1..1 Rerforderlicheinmalklinisch · Priorität 3Kode5261

Person Herzdruckmassage begonnen

Wer hat mit der Herzdruckmassage begonnen bzw. den Beginn angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu dokumentieren)

Kommentar

Wenn Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann ist 06 unzulässig.

Wenn Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind 05 ODER 06 unzulässig.

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCHDM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beginn der Herzdruckmassage durch](ValueSet-aktin-vs-beginn-der-herzdruckmassage-durch.md) | 2.16.840.1.113883.2.6.60.9.11.96 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Herzdruckmassage durchgeführtAusnahme | -1 | keine Herzdruckmassage durchgeführt | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| First Responder | 03 | First Responder | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| Sonstige | 98 | Sonstige | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCHDM | Herzdruckmassage begonnen durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Erste Defibrillation durch
1..1 Rerforderlicheinmalklinisch · Priorität 3Kode5262

Person Defibrillation durchgeführt

Wer hat die erste Defibrillation durchgeführt bzw. angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu kodieren.)

Kommentar

Wenn Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann ist 06 unzulässig.

Wenn Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind 05 ODER 06 unzulässig.

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCDEFI |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Erste Defibrillation durch](ValueSet-aktin-vs-erste-defibrillation-durch.md) | 2.16.840.1.113883.2.6.60.9.11.97 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Defibrillation durchgeführtAusnahme | -1 | keine Defibrillation durchgeführt | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| First Responder | 03 | First Responder | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| Sonstige | 98 | Sonstige | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCDEFI | Erste Defibrillation durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beginn Herzdruckmassage
1..1 Rerforderlicheinmalklinisch · Priorität 2Datum/Zeit5263

Zeitpunkt Beginn Herzdruckmassage; Angabe von Datum und Uhrzeit

Erster Zeitpunkt, zu dem mit der Herzdruckmassage begonnen wurde, ggf. schätzen.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZHDM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZHDM | Beginn Herzdruckmassage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt erste Defibrillation
0..1 Roptionaleinmalklinisch · Priorität 2Datum/Zeit5264

Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit

Zeitpunkt der ersten Defibrillation.

Pflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND ZCDEFI GLEICH (04 ODER 05 ODER 06)

ODER Protokolltyp GLEICH RD UND ZCDEFI GLEICH (04 ODER 05)

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

UND NotarztNachgefordert GLEICH 02 Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZDEFI1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZDEFI1 | Zeitpunkt erste Defibrillation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt erster ROSC
0..1 Roptionaleinmalklinisch · Priorität 2Datum/Zeit5265

Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit

Bei Wiedereintritt eines Eigenkreislaufs (ROSC) ist die Zeit zu notieren. Ab diesem Zeitpunkt hat der Patient einen eigenen Kreislauf mit einem messbaren Puls. Auch wenn dieser wieder zusammenbricht.

ROSC = return of spontaneous circulation (Spontankreislauf)

Kommentar

Pflicht wenn:

ROSC GLEICH 02 Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer "1902-02- 02T00:00:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZROSC1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZROSC1 | Zeitpunkt erster ROSC | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

ROSC erreicht
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5266

Erreichen eines Spontankreislaufs

Konnte durch die Reanimationsmaßnahmen jemals ein spontaner Kreislauf > 20 Sekunden etabliert werden?

Wenn laut Feld KHAUF "Krankenhausaufnahme mit ROSC", dann in Feld ROSC nur "jemals ROSC" zulässig.

Kommentar

Wenn KHAUF GLEICH 02, dann nur ROSC GLEICH 02 zulässig.

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ROSC |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [niemals ROSC / jemals ROSC](ValueSet-aktin-vs-niemals-rosc-jemals-rosc.md) | 2.16.840.1.113883.2.6.60.9.11.98 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| niemals ROSC | 01 | niemals ROSC | [niemals ROSC / jemals ROSC](CodeSystem-aktin-cs-niemals-rosc-jemals-rosc.md) |
| jemals ROSC | 02 | jemals ROSC | [niemals ROSC / jemals ROSC](CodeSystem-aktin-cs-niemals-rosc-jemals-rosc.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ROSC | ROSC erreicht | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zustand bei Klinikaufnahme
1..1 Rerforderlicheinmalklinisch · Priorität 2Kode5267

Patientenzustand bei Krankenhausaufnahme

Zustand bei Übergabe an die Zielklinik.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Wenn Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KHAUF |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Patientenzustand bei Krankenhausaufnahme](ValueSet-aktin-vs-patientenzustand-bei-krankenhausaufnahme.md) | 2.16.840.1.113883.2.6.60.9.11.99 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Krankenhausaufnahme, Tod an der Einsatzstelle | 01 | keine Krankenhausaufnahme, Tod an der Einsatzstelle | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |
| Krankenhausaufnahme mit ROSC | 02 | Krankenhausaufnahme mit ROSC | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |
| Krankenhausaufnahme unter laufender Reanimation | 03 | Krankenhausaufnahme unter laufender Reanimation | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KHAUF | Zustand bei Klinikaufnahme | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ende der Reanimationsmaßnahmen
0..1 Roptionaleinmalklinisch · Priorität 2Datum/Zeit5268

Zeitpunkt TOD; Angabe von Datum und Uhrzeit

Beendigungszeitpunkt der Reanimationsmaßnahmen.

Kommentar

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer "1902-02- 02T00:00:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZTOD |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZTOD | Ende der Reanimationsmaßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Reanimationsverlauf
0..1 Roptionaleinmalklinisch · Priorität 3Kode5269

Werteliste ob und mit welchem Erfolg eine Reanimation erfolgte

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationJa |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Reanimation Ja](ValueSet-aktin-vs-reanimation-ja.md) | 2.16.840.1.113883.2.6.60.9.11.100 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Reanimation erfolgt | 01 | Reanimation erfolgt | [Reanimation Ja](CodeSystem-aktin-cs-reanimation-ja.md) |
| ROSC im Verlauf | 02 | ROSC im Verlauf | [Reanimation Ja](CodeSystem-aktin-cs-reanimation-ja.md) |
| niemals ROSC | 03 | niemals ROSC | [Reanimation Ja](CodeSystem-aktin-cs-reanimation-ja.md) |
| erfolglos | 04 | erfolglos | [Reanimation Ja](CodeSystem-aktin-cs-reanimation-ja.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationJa | Reanimationsverlauf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Feedbacksystem eingesetzt
0..1 RoptionaleinmalKode5270

Ja = Ein Feedbacksystem wurde eingesetzt, Nein = Es wurde kein Feedbacksystem eingesetzt, Leer = wie Nein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationFeedback |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationFeedback | Feedbacksystem eingesetzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Telefonreanimation
0..1 RoptionaleinmalKode5271

Ja = Telefonreanimation wurde eingesetzt, Nein = Telefonreanimation wurde nicht eingesetzt, Leer = wie Nein

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationTelefon |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationTelefon | Telefonreanimation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Grund keine Reanimation
0..1 Roptionaleinmalklinisch · Priorität 3Kode5272

Werteliste, warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationNein |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Reanimation Nein](ValueSet-aktin-vs-reanimation-nein.md) | 2.16.840.1.113883.2.6.60.9.11.101 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Patientenverfügung | 01 | Patientenverfügung | [Reanimation Nein](CodeSystem-aktin-cs-reanimation-nein.md) |
| zu spät | 02 | zu spät | [Reanimation Nein](CodeSystem-aktin-cs-reanimation-nein.md) |
| aussichtslose Grunderkrankung | 03 | aussichtslose Grunderkrankung | [Reanimation Nein](CodeSystem-aktin-cs-reanimation-nein.md) |
| Reanimation im Vorfeld erfolgreich | 04 | Reanimation im Vorfeld erfolgreich | [Reanimation Nein](CodeSystem-aktin-cs-reanimation-nein.md) |
| Sonstige | 05 | Sonstige | [Reanimation Nein](CodeSystem-aktin-cs-reanimation-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationNein | Grund keine Reanimation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Grund keine Reanimation, sonstiger
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5273

Text, Zeichenlimit 200

Text warum eine Reanimation bei reaktionslosem Patienten nicht eingesetzt wurde, wenn Wert in zugehöriger Werteliste nicht enthalten ist

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationNeinSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationNeinSonstige | Grund keine Reanimation, sonstiger | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ursache, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5274

Text, Zeichenlimit 200

Vermutete Ursache des Kreislaufstillstands, wenn in der zugehörigen Werteliste nicht angegeben

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | UrsacheSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| UrsacheSonstige | Ursache, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kollaps beobachtet durch, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5275

Text, Zeichenlimit 200

Angabe zur Person, die den Kollaps beobachtet hat, wenn in den zugehörigen Feldern nicht aufgelistet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KollapsBeobachtetSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KollapsBeobachtetSonstige | Kollaps beobachtet durch, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzdruckmassage begonnen durch, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5276

Text, Zeichenlimit 200

Angabe zur Person, die mit der Reanimation begonnen hat, wenn in den zugehörigen Feldern nicht aufgelistet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeginnHDMSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeginnHDMSonstige | Herzdruckmassage begonnen durch, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Erste Defibrillation durch, sonstige
0..1 Roptionaleinmalklinisch · Priorität 4Zeichenkette5277

Text, Zeichenlimit 200

Angabe zur Person, die die erste Defibrillation durchgeführt hat, wenn in den zugehörigen Feldern nicht aufgelistet

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Zeichenkette

Eigenschaften:

| |
| :--- |
| 200 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ErsteDefiSonstige |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ErsteDefiSonstige | Erste Defibrillation durch, sonstige | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Todesumstände
0..* Roptionalwiederholbarklinisch · Priorität 5Kode5278

Werteliste zu Todeszeitpunkt und Ort des Todes

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TodInfo |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Tod Info](ValueSet-aktin-vs-tod-info.md) | 2.16.840.1.113883.2.6.60.9.11.102 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| vor Ort | 01 | vor Ort | [Tod Info](CodeSystem-aktin-cs-tod-info.md) |
| auf dem Transport | 02 | auf dem Transport | [Tod Info](CodeSystem-aktin-cs-tod-info.md) |
| Zeitpunkt bestimmbar | 03 | Zeitpunkt bestimmbar | [Tod Info](CodeSystem-aktin-cs-tod-info.md) |
| Zeitpunkt nicht bestimmbar | 04 | Zeitpunkt nicht bestimmbar | [Tod Info](CodeSystem-aktin-cs-tod-info.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TodInfo | Todesumstände | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Todesart
0..1 Roptionaleinmalklinisch · Priorität 5Kode5279

Werteliste zur Todesart

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TodArt |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 6

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [natürlich / unklar / nicht natürlich](ValueSet-aktin-vs-natuerlich-unklar-nicht-natuerlich.md) | 2.16.840.1.113883.2.6.60.9.11.103 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| natürlich | 01 | natürlich | [natürlich / unklar / nicht natürlich](CodeSystem-aktin-cs-natuerlich-unklar-nicht-natuerlich.md) |
| unklar | 02 | unklar | [natürlich / unklar / nicht natürlich](CodeSystem-aktin-cs-natuerlich-unklar-nicht-natuerlich.md) |
| nicht natürlich | 03 | nicht natürlich | [natürlich / unklar / nicht natürlich](CodeSystem-aktin-cs-natuerlich-unklar-nicht-natuerlich.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TodArt | Todesart | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Todeszeitpunkt
0..1 Roptionaleinmalklinisch · Priorität 5Datum/Zeit5280

Angabe von Datum und Uhrzeit

Zeitpunkt des Todes (Festlegung durch Arzt der die ggf. vorläufige oder endgültige Leichenschau macht)

Kommentar

Für MIND-Datensatz: Feld nicht übermitteln. Abweichungen führen zu Abweisung von Datenlieferungen.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TodZeit |
| Zugehörigkeit DIVI-MIND | D |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TodZeit | Todeszeitpunkt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



ART-DECOR-Projekt „DIVI-Notfalleinsatzprotokoll und MIND“ (notap-), Datensatz „DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1“ (2.16.840.1.113883.2.6.60.9.1.3), 2026 / Version 7.1.2
18 Gruppen, 3 Untergruppen, 261 Elemente. Erzeugt 2026-12-10.

##### MIND-Export

Die Transaktion **MIND-Export** (2.16.840.1.113883.2.6.60.9.4.14) beschreibt den pseudonymisierten Export an ein MIND-Register für die externe Qualitätssicherung, für Kennzahlen und für Register. Sie umfasst die 123 Datenelemente mit der Zugehörigkeit DM oder M.

* Akteure: Notärztin oder Notarzt und Rettungsfachpersonal (Sender), MIND-Register (Empfänger)
* Kardinalitäten: Im Export ist jedes Feld befüllt, leere optionale Felder mit dem technischen Default der Spezifikation. Deshalb haben alle 123 Elemente die Mindestkardinalität 1. 28 Elemente sind wiederholbar. Medikamente und Infusionen stehen in den wiederholbaren Untergruppen Einzelne Medikamentengabe und Einzelne Infusionsgabe.
* Logisches Modell: [MIND-Export 7.1](StructureDefinition-aktin-lm-mind-export.md)

MIND-Export

| | | | |
| :--- | :--- | :--- | :--- |
| Id | 2.16.840.1.113883.2.6.60.9.4.14 | Gültigkeit ab | 2026-11-02 |
| Status | Entwurf | Versions-Label | 7.1.2 |
| Akteure | Notarzt/Notärztin (Sender), Rettungsfachpersonal (Sender), MIND-Register (Empfänger) | | |
| Quelle | ART-DECOR-Projekt „DIVI-Notfalleinsatzprotokoll und MIND“ (notap-), Datensatz „DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1“ (2.16.840.1.113883.2.6.60.9.1.3), 2026 / Version 7.1.2 | | |

Pseudonymisierter Export der Datenelemente mit der Zugehörigkeit DM oder M. Jedes Feld ist im Export befüllt, leere optionale Felder mit dem technischen Default der Spezifikation. Deshalb haben alle Elemente die Mindestkardinalität 1.

Informative Lesesicht, erzeugt aus dem ART-DECOR-Projekt. Maßgeblich ist die Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2) vom 21.09.2026. Kardinalität und Konformanz gelten für diese Transaktion.

Datenelemente

Hauptgruppen

* [Strukturdaten](#ng-g-14-1)
* [Rettungstechnische Daten](#ng-g-14-2)
* [Zeiten Einsatzablauf](#ng-g-14-3)
* [Patientendaten](#ng-g-14-4)
* [Erste Messwerte und Befunde](#ng-g-14-5)
* [Erstbefunde Verlegung](#ng-g-14-6)
* [Einschätzung ärztliche Verlegungsbegleitung](#ng-g-14-7)
* [Diagnosen](#ng-g-14-8)
* [Verletzungen im Detail](#ng-g-14-9)
* [Scores](#ng-g-14-10)
* [Rettungsdienstliche Maßnahmen](#ng-g-14-11)
* [Medikamentöse Therapie](#ng-g-14-12)
* [Abschlussbefunde bei Transport](#ng-g-14-13)
* [Abschlussbefunde bei Transport und ambulanter Versorgung](#ng-g-14-14)
* [Zielklinik](#ng-g-14-15)
* [Einsatzbesonderheiten](#ng-g-14-16)
* [Reanimation](#ng-g-14-17)
* [Reanimation im Detail](#ng-g-14-18)

* 

Strukturdaten
1..1 Rerforderlicheinmal5 Elemente5001

Kapitel Strukturdaten

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Strukturdaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Strukturdaten | Strukturdaten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Protokolltyp (NA/RD)
1..1 RerforderlicheinmalKode5002

Typ des verwendeten Protokolls:

* NA für Notarztdokumentation
* RD für Rettungsdienstdokumentation Sollte in Stammdaten fest dem Rettungsmittel/Personal zugewiesen werden. Beim Wechsel von Dokumentations-Pads zwischen Fahrzeugen muss unbedingt darauf geachtet werden, dass das korrekte Rettungsmittel mit der ihm zugeordneten Projekt-ID und der richtige Protokolltyp ausgewählt sind.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen z.B. ProjektID, Rettungsmitteltyp, Einsatzart, Qualifikation Personal.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Protokolltyp |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | Dokument-Header |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Notarztprotokoll / Rettungsdienstprotokoll](ValueSet-aktin-vs-protokolltyp.md) | 2.16.840.1.113883.2.6.60.9.11.1 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notarztprotokoll | NA | Notarztprotokoll | [Notarztprotokoll / Rettungsdienstprotokoll](CodeSystem-aktin-cs-protokolltyp.md) |
| Rettungsdienstprotokoll | RD | Rettungsdienstprotokoll | [Notarztprotokoll / Rettungsdienstprotokoll](CodeSystem-aktin-cs-protokolltyp.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Protokolltyp | Protokolltyp (NA/RD) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Standort Rettungsmittel (AGS)
1..1 RerforderlicheinmalIdentifikator5003

Amtlicher Gemeindeschlüssel des RM-Standortes; BL-LK (Bundesland-Landkreis-Rettungswache;; Bundesland und Landkreis jeweils nach Vorgaben des Gemeindeschlüssels)

Amtlicher Gemeindeschlüssel des Rettungsmittel-Standorts.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Standortkennung |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / nicht bekannt](ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt.md) | 2.16.840.1.113883.2.6.60.9.11.2 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt.md) |
| nicht bekanntAusnahme | 99999999 | nicht bekannt | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Standortkennung | Standort Rettungsmittel (AGS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Projekt-ID
1..1 RerforderlicheinmalIdentifikator5004

ProjektID

Standortspezifische Nummer, die von einer zentralen Stelle vergeben und verwaltet wird. Standortverantwortliche sind aufgefordert, sich dort um eine ID-Zuteilung zu bemühen.

Einmalig in Stammdaten einzupflegen.

Kommentar

Prüfung auf Plausibilität, z.B. Leitstelle, Einsatzart, Rettungsmitteltyp, Protokolltyp.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ProjektID |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Strukturdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ProjektID | Projekt-ID | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Heimatleitstelle
1..1 RerforderlicheinmalZeichenkette5005

Landkreiskennung der Heimatleitstelle (z.B. S für Stuttgart, OG für Offenburg)

Für einen Standort immer konstant und sollte automatisiert beim Export zugeordnet werden.

Einmalig in Stammdaten einzupflegen.

Kommentar

Prüfung auf Plausibilität, z.B. ProjektID und Leitstelle.

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Leitstelle |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Strukturdaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Leitstelle | Heimatleitstelle | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dokumentationssoftware und Version
1..1 RerforderlicheinmalZeichenkette5006

Kennung des Dokumentationssystems des Rettungsmittels und der Software-Version

Identifikation des Dokumentationssystems und der Software-Version, mit der die Einsatzdaten erzeugt wurden.

Kommentar

Pflichtfeld in BW

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Softwarekennung |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Strukturdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA+RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Softwarekennung | Dokumentationssoftware und Version | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Rettungstechnische Daten
1..1 Rerforderlicheinmal16 Elemente5010

Kapitel Rettungstechnische Daten

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RettungstechnischeDaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RettungstechnischeDaten | Rettungstechnische Daten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Primärschlüssel (Auftragsnummer Leitstelle)
1..1 RerforderlicheinmalIdentifikator5011

eindeutiger Primärschlüssel für alle Fälle pro Jahr; Zeichenlimit 20

Innerhalb eines Leitstellenbereiches darf in einem Kalenderjahr kein Primärschlüssel mehrfach vergeben werden.

Es ist unbedingt darauf zu achten, dass im NA-Protokoll die NA-Auftragsnummer und im RD-Protokoll die RD- Auftragsnummer verwendet wird!

Bei mehreren Patienten in einem Einsatz, soll von der "Heimatleitstelle" für jeden Patienten eine separate Auftragsnummer zugeteilt werden. Diese ist ggf. anzufordern. Dort wo dies leitstellen-/abrechnungsseitig nicht möglich ist, soll der Primärschlüssel im jeweiligen Datensatz durch ein eindeutiges Suffix gekennzeichnet werden (bspw.

Auftragsnummer der Leitstelle ergänzt mit -01 bis -99 oder mit -A bis -Z)

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Primaerschluessel |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | RettungstechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Primaerschluessel | Primärschlüssel (Auftragsnummer Leitstelle) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzart
1..1 RerforderlicheinmalKode5012

Art des RD-Einsatzes/Notarzteinsatzes Für die Auswahl des zutreffenden Codes ist der Status zum Zeitpunkt der Alarmierung des dokumentierenden Rettungsmittels durch die Leitstelle maßgeblich.

(d.h. in einem NA-Protokoll dürfen unter EinsatzArt nur Ausprägungen mit dem Inhalt "mit (physisch anwesendem) NA" dokumentiert werden, auch wenn der NA nachgefordert wurde und die primäre Alarmierung des RTW ohne NA erfolgte.

Im RD-Protokoll dürfen - sofern bei Alarmierung des RTW (noch) keine Alarmierung eines NA/TNA erfolgt ist - unter EinsatzArt nur Ausprägungen mit dem Inhalt "ohne NA" dokumentiert werden, auch wenn es später zu einer NA- Nachforderung kam.)

Einsatzarten "mit (physisch anwesendem) NA" (01, 03, 05, 07) bzw. "mit...TNA" (02, 03, 06, 07) sind immer dann auszuwählen, wenn bis zum Zeitpunkt der Alarmierung des dokumentierenden RM ein NA oder ein TNA ebenfalls alarmiert wurden.

Dienstfahrt und Pause sind organisatorische Einsatzarten, die in keinem Bezug zu einem beabsichtigten oder tatsächlichen Patientenkontakt stehen (beispielsweise Fahrt in die Kfz-Werkstatt). Ein Materialtransport, für den ein Patientenbezug hergestellt werden kann (z.B. Transport eines Inkubators durch einen RTW zu einem anderen Einsatz)

ist nicht mit Dienstfahrt zu kodieren.

Wenn ein RTW von der Leitstelle einen Krankentransportauftrag erhalten hat, ist als EinsatzArt Krankentransport auszuwählen.

Codes 09-12 nicht im DIVI Protokoll abgebildet

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Wenn Protokolltyp NA, dann ist EinsatzArt GLEICH (04 ODER 08 ODER 10) unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzArt |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Einsatzart](ValueSet-aktin-vs-einsatzart.md) | 2.16.840.1.113883.2.6.60.9.11.3 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA | 01 | Notfallrettung - Primäreinsatz nur mit (physisch anwesendem) NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz nur mit TNA | 02 | Notfallrettung - Primäreinsatz nur mit TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA | 03 | Notfallrettung - Primäreinsatz mit (physisch anwesendem) NA und TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Primäreinsatz ohne NA | 04 | Notfallrettung - Primäreinsatz ohne NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung nur mit (physisch anwesendem) NA | 05 | Notfallrettung - Verlegung nur mit (physisch anwesendem) NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung nur mit TNA | 06 | Notfallrettung - Verlegung nur mit TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA | 07 | Notfallrettung - Verlegung mit (physisch anwesendem) NA und TNA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Notfallrettung - Verlegung ohne NA | 08 | Notfallrettung - Verlegung ohne NA | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Intensivtransport | 09 | Intensivtransport | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Krankentransport | 10 | Krankentransport | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Dienstfahrt | 11 | Dienstfahrt | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |
| Pause | 12 | Pause | [Einsatzart](CodeSystem-aktin-cs-einsatzart.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzArt | Einsatzart | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Gemeindeschlüssel Einsatzort
1..1 RerforderlicheinmalIdentifikator5013

Amtlicher Gemeindeschlüssel des Einsatzortes

Quelle ist das Statistische Bundesamt. Der Amtliche Gemeindeschlüssel (AGS) ist ein 8-stelliger Schlüssel zur eindeutigen Identifizierung einer Gemeinde mit den Bestandteilen: Bundesland (2 Stellen), Regierungsbezirk (1 Stelle), Kreis (2 Stellen) und Gemeinde (3 Stellen)

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Gemeindeschluessel |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](ValueSet-aktin-vs-amtlicher-gemeindeschluessel-des-einsatzortes.md) | 2.16.840.1.113883.2.6.60.9.11.4 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |
| Einsatzort im AuslandAusnahme | 99999998 | Einsatzort im Ausland | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |
| nicht bekanntAusnahme | 99999999 | nicht bekannt | [nicht dokumentiert / Einsatzort im Ausland / nicht bekannt](CodeSystem-aktin-cs-amtlicher-gemeindeschluessel-des-einsatzortes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Gemeindeschluessel | Gemeindeschlüssel Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Postleitzahl Einsatzort
1..1 RerforderlicheinmalZeichenkette5014

Postleitzahl des Einsatzortes

PLZ des Einsatzortes - diese ist bei Einsätzen am Wohnort des Patienten zumeist der Versichertenkarte zu entnehmen.

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Postleitzahl |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht dokumentiert / nicht bekannt](ValueSet-aktin-vs-nicht-dokumentiert-nicht-bekannt-2.md) | 2.16.840.1.113883.2.6.60.9.11.5 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt-2.md) |
| nicht bekanntAusnahme | 99999 | nicht bekannt | [nicht dokumentiert / nicht bekannt](CodeSystem-aktin-cs-nicht-dokumentiert-nicht-bekannt-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Postleitzahl | Postleitzahl Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geokoordinaten Einsatzort
1..1 RerforderlicheinmalZeichenkette5015

Geokoordinaten des Einsatzortes; GPS Geo-Koordinaten im Dezimalformat [WGS 84]

Die Koordinaten werden in der Reihenfolge Breitengrad, Längengrad mit Komma getrennt angegeben.

Format: 99.999999,99.999999

Datentyp:
Zeichenkette

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GeoEinsatzort |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GeoEinsatzort | Geokoordinaten Einsatzort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Art des Einsatzortes
1..1 RerforderlicheinmalKode5016

Beschreibung des Einsatzortes.

Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzortTyp |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beschreibung des Einsatzortes](ValueSet-aktin-vs-beschreibung-des-einsatzortes.md) | 2.16.840.1.113883.2.6.60.9.11.6 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Wohnung | 01 | Wohnung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Pflegeeinrichtung | 02 | Pflegeeinrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Arbeitsplatz | 03 | Arbeitsplatz | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Arztpraxis | 04 | Arztpraxis | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Straße | 05 | Straße | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| öffentlicher Raum | 06 | öffentlicher Raum | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Krankenhaus | 07 | Krankenhaus | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Massenveranstaltung | 08 | Massenveranstaltung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Bildungseinrichtung | 09 | Bildungseinrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Sportstätte | 10 | Sportstätte | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Geburtshaus/-einrichtung | 11 | Geburtshaus/-einrichtung | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| unwegsames Gelände | 12 | unwegsames Gelände | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |
| Sonstige | 98 | Sonstige | [Beschreibung des Einsatzortes](CodeSystem-aktin-cs-beschreibung-des-einsatzortes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzortTyp | Art des Einsatzortes | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Transportierendes Rettungsmittel
1..1 RerforderlicheinmalKode5017

Welches Rettungsmittel hat den überwiegenden Anteil des Transports des Patienten (hinsichtlich der Transportstrecke)

durchgeführt?

"Transport durch NAW" ist nur auszuwählen, wenn es sich bei dem RM von vornherein um einen NAW gehandelt hat (ein RTW, bei dem der NA den Transport begleitet, bleibt ein RTW)

Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

* Bei Auswahl 01 wird KeinTranspMitPat zum Pflichtfeld
* Bei Auswahl 02 wird KeinTranspOhnePat zum Pflichtfeld Pflicht wenn: EinsatzArt NICHT (11 ODER 12) Wenn EinsatzArt GLEICH (11 ODER 12), sind sämtliche Inhalte in RDTransport außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RDTransport |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Rettungsdienstlicher Transport](ValueSet-aktin-vs-rettungsdienstlicher-transport.md) | 2.16.840.1.113883.2.6.60.9.11.7 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Patiententransport, trotz Patientenkontakt | 01 | kein Patiententransport, trotz Patientenkontakt | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| kein Patiententransport, da kein Patientenkontakt | 02 | kein Patiententransport, da kein Patientenkontakt | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch RTW | 03 | Transport durch RTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch NAW | 04 | Transport durch NAW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch RTH / ITH | 05 | Transport durch RTH / ITH | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch KTW | 06 | Transport durch KTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch N-KTW | 07 | Transport durch N-KTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch S-RTW | 08 | Transport durch S-RTW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch ITW | 09 | Transport durch ITW | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |
| Transport durch sonstige Rettungsmittel | 98 | Transport durch sonstige Rettungsmittel | [Rettungsdienstlicher Transport](CodeSystem-aktin-cs-rettungsdienstlicher-transport.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RDTransport | Transportierendes Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ärztliche Transportbegleitung
1..* RerforderlichwiederholbarKode5018

Ärztliche Begleitung

Wurde der Transport ärztlich begleitet? Wenn ja, von wem?

Pflicht für NA- und RD-Protokolle bei Einsätzen mit durchgeführtem Transport Bei gemeinsamem Einsatz von RTW und NA identische Dokumentation in RD- und NA-Protokoll

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

Kombinationen mit 00 sind unzulässig

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AerztlBegleit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ärztliche Transportbegleitung](ValueSet-aktin-vs-aerztliche-transportbegleitung.md) | 2.16.840.1.113883.2.6.60.9.11.8 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine | 00 | keine | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch NA bodengebunden | 01 | Begleitung durch NA bodengebunden | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch NA RTH | 02 | Begleitung durch NA RTH | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch Telenotarzt | 03 | Begleitung durch Telenotarzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch Krankenhaus-Arzt | 04 | Begleitung durch Krankenhaus-Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch niedergelassenen Arzt | 05 | Begleitung durch niedergelassenen Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |
| Begleitung durch sonstigen Arzt | 98 | Begleitung durch sonstigen Arzt | [Ärztliche Transportbegleitung](CodeSystem-aktin-cs-aerztliche-transportbegleitung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AerztlBegleit | Ärztliche Transportbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Notarzt nachgefordert
1..1 RerforderlicheinmalKode5019

Physisch anwesender Notarzt wurde nachgefordert

Betrifft nur die Nachforderung eines physisch anwesenden Notarztes (nicht eines Telenotarztes).

NA: Wurden Sie nachgefordert?

RD: Haben Sie einen Notarzt nachgefordert?

Falls unbekannt: "nein" dokumentieren Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines (physisch anwesendem) NA zum Ausdruck bringt (01, 03, 05, oder 07) ist die Dokumentation NotarztNachgefordert=ja unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Wenn Protokolltyp GLEICH RD UND EinsatzArt GLEICH (01 ODER 03 ODER 05 ODER 07), dann ist NotarztNachgefordert = 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NotarztNachgefordert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NotarztNachgefordert | Notarzt nachgefordert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Telenotarzt nachgefordert
1..1 RerforderlicheinmalKode5020

Tele-Notarzt wurde nachgefordert

Betrifft nur die Nachforderung eines Telenotarztes (nicht eines physisch anwesenden Notarztes).

NA/RD: Haben Sie einen TNA nachgefordert?

Pflicht, außer für Dienstfahrten und Pauseneinsätze wenn bei Protokolltyp RD eine Einsatzart ausgewählt wurde, die eine primäre Alarmierung eines TNA zum Ausdruck bringt (02, 03, 06, oder 07) ist die Dokumentation TNANachgefordert=ja unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Wenn Protokolltyp GLEICH RD UND EinsatzArt GLEICH (02 ODER 03 ODER 06 ODER 07), dann ist TNANachgefordert = 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | TNANachgefordert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| TNANachgefordert | Telenotarzt nachgefordert | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kein Transport trotz Patientenkontakt
1..1 RerforderlicheinmalKode5021

Grund für Einsatz ohne Transport trotz Patientenkontakt

Pflicht für Einsätze ohne Transport trotz Patientenkontakt nur für Einsätze ohne Transport, aber mit Patientenkontakt; nicht für Einsätze ohne Patientenkontakt (diese sollen unter KeinTranspOhnePat dokumentiert werden)

02 = primäre Todesfeststellung (ohne CPR): reine Todesfeststellungen ohne Reanimation (Erstbefunde sind erforderlich, Abschlussbefunde/Diagnosen/RD-Maßnahmen sind nicht erforderlich.)

Der Grund für die nicht durchgeführte Reanimation muss im Feld Reanimationssituation angegeben werden!

Sobald Reanimationsmaßnahmen durchgeführt wurden, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 01 oder 02 oder 03 gewählt werden.

Erfolglose Reanimationen werden mit dem Code 03 = Patient im Einsatzverlauf verstorben dokumentiert.

Wenn Reanimationsmaßnahmen durch andere erfolgten und bei Eintreffen des eigenen RM der ROSC fortbesteht, darf im Feld KeinTranspMitPat nicht die 02 ausgewählt werden und im Feld Reanimationssituation muss 04 gewählt werden.

Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport trotz stattgehabtem Patientenkontakt erfolgt in Kombination mit dem Feld RDTransport (01 = kein Patiententransport, trotz Patientenkontakt).

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH 01 Wenn RDTransport NICHT 01, sind sämtliche Inhalte in KeinTranspMitPat außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KeinTranspMitPat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | PatientenTransport |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Grund für Einsatz ohne Transport trotz Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) | 2.16.840.1.113883.2.6.60.9.11.10 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ambulante Versorgung, keine Klinikbehandlung notwendig | 01 | ambulante Versorgung, keine Klinikbehandlung notwendig | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| primäre Todesfeststellung (ohne CPR durch das dokumentierende RM) | 02 | primäre Todesfeststellung (ohne CPR durch das dokumentierende RM) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patient im Einsatzverlauf verstorben | 03 | Patient im Einsatzverlauf verstorben | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patient lehnt Transport ab | 04 | Patient lehnt Transport ab | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Hilfeleistung | 05 | Hilfeleistung | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| an ambulanten Sektor verwiesen (ÄBD, Hausarzt etc.) | 06 | an ambulanten Sektor verwiesen (ÄBD, Hausarzt etc.) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Patientenübergabe an Polizei | 07 | Patientenübergabe an Polizei | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Unterstützung eines anderen Rettungsmittels | 08 | Unterstützung eines anderen Rettungsmittels | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| First Responder | 09 | First Responder | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Einsatzabbruch aus Wettergründen | 10 | Einsatzabbruch aus Wettergründen | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | 11 | Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Rettungsmittel für Transport nicht geeignet | 12 | Rettungsmittel für Transport nicht geeignet | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| Transport durch Dritte (z.B. Angehörige, Taxi) | 13 | Transport durch Dritte (z.B. Angehörige, Taxi) | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |
| sonstige | 98 | sonstige | [Grund für Einsatz ohne Transport trotz Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-trotz-patiente.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KeinTranspMitPat | Kein Transport trotz Patientenkontakt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kein Transport ohne Patientenkontakt
1..1 RerforderlicheinmalKode5022

Grund für Einsatz ohne Transport, da kein Patientenkontakt

Pflicht für Einsätze ohne Transport wegen fehlendem Patientenkontakt nur für Einsätze ohne Patientenkontakt; nicht für Einsätze mit Patientenkontakt ohne Patiententransport (diese müssen unter KeinTranspMitPat dokumentiert werden)

Die Dokumentation über das Vorliegen eines Einsatzes ohne Transport aufgrund fehlenden Patientenkontakts erfolgt in Kombination mit dem Feld RDTransport (02 = kein Patiententransport, da kein Patientenkontakt).

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Pflicht wenn:

RDTransport GLEICH 02 Wenn RDTransport NICHT 02, sind sämtliche Inhalte in KeinTranspOhnePat außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KeinTranspOhnePat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | Einsatzverlauf + EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Grund für Einsatz ohne Transport, da kein Patientenkontakt](ValueSet-aktin-vs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) | 2.16.840.1.113883.2.6.60.9.11.11 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Von Leitstelle abbestellt / Abbruch vor Erreichen des Notfallorts | 01 | Von Leitstelle abbestellt / Abbruch vor Erreichen des Notfallorts | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Kein Patient vorgefunden oder Patient bereits abtransportiert | 02 | Kein Patient vorgefunden oder Patient bereits abtransportiert | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| (Vorsorgliche) Bereitstellung | 03 | (Vorsorgliche) Bereitstellung | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Gebietsabdeckung | 04 | Gebietsabdeckung | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Personaltransport (Notarztzubringer/LNA, OrgL,…) | 05 | Personaltransport (Notarztzubringer/LNA, OrgL,…) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Materialtransport (Blut, spez. Devices,…) | 06 | Materialtransport (Blut, spez. Devices,…) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Einsatzabbruch aus Wettergründen | 07 | Einsatzabbruch aus Wettergründen | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | 08 | Ausfall Rettungsmittel (Eigenunfall, technischer Defekt, Personal erkrankt) | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |
| sonstige | 98 | sonstige | [Grund für Einsatz ohne Transport, da kein Patientenkontakt](CodeSystem-aktin-cs-grund-fuer-einsatz-ohne-transport-da-kein-patien.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KeinTranspOhnePat | Kein Transport ohne Patientenkontakt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Dokumentierendes Rettungsmittel
1..1 RerforderlicheinmalKode5023

Rettungsmitteltyp des dokumentierenden Rettungsmittels

Codierung des Rettungsmittels, welches den Einsatz abwickelt und dokumentiert.

Kommentar

Wenn Protokolltyp NA dann sind DokRM GLEICH (02 ODER 03 ODER 10 ODER 11 ODER 12 ODER 15 ODER 17 ODER 18 ODER 20) unzulässig Wenn Protokolltyp RD dann sind DokRM GLEICH (01 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 13 ODER 14 ODER 16 ODER 19) unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DokRM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Typ des dokumentierenden Rettungsmittels](ValueSet-aktin-vs-typ-des-dokumentierenden-rettungsmittels.md) | 2.16.840.1.113883.2.6.60.9.11.12 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| NEF | 01 | NEF | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| RTW | 02 | RTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| KTW | 03 | KTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| NAW | 04 | NAW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| RTH | 05 | RTH | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| ITH | 06 | ITH | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| ITW | 07 | ITW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Langstreckenflugzeug | 08 | Langstreckenflugzeug | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Ambulanzflugzeug | 09 | Ambulanzflugzeug | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| First Responder | 10 | First Responder | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Bergrettung | 11 | Bergrettung | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Wasserrettung | 12 | Wasserrettung | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Selbstfahrender NA | 13 | Selbstfahrender NA | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Telenotarzt | 14 | Telenotarzt | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Single Responder (Gemeinde-NotSan, REF, AEF,...) | 15 | Single Responder (Gemeinde-NotSan, REF, AEF,...) | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| LNA | 16 | LNA | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| OrgL | 17 | OrgL | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| N-KTW | 18 | N-KTW | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| MIC | 19 | MIC | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| S-RTW (Schwerlast) | 20 | S-RTW (Schwerlast) | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |
| Sonstige | 98 | Sonstige | [Typ des dokumentierenden Rettungsmittels](CodeSystem-aktin-cs-typ-des-dokumentierenden-rettungsmittels.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DokRM | Dokumentierendes Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beteiligte Rettungsmittel
1..* RerforderlichwiederholbarKode5024

Rettungsmitteltyp/en des/der beteiligten Rettungsmittel/s

Codierung der am Einsatz beteiligten Rettungsmittel Wird in der Regel durch die Leitstelle dokumentiert.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BeteilRM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Typen der am Einsatz beteiligten Rettungsmittel](ValueSet-aktin-vs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) | 2.16.840.1.113883.2.6.60.9.11.13 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| NEF | 01 | NEF | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| RTW | 02 | RTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| KTW | 03 | KTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| NAW | 04 | NAW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| RTH | 05 | RTH | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| ITH | 06 | ITH | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| ITW | 07 | ITW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Langstreckenflugzeug | 08 | Langstreckenflugzeug | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Ambulanzflugzeug | 09 | Ambulanzflugzeug | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| First Responder | 10 | First Responder | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Bergrettung | 11 | Bergrettung | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Wasserrettung | 12 | Wasserrettung | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Selbstfahrender NA | 13 | Selbstfahrender NA | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Telenotarzt | 14 | Telenotarzt | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Single Responder (Gemeinde-NotSan, REF, AEF,...) | 15 | Single Responder (Gemeinde-NotSan, REF, AEF,...) | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| LNA | 16 | LNA | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| OrgL | 17 | OrgL | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| N-KTW | 18 | N-KTW | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| MIC | 19 | MIC | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| S-RTW (Schwerlast) | 20 | S-RTW (Schwerlast) | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Ersthelfer-App | 21 | Ersthelfer-App | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |
| Sonstige | 98 | Sonstige | [Typen der am Einsatz beteiligten Rettungsmittel](CodeSystem-aktin-cs-typen-der-am-einsatz-beteiligten-rettungsmittel.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BeteilRM | Beteiligte Rettungsmittel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ärztliche Qualifikation
1..* RerforderlichwiederholbarKode5025

Fachrichtung/Qualifikation des Notarztes/Transportarztes

Pflicht für NA-Protokolle, außer für Dienstfahrten oder Pauseneinsätze Es ist immer die Fachrichtung/Qualifikation des dokumentierenden Arztes einzutragen

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AerztlQualifikation |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Notärztl./Transportärztl.Fachgebiet/Qualifikation](ValueSet-aktin-vs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) | 2.16.840.1.113883.2.6.60.9.11.14 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Innere | 01 | Innere | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Chirurgie | 02 | Chirurgie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Anästhesie | 03 | Anästhesie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Pädiatrie | 04 | Pädiatrie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Allgemeinmedizin | 05 | Allgemeinmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Neurologie | 06 | Neurologie | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Notfallmedizin | 07 | Zusatzbezeichnung Notfallmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Intensivmedizin | 08 | Zusatzbezeichnung Intensivmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Zusatzbezeichnung Klinische Akut- und Notfallmedizin | 09 | Zusatzbezeichnung Klinische Akut- und Notfallmedizin | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Ärztin/Arzt in Weiterbildung | 10 | Ärztin/Arzt in Weiterbildung | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Fachärztin/-arzt | 11 | Fachärztin/-arzt | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |
| Andere Fachrichtung | 98 | Andere Fachrichtung | [Notärztl./Transportärztl.Fachgebiet/Qualifikation](CodeSystem-aktin-cs-notaerztl-transportaerztl-fachgebiet-qualifikati.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AerztlQualifikation | Ärztliche Qualifikation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Qualifikation Personal
1..1 RerforderlicheinmalKode5026

Status des Personals

Qualifikation des höchstqualifizierten Mitarbeiters auf dem Rettungsmittel. Beim notarztbesetzten Rettungsmittel die des Notarztes, beim nicht NA-besetzten Rettungsmittel die des Rettungsdienstmitarbeitenden.

Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | StatusPersonal |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RettungstechnischeDaten |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Status des Personals](ValueSet-aktin-vs-status-des-personals.md) | 2.16.840.1.113883.2.6.60.9.11.15 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Ärztin/Arzt | 01 | Ärztin/Arzt | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Notfallsanitäter/in | 02 | Notfallsanitäter/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Rettungsassistent/in | 03 | Rettungsassistent/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Rettungssanitäter/in | 04 | Rettungssanitäter/in | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Intensivpflegepersonal | 05 | Intensivpflegepersonal | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |
| Sonstige | 98 | Sonstige | [Status des Personals](CodeSystem-aktin-cs-status-des-personals.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| StatusPersonal | Qualifikation Personal | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Zeiten Einsatzablauf
1..1 Rerforderlicheinmal13 Elemente5037

Kapitel Zeiten Einsatzablauf

Kommentar

dieses Kapitel ist immer Pflicht

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitenEinsatzablauf |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitenEinsatzablauf | Zeiten Einsatzablauf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einsatzdatum
1..1 RerforderlicheinmalDatum5038

Einsatzdatum

Einsatzdatum bezieht sich auf den Zeitpunkt der Alarmierung.

Datentyp:
Datum

Eigenschaften:

| |
| :--- |
| Tag, Monat und Jahr |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Einsatzdatum |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Einsatzdatum | Einsatzdatum | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Symptombeginn länger als 24 h
1..1 RerforderlicheinmalKode5039

Bestehen die Symptome länger als 24 Stunden oder ist dies unbekannt?

Pflicht für NA-Protokolle bei Primäreinsätzen, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

Pflicht für RD-Protokolle bei Primäreinsätzen ohne erkennbare Beteiligung eines physisch anwesenden NA, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine primäre Todesfeststellung (ohne CPR) oder eine Hilfeleistung oder eine Unterstützung eines anderen RM handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND EinsatzArt GLEICH (01 ODER 03)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND EinsatzArt GLEICH (02 ODER 04)

UND NotarztNachgefordert GLEICH 02 UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SymptombeginnVor24h |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [unbekannt / Ja / Nein](ValueSet-aktin-vs-unbekannt-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.17 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| unbekanntAusnahme | 00 | unbekannt | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Ja | 01 | Ja | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Nein | 02 | Nein | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SymptombeginnVor24h | Symptombeginn länger als 24 h | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt Symptombeginn
1..1 RerforderlicheinmalDatum/Zeit5040

Ereigniszeitpunkt, Unfallzeitpunkt, Kollapszeitpunkt,; Zeitpunkt Symptom-/Beschwerdebeginn

Wenn der Symptombeginn bzw. Unfall-/Ereignis-/Kollapszeitpunkt (bekannt oder geschätzt) innerhalb von 24 Stunden vor Alarmierung liegt, ist die Uhrzeit hier anzugeben.

Kommentar

Pflicht wenn:

SymptombeginnVor24h GLEICH 02 UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Symptombeginn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Symptombeginn | Zeitpunkt Symptombeginn | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Symptombeginn gesichert oder geschätzt
1..1 RerforderlicheinmalKode5041

Ist der Symptombeginn gesichert oder geschätzt?

Gibt es belastbare Angaben zum Symptombeginn durch Patienten, Angehörige, Zeugen, etc.?

Pflicht, wenn Symptombeginn innerhalb der letzten 24 Stunden.

Kommentar

Pflicht wenn:

SymptombeginnVor24h GLEICH 02 UND EinsatzArt NICHT (11 ODER 12)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SymptombeginnGesichert |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Symptombeginn gesichert / Symptombeginn geschätzt](ValueSet-aktin-vs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) | 2.16.840.1.113883.2.6.60.9.11.18 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Symptombeginn gesichert | 01 | Symptombeginn gesichert | [Symptombeginn gesichert / Symptombeginn geschätzt](CodeSystem-aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) |
| Symptombeginn geschätzt | 02 | Symptombeginn geschätzt | [Symptombeginn gesichert / Symptombeginn geschätzt](CodeSystem-aktin-cs-ist-der-symptombeginn-gesichert-oder-geschaetzt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SymptombeginnGesichert | Symptombeginn gesichert oder geschätzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eingang Notruf
1..1 RerforderlicheinmalDatum/Zeit5042

Zeitpunkt Eingang Notfallmeldung in LST

Definition: Zeitpunkt des Anrufes (Aufschaltzeitpunkt aus Leitstellen-Datensatz)

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitNotfallmeldung |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitNotfallmeldung | Eingang Notruf | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Alarmierung
1..1 RerforderlicheinmalDatum/Zeit5043

Zeitpunkt Alarm/Auftragsvergabe

Definition: Auslösung Alarm durch LST Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAlarm |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAlarm | Alarmierung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ausrücken (Status 3)
1..1 RerforderlicheinmalDatum/Zeit5044

Zeitpunkt Abfahrt/Abflug Standort; Status 3

Definition: Ausrücken des einsatzklaren Rettungsmittels (Besatzung komplett!)

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAusruecken |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ZeitenEinsatzablauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAusruecken | Ausrücken (Status 3) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft Einsatzort (Status 4)
1..1 RerforderlicheinmalDatum/Zeit5045

Zeitpunkt Ankunft Einsatzort; Status 4

Definition: Ankunft des dokumentierenden RM am Einsatzort.

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAnkunftEinsatzort |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAnkunftEinsatzort | Ankunft Einsatzort (Status 4) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft beim Patienten
1..1 RerforderlicheinmalDatum/Zeit5046

Zeitpunkt Ankunft Patient

Definition: Ankunft der Rettungsmittelbesatzung beim Patienten bzw. Beginn der Übernahme des Patienten bei Sekundäreinsätzen.

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport oder um eine Hilfeleistung oder die Unterstützung eines anderen RM handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND NICHT (EinsatzArt GLEICH 10 ODER KeinTranspMitPat GLEICH [05 ODER 08])

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitAnkunftPatientPatientenkontakt |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitAnkunftPatientPatientenkontakt | Ankunft beim Patienten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Transportbeginn (Status 7)
1..1 RerforderlicheinmalDatum/Zeit5047

Zeitpunkt Transportbeginn; Status 7

Definition: Beginn des Patiententransportes.

Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitTransportbeginn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitTransportbeginn | Transportbeginn (Status 7) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ankunft Transportziel (Status 8)
1..1 RerforderlicheinmalDatum/Zeit5048

Zeitpunkt Eintreffen Transportziel; Status 8

Definition: Fahrzeug trifft am Transportziel ein Wird in der Leitstelle dokumentiert.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitEintreffenTransportziel |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitEintreffenTransportziel | Ankunft Transportziel (Status 8) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Patientenübergabe
1..1 RerforderlicheinmalDatum/Zeit5049

Übergabe des Patienten an Weiterbehandler

Definition: Übergabe an Personal der Zielklinik/Praxis oder Übergabe an anderes Rettungsmittel (Übergang der Verantwortung für den Patienten).

Bei Einsätzen ohne Patiententransport optional als Abschluss der Behandlung.

Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat (Übergabezeitpunkt an Klinik bzw. an anderes transportierendes RM, wenn dokumentierender NA den Transport nicht begleitet)

Pflicht für RD-Protokolle, wenn ein Patiententransport durch das dokumentierende RM stattgefunden hat und keine notärztliche Begleitung erfolgt bzw. die Begleitung ausschließlich durch einen TNA durchgeführt wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitUebergabePatient |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitUebergabePatient | Patientenübergabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einsatzende
1..1 RerforderlicheinmalDatum/Zeit5050

Zeitpunkt Einsatzende

Definition: Einsatz ist abgeschlossen (inkl. aller mit dem Einsatz zusammenhängenden Arbeiten wie z.B.

Desinfektionstätigkeiten und Dokumentation).

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZeitEinsatzende |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ZeitenEinsatzablauf |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZeitEinsatzende | Einsatzende | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Patientendaten
1..1 Rerforderlicheinmal3 Elemente5051

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich beim dokumentierenden Rettungsmittel um einen Krankentransport, eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND NICHT (EinsatzArt GLEICH 10 ODER KeinTranspMitPat GLEICH [05 ODER 08])

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Patientendaten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Patientendaten | Patientendaten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Alter
1..1 RerforderlicheinmalQuantität5052

Alter des Patienten

Spezifische Dokumentation für Kinder unter einem Monat (siehe Codes)

Angabe in vollendeten Jahren und Lebensmonaten (Bezugspunkt ist die Eintreffzeit).

Ab dem 29. Lebenstag gilt der erste Lebensmonat als vollendet. In diesem Fall ist der Wert 000:01 zu übermitteln Wenn das Alter nicht bekannt ist, soll es geschätzt werden. Auch in seltenen Fällen, wenn die Schätzung des Alters schwierig ist, soll trotzdem eine grobe Vermutung dokumentiert werden

* Wertebereich: 000:01 bis 125:00 (Jahre:Monate)

Exportformat MIND: JJJ:MM (Jahre:Monate), Wertebereich 000:01 bis 125:00; 999:00 = Neugeboren (Geburt bis 28. Tag).

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist 222:00 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 125 | a |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Alter |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 222:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Alter | Alter | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Alter gesichert oder geschätzt
1..1 RerforderlicheinmalKode5053

Ist das Alter gesichert oder geschätzt?

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ValiditaetAlter |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [gesichert / geschätzt](ValueSet-aktin-vs-gesichert-geschaetzt.md) | 2.16.840.1.113883.2.6.60.9.11.19 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| gesichert | 01 | gesichert | [gesichert / geschätzt](CodeSystem-aktin-cs-gesichert-geschaetzt.md) |
| geschätzt | 02 | geschätzt | [gesichert / geschätzt](CodeSystem-aktin-cs-gesichert-geschaetzt.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ValiditaetAlter | Alter gesichert oder geschätzt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Geschlecht
1..1 RerforderlicheinmalKode5054

Geschlecht des Patienten

Kommentar

Wenn Kapitel "Patientendaten" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Geschlecht |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Patientendaten |
| DIVI-Kapitel | PatStammdaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Geschlecht des Patienten](ValueSet-aktin-vs-geschlecht-des-patienten.md) | 2.16.840.1.113883.2.6.60.9.11.20 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht dokumentiertAusnahme | -1 | nicht dokumentiert | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| männlich | 01 | männlich | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| weiblich | 02 | weiblich | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |
| divers | 03 | divers | [Geschlecht des Patienten](CodeSystem-aktin-cs-geschlecht-des-patienten.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Geschlecht | Geschlecht | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Erste Messwerte und Befunde
1..1 Rerforderlicheinmal20 Elemente5074

Erste gemessenene Werte bzw. erste erhobene Befunde

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

UND EinsatzArt NICHT (05 ODER 07 ODER 10)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ErsteMesswerteUndBefunde |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ErsteMesswerteUndBefunde | Erste Messwerte und Befunde | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Bewusstseinslage
1..1 RerforderlicheinmalKode5075

Bewusstseinslage

Es ist die jeweils beste Ausprägung zu wählen

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Bewusstsein1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Bewusstseinslage](ValueSet-aktin-vs-bewusstseinslage.md) | 2.16.840.1.113883.2.6.60.9.11.25 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| analgosediert/Narkose | 01 | analgosediert/Narkose | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| wach | 02 | wach | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Ansprache | 03 | reagiert auf Ansprache | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Schmerzreiz | 04 | reagiert auf Schmerzreiz | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| bewusstlos | 05 | bewusstlos | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| Sonstige | 98 | Sonstige | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Bewusstsein1 | Bewusstseinslage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS
1..1 RerforderlicheinmalZähler5076

Glasgow Coma Scale

Bei Seitendifferenz bessere Seite

* Wertebereich: 3 bis 15

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 3 | 15 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GlasgowComaScale1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht untersucht / nicht beurteilbar](ValueSet-aktin-vs-nicht-untersucht-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.26 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GlasgowComaScale1 | GCS | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Neurologische Auffälligkeiten
1..* RerforderlichwiederholbarKode5077

Neurologische Auffälligkeiten

* sNIHSS-EMS Items und BEFAST werden abgebildet.
* die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00, -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeiten1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteBefundeNeuro |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Akute neurologische Auffälligkeiten (ZNS, PNS)](ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns.md) | 2.16.840.1.113883.2.6.60.9.11.27 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| keine | 00 | keine | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | 01 | Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | 02 | Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | 03 | Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sehstörung/Doppelbilder | 04 | Sehstörung/Doppelbilder | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | 05 | Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Schluckstörung | 06 | Schluckstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sensibilitätsstörung | 07 | Sensibilitätsstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Gangunsicherheit/Schwindel | 08 | Gangunsicherheit/Schwindel | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Herdblick | 09 | Herdblick | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Übelkeit/Erbrechen | 10 | Übelkeit/Erbrechen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Kopfschmerzen | 11 | Kopfschmerzen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Meningismus | 12 | Meningismus | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Babinski Zeichen | 13 | Babinski Zeichen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Querschnittsymptomatik | 14 | Querschnittsymptomatik | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| vorbestehendes neurolog. Defizit | 97 | vorbestehendes neurolog. Defizit | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| Sonstige | 98 | Sonstige | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeiten1 | Neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck systolisch
1..1 RerforderlicheinmalQuantität5078

Systolischer Blutdruck; Messwert in mmHg

Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SystolischerBlutdruck1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SystolischerBlutdruck1 | Blutdruck systolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

EKG-Befund
1..* RerforderlichwiederholbarKode5079

EKG-Befund

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKGBefund1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [EKG-Befund](ValueSet-aktin-vs-ekg-befund.md) | 2.16.840.1.113883.2.6.60.9.11.29 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein EKG durchgeführtAusnahme | -1 | kein EKG durchgeführt | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sinusrhythmus | 01 | Sinusrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| absolute Arrhythmie | 02 | absolute Arrhythmie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block II | 03 | AV-Block II | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block III | 04 | AV-Block III | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| schmale QRS-Tachykardie | 05 | schmale QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| breite QRS-Tachykardie | 06 | breite QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Kammerflimmern | 07 | Kammerflimmern | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| pulslose elektrische Aktivität | 08 | pulslose elektrische Aktivität | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Asystolie | 09 | Asystolie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schrittmacherrhythmus | 10 | Schrittmacherrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| signifikante ST-Hebungen | 11 | signifikante ST-Hebungen | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schenkelblock | 12 | Schenkelblock | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sonstige | 98 | Sonstige | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| nicht durchführbar/nicht beurteilbarAusnahme | 99 | nicht durchführbar/nicht beurteilbar | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKGBefund1 | EKG-Befund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzfrequenz
1..1 RerforderlicheinmalQuantität5080

Herzfrequenz; Messwert in /min

Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde).

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Werte GRÖSSER 0 bei EKGBefund1 GLEICH 09 sind unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Herzfrequenz1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.30 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 999 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Herzfrequenz1 | Herzfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemfrequenz
1..1 RerforderlicheinmalQuantität5081

Atemfrequenz; Messwert in /min

Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute.

* Wertebereich: 0 bis 98

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Werte GRÖSSER 0 bei Atmung1 GLEICH 08 sind unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 98 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemfrequenz1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemfrequenz1 | Atemfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sauerstoffsättigung (SpO₂)
1..1 RerforderlicheinmalQuantität5082

Sauerstoffsättigung; Messwert in %

Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Der Erstbefund der Sauerstoffsättigung sollte möglichst vor Therapie mit Sauerstoff ermittelt werden.

* Wertebereich: 0 bis 100

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 100 | % |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Sauerstoffsaettigung1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Sauerstoffsaettigung1 | Sauerstoffsättigung (SpO₂) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Rekapillarisierungszeit
1..1 RerforderlicheinmalQuantität5083

Rekapillarisierungszeit; Messwert in s

* Wertebereich: 1 bis 10

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 1 | 10 | s |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Rekapillarisierungszeit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / größer 10 Sekunden](ValueSet-aktin-vs-nicht-gemessen-groesser-10-sekunden.md) | 2.16.840.1.113883.2.6.60.9.11.32 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / größer 10 Sekunden](CodeSystem-aktin-cs-nicht-gemessen-groesser-10-sekunden.md) |
| größer 10 SekundenAusnahme | 11 | größer 10 Sekunden | [nicht gemessen / größer 10 Sekunden](CodeSystem-aktin-cs-nicht-gemessen-groesser-10-sekunden.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Rekapillarisierungszeit | Rekapillarisierungszeit | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz (NRS)
1..1 RerforderlicheinmalZähler5084

Schmerzempfinden nach Numerischer Rating Scala (NRS)

Erstbefund des Schmerzempfindens vor dem Einleiten von Maßnahmen.

* Wertebereich: 0 bis 10

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Wenn Bewusstsein1 GLEICH 05, dann ist Schmerzempfinden GLEICH (01 bis 10) unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 10 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzempfinden1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzempfinden1 | Schmerz (NRS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz tolerabel
1..1 RerforderlicheinmalKode5085

Mit dem Schmerzerleben soll der subjektive Bedarf eines Patienten nach einer Schmerztherapie zum Ausdruck gebracht werden und damit deren Indikation dokumentiert werden.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzerleben |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [tolerabel / nicht tolerabel](ValueSet-aktin-vs-tolerabel-nicht-tolerabel.md) | 2.16.840.1.113883.2.6.60.9.11.33 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| tolerabel | 00 | tolerabel | [tolerabel / nicht tolerabel](CodeSystem-aktin-cs-tolerabel-nicht-tolerabel.md) |
| nicht tolerabel | 01 | nicht tolerabel | [tolerabel / nicht tolerabel](CodeSystem-aktin-cs-tolerabel-nicht-tolerabel.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzerleben | Schmerz tolerabel | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutzucker
1..1 RerforderlicheinmalQuantität5086

Blutzucker; Messwert in mg/dl bzw. mmol/l

Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999

* Wertebereich: 0 bis 900 bei Einheit mg/dl
* Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Bei Auswahl 0 bis 900 bzw. 0.0 bis 50.0 wird BlutzuckerEinheit zum Pflichtfeld Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 0 | 900 | mg/dL |  |
| 0.0 | 50.0 | mmol/L | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Blutzuckerwert1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Blutzucker](ValueSet-aktin-vs-blutzucker.md) | 2.16.840.1.113883.2.6.60.9.11.34 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| lowAusnahme | 997 | low | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| highAusnahme | 998 | high | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Blutzuckerwert1 | Blutzucker | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Einheit Blutzucker
1..1 RerforderlicheinmalKode5087

Ermöglicht die Dokumentation der im jeweiligen Bundesland / Rettungsdienstbereich gültigen Maßeinheit für den Blutzuckerwert

Kommentar

Pflicht wenn:

Blutzuckerwert1 ODER Blutzuckerwert2 ENTHÄLT (0 bis 900 bzw. 0.0 bis 50.0)

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | BlutzuckerEinheit |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [mg/dl / mmol/l](ValueSet-aktin-vs-mg-dl-mmol-l.md) | 2.16.840.1.113883.2.6.60.9.11.35 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| mg/dl | 01 | mg/dl | [mg/dl / mmol/l](CodeSystem-aktin-cs-mg-dl-mmol-l.md) |
| mmol/l | 02 | mmol/l | [mg/dl / mmol/l](CodeSystem-aktin-cs-mg-dl-mmol-l.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| BlutzuckerEinheit | Einheit Blutzucker | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Körpertemperatur
1..1 RerforderlicheinmalQuantität5088

Temperatur; Messwert in Grad Celsius

Bedeutet Temperatur-Messung durchgeführt, wenn Angabe im Wertebereich oder 99.9.

Keine explizite Ortsangabe, wenn möglich zentral (Tympanon)

* Wertebereich: 20.0 bis 50.0

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 20.0 | 50.0 | Cel | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Temperatur |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.36 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1.0 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar-2.md) |
| nicht messbarAusnahme | 99.9 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Temperatur | Körpertemperatur | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atmung (klinisch)
1..* RerforderlichwiederholbarKode5089

Klinische Befunde Atmung

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atmung1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Klinische Befunde Atmung](ValueSet-aktin-vs-klinische-befunde-atmung.md) | 2.16.840.1.113883.2.6.60.9.11.37 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| unauffällige Spontanatmung | 00 | unauffällige Spontanatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Dyspnoe | 01 | Dyspnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Zyanose | 02 | Zyanose | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Spastik | 03 | Spastik | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Rasselgeräusche | 04 | Rasselgeräusche | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Stridor | 05 | Stridor | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Atemwegsverlegung | 06 | Atemwegsverlegung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Schnappatmung | 07 | Schnappatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Apnoe | 08 | Apnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Beatmung | 09 | Beatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Hyperventilation | 10 | Hyperventilation | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Sonstige | 98 | Sonstige | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atmung1 | Atmung (klinisch) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Hautbefund
1..* RerforderlichwiederholbarKode5090

Hautbefunde

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Hautbefunde |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Hautbefunde](ValueSet-aktin-vs-hautbefunde.md) | 2.16.840.1.113883.2.6.60.9.11.38 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| unauffällig | 00 | unauffällig | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Kalt-Schweissigkeit | 01 | Kalt-Schweissigkeit | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Stehende Hautfalten | 02 | Stehende Hautfalten | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Ödeme | 03 | Ödeme | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| blass/fahl | 04 | blass/fahl | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Dekubitus | 05 | Dekubitus | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Exanthem/Erythem | 06 | Exanthem/Erythem | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Marmorierung | 07 | Marmorierung | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Ikterus | 08 | Ikterus | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| Sonstige | 98 | Sonstige | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Hautbefunde](CodeSystem-aktin-cs-hautbefunde.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Hautbefunde | Hautbefund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Psychischer Zustand
1..* RerforderlichwiederholbarKode5091

Psychischer Zustand

Hier sollen nur die Ausprägungen dokumentiert werden, die zum Zeitpunkt der ersten Untersuchung zutreffend waren (nicht diejenigen im weiteren Verlauf).

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Psyche1 |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Psychischer Zustand](ValueSet-aktin-vs-psychischer-zustand.md) | 2.16.840.1.113883.2.6.60.9.11.39 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| unauffällig | 00 | unauffällig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| aggressiv | 01 | aggressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| depressiv | 02 | depressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| wahnhaft | 03 | wahnhaft | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verwirrt | 04 | verwirrt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verlangsamt | 05 | verlangsamt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| manisch | 06 | manisch | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| erregt | 07 | erregt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| ängstlich | 08 | ängstlich | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| suizidal | 09 | suizidal | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| motorisch unruhig | 10 | motorisch unruhig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| Sonstige | 98 | Sonstige | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Psyche1 | Psychischer Zustand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite
1..1 RerforderlicheinmalKode5092

Pupillenweite

Es ist die klinisch relevanteste Ausprägung zu dokumentieren

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Pupillenweite1 |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite](ValueSet-aktin-vs-prae-pupillenweite.md) | 2.16.840.1.113883.2.6.60.9.11.40 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits eng | 01 | beidseits eng | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits mittelweit | 02 | beidseits mittelweit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits weit | 03 | beidseits weit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Anisokorie | 04 | Anisokorie | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| entrundet | 05 | entrundet | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Sonstige | 98 | Sonstige | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Pupillenweite1 | Pupillenweite | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion
1..1 RerforderlicheinmalKode5093

Lichtreaktion

Kommentar

Wenn Kapitel "ErsteMesswerteUndBefunde" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Lichtreaktion1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion](ValueSet-aktin-vs-lichtreaktion.md) | 2.16.840.1.113883.2.6.60.9.11.41 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits prompt | 00 | beidseits prompt | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits träge | 01 | beidseits träge | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits keine | 02 | beidseits keine | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Seitendifferenz | 03 | Seitendifferenz | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Sonstige | 98 | Sonstige | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Lichtreaktion1 | Lichtreaktion | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

etCO₂ unter Beatmung
1..1 RerforderlicheinmalQuantität5094

erster gemessener etCO2 Wert (unter Beatmung in mmHg gemessen)

Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Pflicht, wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert)

dokumentiert ist .

* Wertebereich: 0 bis 120

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 120 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EtCO2Wert1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ErsteMesswerteUndBefunde |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EtCO2Wert1 | etCO₂ unter Beatmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Erstbefunde Verlegung
1..1 Rerforderlicheinmal9 Elemente5116

Pflicht für NA-Protokolle, wenn eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.

(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

Kommentar

Die Abhängigkeiten des gesamten Kapitels betreffen nur das Bundesland Baden-Württemberg Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt GLEICH (05 ODER 07 ODER 09)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ErstbefundeVerlegung |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ErstbefundeVerlegung | Erstbefunde Verlegung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Beatmung bei Verlegung
1..1 RerforderlicheinmalKode5117

Beatmung (außer Heimbeatmung)

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VBeatmung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VBeatmung | Beatmung bei Verlegung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Differenzierte Beatmung (FiO₂ > 0,4)
1..1 RerforderlicheinmalKode5118

differenzierte Beatmung

Differenzierte Beatmung bedeutet FiO2 > 0,4.

Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Beatmung dokumentiert wurde.

Kommentar

Pflicht wenn:

VBeatmung GLEICH 01 Wenn VBeatmung GLEICH 01, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VBeatmungDetail |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VBeatmungDetail | Differenzierte Beatmung (FiO₂ > 0,4) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Katecholaminpflichtig
1..1 RerforderlicheinmalKode5119

Katecholaminpflichtigkeit

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KatecholaminPflicht |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KatecholaminPflicht | Katecholaminpflichtig | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Mehr als ein Katecholamin
1..1 RerforderlicheinmalKode5120

differenzierte Katecholamin-Therapie

Differenzierte Katecholamin-Therapie bedeutet mehr als ein Katecholamin.

Pflicht, wenn im Kapitel "Erstbefunde Verlegung" eine Katecholaminpflichtigkeit dokumentiert wurde.

Kommentar

Pflicht wenn:

KatecholaminPflicht GLEICH 01 Wenn KatecholaminPflicht GLEICH 01, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KatecholaminTherapie |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KatecholaminTherapie | Mehr als ein Katecholamin | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Laufende Sedierung oder Narkose
1..1 RerforderlicheinmalKode5121

fortlaufende Sedierung/Narkose

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | FortlaufendSedierung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| FortlaufendSedierung | Laufende Sedierung oder Narkose | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vigilanzminderung (GCS < 9)
1..1 RerforderlicheinmalKode5122

deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen

Deutliche Vigilanzminderung mit Einschränkung von Schutzreflexen gilt bei GCS < 9.

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VigilanzMinderung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VigilanzMinderung | Vigilanzminderung (GCS < 9) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Invasive Blutdruckmessung
1..1 RerforderlicheinmalKode5123

invasive Blutdruckmessung

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | InvasivBlutdruck |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| InvasivBlutdruck | Invasive Blutdruckmessung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Spezielle Devices
1..* RerforderlichwiederholbarKode5124

spezielle Devices

Siehe Exporthinweise zu Option "Sonstige".

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SpezDevices |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Spezielle Devices](ValueSet-aktin-vs-spezielle-devices.md) | 2.16.840.1.113883.2.6.60.9.11.49 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine speziellen Devices eingesetztAusnahme | -1 | keine speziellen Devices eingesetzt | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| Impella | 01 | Impella | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| externer Schrittmacher | 02 | externer Schrittmacher | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| IABP | 03 | IABP | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| ECMO | 04 | ECMO | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |
| Sonstige | 98 | Sonstige | [Spezielle Devices](CodeSystem-aktin-cs-spezielle-devices.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SpezDevices | Spezielle Devices | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Anzahl Perfusoren
1..1 RerforderlicheinmalZähler5125

Anzahl der Perfusoren; Einstellige numerische Angabe (0 bis 9)

Kommentar

Wenn Kapitel "ErstbefundeVerlegung" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 9 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnzahlPerfusor |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnzahlPerfusor | Anzahl Perfusoren | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einschätzung ärztliche Verlegungsbegleitung
1..1 Rerforderlicheinmal3 Elemente5126

Pflicht für NA-Protokolle, wenn laut Feld EinsatzArt eine Verlegung mit physisch anwesendem NA oder ein Intensivtransport stattfindet.

(Für RD-Protokolle ist dieses Kapitel nie Pflicht.)

Kommentar

Die Abhängigkeiten des gesamten Kapitels betreffen nur das Bundesland Baden-Württemberg Pflicht wenn:

Protokolltyp GLEICH NA UND EinsatzArt GLEICH (05 ODER 07 ODER 09)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinschaetzungVerlegungsarzt |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinschaetzungVerlegungsarzt | Einschätzung ärztliche Verlegungsbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Indikation Arztbegleitung
1..1 RerforderlicheinmalKode5127

Indikation Arztbegleitung gegeben

Kommentar

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | IndikationArztbegleitung |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| IndikationArztbegleitung | Indikation Arztbegleitung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitliche Dringlichkeit
1..1 RerforderlicheinmalKode5128

Einschätzung der zeitlichen Dringlichkeit durch; Transportarzt

Kommentar

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZDringlichkeit |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zeitliche Dringlichkeit](ValueSet-aktin-vs-zeitliche-dringlichkeit.md) | 2.16.840.1.113883.2.6.60.9.11.50 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Notfall - schnellstmöglich, vitale Indikation | 01 | Notfall - schnellstmöglich, vitale Indikation | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |
| dringlich - zeitnah, keine vitale Indikation | 02 | dringlich - zeitnah, keine vitale Indikation | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |
| planbar - Stunden oder Tage, nicht dringlich | 03 | planbar - Stunden oder Tage, nicht dringlich | [Zeitliche Dringlichkeit](CodeSystem-aktin-cs-zeitliche-dringlichkeit.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZDringlichkeit | Zeitliche Dringlichkeit | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Indikation Intensivtransport
1..* RerforderlichwiederholbarKode5129

Indikation Intensivtransport

Siehe Exporthinweise zu Option "Sonstige".

Die Antwort NEIN ist implausibel, wenn im Kapitel "ErstbefundeVerlegung" sowohl eine Beatmung als auch eine Katecholaminpflichtigkeit dokumentiert sind.

Kommentar

Wenn VBeatmung GLEICH 01 UND KatecholaminPflicht GLEICH 01, dann ist Code 00 unzulässig.

Wenn Kapitel "EinschaetzungVerlegungsarzt" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | IndikationIT |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Indikation Intensivtransport](ValueSet-aktin-vs-indikation-intensivtransport.md) | 2.16.840.1.113883.2.6.60.9.11.51 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nein | 00 | nein | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, Patientenzustand | 01 | ja, Patientenzustand | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, intensivmedizinische Personalqualifikation erforderlich | 02 | ja, intensivmedizinische Personalqualifikation erforderlich | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, medizintechnische Ausstattung der Regelrettung nicht ausreichend | 03 | ja, medizintechnische Ausstattung der Regelrettung nicht ausreichend | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |
| ja, Sonstiges | 98 | ja, Sonstiges | [Indikation Intensivtransport](CodeSystem-aktin-cs-indikation-intensivtransport.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| IndikationIT | Indikation Intensivtransport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Diagnosen
1..1 Rerforderlicheinmal1 Element5130

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Hinweis für BW: Wenn eine Diagnose, für die ein Indikator zur Eignung der Zielklinik oder zur leitliniengerechten Versorgung dieser Diagnose existiert, im Diagnosen-Feld dokumentiert ist, wird auch eine entsprechend geeignete Zielklinik und leitliniengerechte Versorgung erwartet. Eher unwahrscheinliche Differentialdiagnosen sollen im Freitext dokumentiert werden.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Diagnosen |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Diagnosen | Diagnosen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Verdachtsdiagnosen
1..* RerforderlichwiederholbarKode5131

Verdachtsdiagnose(n)

Hier sollen nur einsatzrelevante Diagnosen und keine Vorerkrankungen dokumentiert werden.

* (Verdachts-)Diagnose der Notärztin/des Notarztes bzw. der Notfallsanitäterin/des Notfallsanitäters
* Verstorbene Patienten können mit 1220 = Herz-Kreislauf-Stillstand oder 1813 = SIDS codiert werden.
* Bei einer Anaphylaxie Grad 4 soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden.
* Bei tödlichen Verletzungen soll zusätzlich die Diagnose 1220 = Herz-Kreislauf-Stillstand dokumentiert werden.
* Bitte die Differenzierung zwischen hypertensivem Notfall (mit Organschäden und Lebensgefahr, z.B. AP- Beschwerden, Lungenödem, neurologische Symptome) und hypertensiver Entgleisung (ohne Organschäden/Lebensgefahr) beachten!

Kommentar

Wenn Kapitel "Diagnosen" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Diagnose |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Diagnose |
| DIVI-Kapitel | Erkrankungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Verdachtsdiagnosen](ValueSet-aktin-vs-verdachtsdiagnosen.md) | 2.16.840.1.113883.2.6.60.9.11.52 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Hirninfarkt, TIA, intrakranielle Blutung (1101 bis 1104) | 1100 | Hirninfarkt, TIA, intrakranielle Blutung (1101 bis 1104) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| TIA | 1101 | TIA | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hirninfarkt | 1102 | Hirninfarkt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ICB (klin. Diagn.) | 1103 | ICB (klin. Diagn.) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| SAB (klin. Diagn.) | 1104 | SAB (klin. Diagn.) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Krampfanfall | 1105 | Krampfanfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Fieberkrampf | 1106 | Fieberkrampf | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Status Epilepticus | 1107 | Status Epilepticus | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Meningitis - Encephalitis | 1108 | Meningitis - Encephalitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung ZNS | 1198 | sonstige Erkrankung ZNS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ACS | 1201 | ACS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| STEMI VW | 1202 | STEMI VW | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| STEMI HW | 1203 | STEMI HW | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Thoraxschmerz unklarer Genese | 1204 | Thoraxschmerz unklarer Genese | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Kardiogener Schock | 1205 | Kardiogener Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| tachykarde Rhythmusstörung | 1206 | tachykarde Rhythmusstörung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| bradykarde Rhythmusstörung | 1207 | bradykarde Rhythmusstörung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| PM-Fehlfunktion | 1208 | PM-Fehlfunktion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| ICD-Fehlfunktion | 1209 | ICD-Fehlfunktion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Lungenembolie | 1210 | Lungenembolie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Herzinsuffizienz | 1211 | Herzinsuffizienz | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Lungenödem | 1212 | Lungenödem | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hypertensive Entgleisung | 1213 | hypertensive Entgleisung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hypertensiver Notfall | 1214 | hypertensiver Notfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Aortenaneurysma/-dissektion | 1215 | Aortenaneurysma/-dissektion | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hypotonie | 1216 | Hypotonie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| orthostatische Fehlregulation | 1217 | orthostatische Fehlregulation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Synkope | 1218 | Synkope | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Thrombose/arterieller Verschluss | 1219 | Thrombose/arterieller Verschluss | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Herz-Kreislauf-Stillstand | 1220 | Herz-Kreislauf-Stillstand | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| hämorrhagischer Schock | 1221 | hämorrhagischer Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Herz-Kreislauf | 1298 | sonstige Erkrankung Herz-Kreislauf | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Asthma (Anfall) | 1301 | Asthma (Anfall) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Status Asthmaticus | 1302 | Status Asthmaticus | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| exacerbierte COPD | 1303 | exacerbierte COPD | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Aspiration | 1304 | Aspiration | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Pneumonie/Bronchitis | 1305 | Pneumonie/Bronchitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Epiglottitis | 1306 | Epiglottitis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Pseudokrupp | 1307 | Pseudokrupp | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| anderer respiratorischer Infekt | 1308 | anderer respiratorischer Infekt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hyperventilationssyndrom | 1309 | Hyperventilationssyndrom | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Spontanpneumothorax | 1310 | Spontanpneumothorax | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hämoptysis | 1311 | Hämoptysis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Dyspnoe unklarer Ursache | 1312 | Dyspnoe unklarer Ursache | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Atmung | 1398 | sonstige Erkrankung Atmung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akutes Abdomen | 1401 | akutes Abdomen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| obere GI Blutung | 1402 | obere GI Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| untere GI Blutung | 1403 | untere GI Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Kolik (Galle, Niere,...) | 1404 | Kolik (Galle, Niere,...) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| (Infektiöse) Gastroenteritis | 1405 | (Infektiöse) Gastroenteritis | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Mesenterialinfarkt | 1406 | Mesenterialinfarkt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Abdomen | 1498 | sonstige Erkrankung Abdomen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Depression, Angst | 1501 | Depression, Angst | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Manie, Psychose | 1502 | Manie, Psychose | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Entzugssymptomatik, Delir | 1503 | Entzugssymptomatik, Delir | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Suizidalität | 1504 | Suizidalität | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| psychosoziale Krise | 1505 | psychosoziale Krise | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Psychiatrie | 1598 | sonstige Erkrankung Psychiatrie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hypoglykämie | 1601 | Hypoglykämie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hyperglykämie | 1602 | Hyperglykämie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Urämie/ANV | 1603 | Urämie/ANV | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Exsikkose | 1604 | Exsikkose | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Elektrolytstörungen | 1605 | Elektrolytstörungen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Stoffwechsel | 1698 | sonstige Erkrankung Stoffwechsel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schwangerschaft > 35. SSW (zur Entbindung in die Klinik) | 1701 | Schwangerschaft > 35. SSW (zur Entbindung in die Klinik) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schwangerschaftskomplikation (z. B. Eklampsie) | 1702 | Schwangerschaftskomplikation (z. B. Eklampsie) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Präklinische Geburt | 1703 | Präklinische Geburt | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Extrauterine Gravidität | 1704 | Extrauterine Gravidität | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| vaginale Blutung | 1705 | vaginale Blutung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung Gynäkologie | 1798 | sonstige Erkrankung Gynäkologie | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Anaphylaxie Grad 1/2 | 1801 | Anaphylaxie Grad 1/2 | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Anaphylaxie Grad 3/4 | 1802 | Anaphylaxie Grad 3/4 | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Alkohol | 1803 | Intoxikation Alkohol | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Drogen | 1804 | Intoxikation Drogen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Intoxikation Medikamente | 1805 | Intoxikation Medikamente | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Intoxikation | 1806 | sonstige Intoxikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akzidentelle Intoxikation | 1807 | akzidentelle Intoxikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Sepsis/sept. Schock | 1808 | Sepsis/sept. Schock | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hochkontagiöse Erreger (SARS, HKLE,...) | 1809 | Hochkontagiöse Erreger (SARS, HKLE,...) | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Infektionserkrankungen | 1810 | sonstige Infektionserkrankungen | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Hitzeerschöpfung, Hitzschlag | 1811 | Hitzeerschöpfung, Hitzschlag | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Unterkühlung/Erfrierung | 1812 | Unterkühlung/Erfrierung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| SIDS | 1813 | SIDS | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| akute Lumbago | 1814 | akute Lumbago | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Palliative Situation | 1815 | Palliative Situation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| medizinische Behandlungskomplikation | 1816 | medizinische Behandlungskomplikation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Epistaxis/HNO-Erkrankung | 1817 | Epistaxis/HNO-Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| urologische Erkrankung | 1818 | urologische Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Augenerkrankung | 1819 | Augenerkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstiger akuter Schmerzzustand | 1820 | sonstiger akuter Schmerzzustand | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Schock unklarer Genese | 1821 | Schock unklarer Genese | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Erysipel | 1822 | Erysipel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| sonstige Erkrankung | 1898 | sonstige Erkrankung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| führendes soziales Problem | 1899 | führendes soziales Problem | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| keine Erkrankung/Verletzung feststellbar | 9999 | keine Erkrankung/Verletzung feststellbar | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2001 | SHT: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2002 | SHT: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2003 | SHT: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2004 | SHT: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2101 | Trauma Gesicht/Kopf/Hals: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2102 | Trauma Gesicht/Kopf/Hals: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2103 | Trauma Gesicht/Kopf/Hals: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2104 | Trauma Gesicht/Kopf/Hals: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2201 | Trauma HWS: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2202 | Trauma HWS: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2203 | Trauma HWS: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2204 | Trauma HWS: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2301 | Trauma Thorax: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2302 | Trauma Thorax: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2303 | Trauma Thorax: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2304 | Trauma Thorax: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2401 | Trauma Abdomen: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2402 | Trauma Abdomen: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2403 | Trauma Abdomen: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2404 | Trauma Abdomen: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2501 | Trauma BWS/LWS: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2502 | Trauma BWS/LWS: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2503 | Trauma BWS/LWS: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2504 | Trauma BWS/LWS: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2601 | Trauma Becken: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2602 | Trauma Becken: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2603 | Trauma Becken: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2604 | Trauma Becken: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2701 | Trauma obere Extremität: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2702 | Trauma obere Extremität: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2703 | Trauma obere Extremität: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2704 | Trauma obere Extremität: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2801 | Trauma untere Extremität: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2802 | Trauma untere Extremität: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2803 | Trauma untere Extremität: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2804 | Trauma untere Extremität: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2901 | Trauma Weichteile: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2902 | Trauma Weichteile: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2903 | Trauma Weichteile: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2904 | Trauma Weichteile: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| leicht | 2911 | Trauma Gefäßverletzungen: leicht | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| mittel | 2912 | Trauma Gefäßverletzungen: mittel | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| schwer | 2913 | Trauma Gefäßverletzungen: schwer | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| lebensbedrohlich oder tödlich | 2914 | Trauma Gefäßverletzungen: lebensbedrohlich oder tödlich | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Verbrennung/Verbrühung | 3001 | Verbrennung/Verbrühung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Inhalationstrauma/Rauchgasinhalation | 3002 | Inhalationstrauma/Rauchgasinhalation | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Elektrounfall | 3003 | Elektrounfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Verätzung | 3004 | Verätzung | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| (Beinahe-) Ertrinken | 3005 | (Beinahe-) Ertrinken | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Tauchunfall | 3006 | Tauchunfall | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |
| Sonstige | 3098 | Sonstige | [Verdachtsdiagnosen](CodeSystem-aktin-cs-verdachtsdiagnosen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Diagnose | Verdachtsdiagnosen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Verletzungen im Detail
1..1 Rerforderlicheinmal5 Elemente5144

Pflicht für NA- und RD-Protokolle, wenn mindestens eine Verletzung aus Diagnosecodeliste mit führender 2 vorhanden.

Kommentar

Pflicht wenn:

Mindestens ein Diagnose-Code GLEICH 2nnn

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | VerletzungenDetails |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| VerletzungenDetails | Verletzungen im Detail | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Verletzungsmuster
1..1 RerforderlicheinmalKode5145

Verletzungsmuster

Polytrauma: Gleichzeitig entstandene Verletzungen mehrerer Körperregionen oder Organsysteme, wobei wenigstens eine Verletzung oder die Kombination mehrerer lebensbedrohlich ist.

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Verletzungsmuster |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Verletzungsmuster](ValueSet-aktin-vs-verletzungsmuster.md) | 2.16.840.1.113883.2.6.60.9.11.53 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Einzelverletzung | 01 | Einzelverletzung | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |
| Mehrfachverletzung | 02 | Mehrfachverletzung | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |
| Polytrauma (nach Tscherne) | 03 | Polytrauma (nach Tscherne) | [Verletzungsmuster](CodeSystem-aktin-cs-verletzungsmuster.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Verletzungsmuster | Verletzungsmuster | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallursache
1..1 RerforderlicheinmalKode5146

Unfallursache

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallursache |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallursache (Präklinik)](ValueSet-aktin-vs-unfallursache.md) | 2.16.840.1.113883.2.6.60.9.11.54 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Unfall | 01 | Unfall | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| Verdacht auf Gewaltanwendung | 02 | Verdacht auf Gewaltanwendung | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| Verdacht auf Suizid(versuch) | 03 | Verdacht auf Suizid(versuch) | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallursache](CodeSystem-aktin-cs-unfallursache.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallursache | Unfallursache | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallmechanismus
1..* RerforderlichwiederholbarKode5147

Unfallmechanismus

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallmechanismus |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallmechanismus](ValueSet-aktin-vs-unfallmechanismus.md) | 2.16.840.1.113883.2.6.60.9.11.55 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| stumpf | 01 | stumpf | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| penetrierend | 02 | penetrierend | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| Amputation | 03 | Amputation | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallmechanismus](CodeSystem-aktin-cs-unfallmechanismus.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallmechanismus | Unfallmechanismus | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Unfallhergang
1..* RerforderlichwiederholbarKode5148

Unfallhergang

Kommentar

Wenn Kapitel "VerletzungenDetails" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Unfallhergang |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Unfallhergang](ValueSet-aktin-vs-unfallhergang.md) | 2.16.840.1.113883.2.6.60.9.11.56 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| PKW-Insasse | 01 | PKW-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| LKW-Insasse | 02 | LKW-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Bus-Insasse | 03 | Bus-Insasse | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Motorradfahrer/-sozius | 04 | Motorradfahrer/-sozius | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Fahrrad | 05 | Fahrrad | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| unterstütztes Fahrrad (E-Bike/Pedelec) | 06 | unterstütztes Fahrrad (E-Bike/Pedelec) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| E-Scooter | 07 | E-Scooter | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Fußgänger angefahren | 08 | Fußgänger angefahren | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| sonstiger Verkehrsunfall | 09 | sonstiger Verkehrsunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| (Ab)Sturz mit Fallhöhe mehr als 3m (Kinder jünger als 2 Jahre: Fallhöhe mehr als 90cm, Kinder 2-14 Jahre: Fallhöhe mehr als 1,5m) | 10 | (Ab)Sturz mit Fallhöhe mehr als 3m (Kinder jünger als 2 Jahre: Fallhöhe mehr als 90cm, Kinder 2-14 Jahre: Fallhöhe mehr als 1,5m) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| (Ab)Sturz mit Fallhöhe maximal 3m (Kinder jünger als 2 Jahre: Fallhöhe maximal 90cm, Kinder 2-14 Jahre: Fallhöhe maximal 1,5m) | 11 | (Ab)Sturz mit Fallhöhe maximal 3m (Kinder jünger als 2 Jahre: Fallhöhe maximal 90cm, Kinder 2-14 Jahre: Fallhöhe maximal 1,5m) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| ebenerdiger Sturz | 12 | ebenerdiger Sturz | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Schlagverletzung (Gegenstand, Ast,…) | 13 | Schlagverletzung (Gegenstand, Ast,…) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Schussverletzung | 14 | Schussverletzung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Stichverletzung | 15 | Stichverletzung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Gewaltverbrechen | 16 | Gewaltverbrechen | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Explosion/Verpuffung (thermomech. Kombiverletzung) | 17 | Explosion/Verpuffung (thermomech. Kombiverletzung) | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Verschüttung | 18 | Verschüttung | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Arbeitsunfall | 19 | Arbeitsunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| Sportunfall | 20 | Sportunfall | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| andere Unfallarten | 98 | andere Unfallarten | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Unfallhergang](CodeSystem-aktin-cs-unfallhergang.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Unfallhergang | Unfallhergang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Helm getragen
1..1 RerforderlicheinmalKode5149

Helm Patient

Hat der/die Verunfallte zum Zeitpunkt des Unfalls einen Helm getragen?

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | HelmPat |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | VerletzungenDetails |
| DIVI-Kapitel | Verletzungen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [unbekannt / Ja / Nein](ValueSet-aktin-vs-unbekannt-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.17 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| unbekanntAusnahme | 00 | unbekannt | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Ja | 01 | Ja | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |
| Nein | 02 | Nein | [unbekannt / Ja / Nein](CodeSystem-aktin-cs-unbekannt-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| HelmPat | Helm getragen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Scores
1..1 Rerforderlicheinmal2 Elemente5157

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt..

Pflicht für RD-Protokolle, wenn ein Patientenkontakt stattgefunden hat, außer wenn es sich um einen Krankentransport, eine Hilfeleistung, eine Unterstützung eines anderen Rettungsmittels oder um eine Verlegung mit physisch anwesendem Notarzt handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (05 ODER 08)

UND EinsatzArt NICHT (05 ODER 07 ODER 10)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Scores |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Scores | Scores | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

NACA-Score
1..1 RerforderlicheinmalKode5158

Subjektive Einschätzung der Schwere der Erkrankung oder Verletzung durch das rettungsdienstliche Personal. Es gilt die jeweils schlimmste Ausprägung im Einsatzverlauf.

Kommentar

Wenn Kapitel "Scores" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NACAScore |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Scores |
| DIVI-Kapitel | Erstdiagnosen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [NACA-Score](ValueSet-aktin-vs-naca-score.md) | 2.16.840.1.113883.2.6.60.9.11.62 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| geringfügige Störung | 01 | geringfügige Störung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| ambulante Abklärung | 02 | ambulante Abklärung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| stationäre Behandlung | 03 | stationäre Behandlung | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| akute Lebensgefahr nicht auszuschließen | 04 | akute Lebensgefahr nicht auszuschließen | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| akute Lebensgefahr | 05 | akute Lebensgefahr | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| primär erfolgreiche Reanimation | 06 | primär erfolgreiche Reanimation | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| Tod | 07 | Tod | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [NACA-Score](CodeSystem-aktin-cs-naca-score.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NACAScore | NACA-Score | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

M-NACA-Score (berechnet)
1..1 RerforderlicheinmalKode5159

M-NACAScore

Objektivierung des NACA Scores.

Soll aus dokumentierten Feldern berechnet werden!

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MNACAScore |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Scores |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [M-NACA Score](ValueSet-aktin-vs-m-naca-score.md) | 2.16.840.1.113883.2.6.60.9.11.63 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| leichte Störung | 02 | leichte Störung | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| mäßige Störung | 03 | mäßige Störung | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| drohende Lebensgefahr | 04 | drohende Lebensgefahr | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| akute Lebensgefahr | 05 | akute Lebensgefahr | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| erfolgreiche Reanimation | 06 | erfolgreiche Reanimation | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| Biolog. Tod vorliegend - erfolglose Reanimation | 07 | Biolog. Tod vorliegend - erfolglose Reanimation | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |
| nicht errechenbarAusnahme | 99 | nicht errechenbar | [M-NACA Score](CodeSystem-aktin-cs-m-naca-score.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MNACAScore | M-NACA-Score (berechnet) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Rettungsdienstliche Maßnahmen
1..1 Rerforderlicheinmal9 Elemente5160

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | RDMassnahmen |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| RDMassnahmen | Rettungsdienstliche Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Atemwegsmaßnahmen
1..* RerforderlichwiederholbarKode5161

Airway Maßnahmen

bei vorbestehendem Tracheostoma ohne eigene Maßnahmen soll "keine Maßnahmen durchgeführt" codiert werden

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Airway |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Airway Maßnahmen](ValueSet-aktin-vs-airway-massnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.64 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Maßnahmen durchgeführtAusnahme | -1 | keine Maßnahmen durchgeführt | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Freimachen/Freihalten der Atemwege (z.B. Guedel/WendlTubus)/Absaugen | 01 | Freimachen/Freihalten der Atemwege (z.B. Guedel/WendlTubus)/Absaugen | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Maskenbeatmung unmöglich | 02 | Maskenbeatmung unmöglich | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| supraglott. Atemwegshilfe SGA | 03 | supraglott. Atemwegshilfe SGA | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Atemwegszugang erschwert | 04 | Atemwegszugang erschwert | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Endotrachealtubus | 05 | Endotrachealtubus | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Intubation erschwert, mehr als 2 Versuche | 06 | Intubation erschwert, mehr als 2 Versuche | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Koniotomie/chir. Atemweg | 07 | Koniotomie/chir. Atemweg | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Trachealkanülenwechsel | 08 | Trachealkanülenwechsel | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |
| Sonstige | 98 | Sonstige | [Airway Maßnahmen](CodeSystem-aktin-cs-airway-massnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Airway | Atemwegsmaßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemunterstützung und Beatmung
1..* RerforderlichwiederholbarKode5162

Atemunterstützung - Beatmung

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemunterst |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Atemunterstützung - Beatmung](ValueSet-aktin-vs-atemunterstuetzung-beatmung.md) | 2.16.840.1.113883.2.6.60.9.11.65 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Atemunterstützung durchgeführtAusnahme | -1 | keine Atemunterstützung durchgeführt | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| Sauerstoffgabe (Sonde/Maske) | 01 | Sauerstoffgabe (Sonde/Maske) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| manuell unterstützte Spontanatmung (Maske/Beutel) | 02 | manuell unterstützte Spontanatmung (Maske/Beutel) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel) | 03 | manuelle Beatmung bei fehlender Spontanatmung (Maske/Beutel) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| maschinell unterstützte Maskenbeatmung (NIV) | 04 | maschinell unterstützte Maskenbeatmung (NIV) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| maschinelle invasive Beatmung (unterstützt oder kontrolliert) | 05 | maschinelle invasive Beatmung (unterstützt oder kontrolliert) | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |
| Sonstige | 98 | Sonstige | [Atemunterstützung - Beatmung](CodeSystem-aktin-cs-atemunterstuetzung-beatmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemunterst | Atemunterstützung und Beatmung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Gefäßzugang
1..* RerforderlichwiederholbarKode5163

Medikamentenzugang

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | CirculationZugang |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medikamentenzugang](ValueSet-aktin-vs-medikamentenzugang.md) | 2.16.840.1.113883.2.6.60.9.11.66 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein Zugang gelegtAusnahme | -1 | kein Zugang gelegt | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| PVK | 01 | PVK | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| ZVK | 02 | ZVK | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Shaldon- oder anderer großlumiger Katheter | 03 | Shaldon- oder anderer großlumiger Katheter | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| IO Punktion | 04 | IO Punktion | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Zugang vorhanden/durch Andere | 97 | Zugang vorhanden/durch Andere | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |
| Sonstige | 98 | Sonstige | [Medikamentenzugang](CodeSystem-aktin-cs-medikamentenzugang.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| CirculationZugang | Gefäßzugang | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Spezielle Maßnahmen
1..* RerforderlichwiederholbarKode5164

Spezielle Maßnahmen

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SpezMassn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Spezielle Maßnahmen](ValueSet-aktin-vs-spezielle-massnahmen.md) | 2.16.840.1.113883.2.6.60.9.11.67 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine speziellen Maßnahmen durchgeführtAusnahme | -1 | keine speziellen Maßnahmen durchgeführt | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kühlung lokal | 01 | Kühlung lokal | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kühlung systemisch | 02 | Kühlung systemisch | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Wärmemanagement | 03 | Wärmemanagement | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Entbindung | 04 | Entbindung | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Neugeborenenversorgung | 05 | Neugeborenenversorgung | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Krisenintervention | 06 | Krisenintervention | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Kardioversion | 07 | Kardioversion | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Notfallnarkose | 08 | Notfallnarkose | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Tourniquet | 09 | Tourniquet | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Hämostyptica | 10 | Hämostyptica | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Thoraxdrainage/Entlastungspunktion | 11 | Thoraxdrainage/Entlastungspunktion | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Thorakotomie | 12 | Thorakotomie | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| REBOA (resuscitative endovascular balloon occlusion of the aorta) | 13 | REBOA (resuscitative endovascular balloon occlusion of the aorta) | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |
| Sonstige | 98 | Sonstige | [Spezielle Maßnahmen](CodeSystem-aktin-cs-spezielle-massnahmen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SpezMassn | Spezielle Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

12-Kanal-EKG
1..* RerforderlichwiederholbarKode5165

Dokumentation eines 12-Kanal-EKGs

Pflicht bei dokumentiertem ACS, STEMI oder Thoraxschmerz unklarer Genese

Kommentar

Pflicht wenn:

Diagnose ENTHÄLT (1201 ODER 1202 ODER 1203 ODER 1204)

Wenn EKG12Kanal Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKG12Kanal |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | ErsteMesswerte |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [12-Kanal-EKG](ValueSet-aktin-vs-12-kanal-ekg.md) | 2.16.840.1.113883.2.6.60.9.11.68 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein 12-Kanal-EKG durchgeführtAusnahme | -1 | kein 12-Kanal-EKG durchgeführt | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| durch eigenes RM vor Ort | 01 | durch eigenes RM vor Ort | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| durch Andere | 02 | durch Andere | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| telemetrische Übermittlung an Zielklinik | 03 | telemetrische Übermittlung an Zielklinik | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |
| nicht durchführbarAusnahme | 04 | nicht durchführbar | [12-Kanal-EKG](CodeSystem-aktin-cs-12-kanal-ekg.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKG12Kanal | 12-Kanal-EKG | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Medizintechnik
1..* RerforderlichwiederholbarKode5166

Medizintechnik

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Medizintechnik |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medizintechnik](ValueSet-aktin-vs-medizintechnik.md) | 2.16.840.1.113883.2.6.60.9.11.69 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Medizintechnik eingesetztAusnahme | -1 | keine Medizintechnik eingesetzt | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| invasive RR-Messung | 01 | invasive RR-Messung | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| ZVD | 02 | ZVD | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| ICP | 03 | ICP | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Ultraschall (Sono/Echo) | 04 | Ultraschall (Sono/Echo) | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Notfallpacer | 05 | Notfallpacer | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Spritzenpumpe(n) | 06 | Spritzenpumpe(n) | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Videolaryngoskopie | 07 | Videolaryngoskopie | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Transportinkubator | 08 | Transportinkubator | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |
| Sonstige | 98 | Sonstige | [Medizintechnik](CodeSystem-aktin-cs-medizintechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Medizintechnik | Medizintechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lagerung und Rettungstechnik
1..* RerforderlichwiederholbarKode5167

Lagerungs- und Rettungstechnik

Mit HWS-Immobilisation ist nicht nur die Anlage einer Cervicalstütze gemeint, sondern auch andere Methoden der Immobilisation wie z.B. Headblocks.

Kommentar

Wenn Kapitel "RDMassnahmen" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | LagTrans |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lagerungs- und Rettungstechnik](ValueSet-aktin-vs-lagerungs-und-rettungstechnik.md) | 2.16.840.1.113883.2.6.60.9.11.70 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Lagerungs- und RettungstechnikAusnahme | -1 | keine Lagerungs- und Rettungstechnik | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| OK Hochlagerung | 01 | OK Hochlagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Flachlagerung | 02 | Flachlagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Schocklagerung | 03 | Schocklagerung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| stabile Seitenlage | 04 | stabile Seitenlage | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| sitzender Transport | 05 | sitzender Transport | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Cervicalstütze/HWS-Immobilisation | 06 | Cervicalstütze/HWS-Immobilisation | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Spineboard | 07 | Spineboard | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Schaufeltrage | 08 | Schaufeltrage | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Vakuummatratze | 09 | Vakuummatratze | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| (Extremitäten-)Schienung | 10 | (Extremitäten-)Schienung | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Reposition | 11 | Reposition | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Verband | 12 | Verband | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Beckenschlinge | 13 | Beckenschlinge | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |
| Sonstige | 98 | Sonstige | [Lagerungs- und Rettungstechnik](CodeSystem-aktin-cs-lagerungs-und-rettungstechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| LagTrans | Lagerung und Rettungstechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eigenverantwortliche heilkundliche Maßnahmen
1..* RerforderlichwiederholbarKode5168

Durchführung heilkundlicher Maßnahmen

Hiermit sind durchgeführte heilkundliche Maßnahmen durch Notfallsanitäter gemeint

Kommentar

Pflicht wenn:

Protokolltyp GLEICH RD UND DokRM GLEICH (02 ODER 15)

Wenn DurchfHeilkundlMassn Pflicht, dann ist -2 unzulässig.

Kombinationen mit 03 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | DurchfHeilkundlMassn |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | RDMassnahmen |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [ja, Medikamentengabe / ja, Maßnahmen / nein](ValueSet-aktin-vs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) | 2.16.840.1.113883.2.6.60.9.11.71 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ja, Medikamentengabe | 01 | ja, Medikamentengabe | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |
| ja, Maßnahmen | 02 | ja, Maßnahmen | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |
| nein | 03 | nein | [ja, Medikamentengabe / ja, Maßnahmen / nein](CodeSystem-aktin-cs-eigenstaendig-oder-eigenverantwortlich-durchgefu.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| DurchfHeilkundlMassn | Eigenverantwortliche heilkundliche Maßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Behandlungspfad
1..* RerforderlichwiederholbarKode5169

Hier soll dokumentiert werden, welcher Behandlungspfad genutzt wurde (sinngleich Standardarbeitsanweisungen, Algorithmen, Handlungsempfehlungen etc. nach örtlicher Vorgabe)

Kommentar

Pflicht wenn:

Protokolltyp GLEICH RD UND DurchfHeilkundlMassn GLEICH (01 ODER 02)

Wenn Behandlungspfad Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Behandlungspfad |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | RDMassnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Behandlungspfad | Behandlungspfad | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Medikamentöse Therapie
1..1 Rerforderlicheinmal2 Elemente5199

Pflicht für NA-Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt.

Pflicht für RD Protokolle, wenn ein Patientenkontakt stattgefunden hat - außer wenn es sich um einen Krankentransport, eine primäre Todesfeststellung (ohne CPR), eine Hilfeleistung oder eine Unterstützung eines anderen Rettungsmittels handelt oder ein physisch anwesender NA primär mitalarmiert oder nachgefordert wurde.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (01 ODER 03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND KeinTranspMitPat NICHT (02 ODER 05 ODER 08)

UND NotarztNachgefordert GLEICH 02 UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MedikamentoeseTherapie |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MedikamentoeseTherapie | Medikamentöse Therapie | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einzelne Medikamentengabe
1..* Rerforderlichwiederholbar1 Element5281

Eine einzelne Medikamentengabe: das Medikament mit Applikationsweg und die zugehörige Dosis. Die Gruppe wird je Medikament wiederholt.

Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Medikamente und Dosis als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | MedikamentengabeEintrag |

Quelle:
AKTIN-Modellierung in ART-DECOR, Ergänzung zur Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| MedikamentengabeEintrag | Einzelne Medikamentengabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Medikamente
1..1 RerforderlicheinmalKode5200

Medikamentencodes für Art des Medikaments und Applikationsweg

Nur einsatzrelevante Medikamente dokumentieren.

Auch eine Vorbehandlung durch Andere soll dokumentiert werden, da diese für verschiedene Indikatoren relevant sein kann (für jede Medikamenten-Gruppe separat dokumentierbar).

Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

Kommentar

Wenn Kapitel "MedikamentoeseTherapie" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 999999 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Medikamentengabe |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | MedikamentoeseTherapie |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Medikamente](ValueSet-aktin-vs-medikamente.md) | 2.16.840.1.113883.2.6.60.9.11.82 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Fentanyl i.v. | 1001iv | Fentanyl i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl i.o. | 1001io | Fentanyl i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl i.m. | 1001im | Fentanyl i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl s.c. | 1001sc | Fentanyl s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl nasal | 1001nl | Fentanyl nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl sublingual/bukkal | 1001sl | Fentanyl sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fentanyl transdermal | 1001td | Fentanyl transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.v. | 1002iv | Morphin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.o. | 1002io | Morphin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin i.m. | 1002im | Morphin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin s.c. | 1002sc | Morphin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin nasal | 1002nl | Morphin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin oral | 1002po | Morphin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Morphin transdermal | 1002td | Morphin transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.v. | 1003iv | Piritramid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.o. | 1003io | Piritramid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid i.m. | 1003im | Piritramid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Piritramid s.c. | 1003sc | Piritramid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil i.v. | 1004iv | Sufentanil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil i.o. | 1004io | Sufentanil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil nasal | 1004nl | Sufentanil nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Sufentanil sublingual/bukkal | 1004sl | Sufentanil sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.v. | 1005iv | anderes Opioid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.o. | 1005io | anderes Opioid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid i.m. | 1005im | anderes Opioid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid s.c. | 1005sc | anderes Opioid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid nasal | 1005nl | anderes Opioid nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid oral | 1005po | anderes Opioid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid sublingual/bukkal | 1005sl | anderes Opioid sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid rektal | 1005rl | anderes Opioid rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| anderes Opioid transdermal | 1005td | anderes Opioid transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol i.v. | 1006iv | Metamizol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol i.o. | 1006io | Metamizol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metamizol oral | 1006po | Metamizol oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol i.v. | 1007iv | Paracetamol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol i.o. | 1007io | Paracetamol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol oral | 1007po | Paracetamol oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Paracetamol rektal | 1007rl | Paracetamol rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon i.v. | 1008iv | Oxycodon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon i.o. | 1008io | Oxycodon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon s.c. | 1008sc | Oxycodon s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon oral | 1008po | Oxycodon oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxycodon sublingual/bukkal | 1008sl | Oxycodon sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.v. | 1009iv | Ketamin/Esketamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.o. | 1009io | Ketamin/Esketamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin i.m. | 1009im | Ketamin/Esketamin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin s.c. | 1009sc | Ketamin/Esketamin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin nasal | 1009nl | Ketamin/Esketamin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin inhalativ | 1009ih | Ketamin/Esketamin inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ketamin/Esketamin rektal | 1009rl | Ketamin/Esketamin rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) i.v. | 1010iv | NSAID (z.B. Ibuprofen, Diclofenac) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) i.o. | 1010io | NSAID (z.B. Ibuprofen, Diclofenac) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) oral | 1010po | NSAID (z.B. Ibuprofen, Diclofenac) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NSAID (z.B. Ibuprofen, Diclofenac) rektal | 1010rl | NSAID (z.B. Ibuprofen, Diclofenac) rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lokalanästhetikum (z.B. Lidocain) s.c. | 1011sc | Lokalanästhetikum (z.B. Lidocain) s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lokalanästhetikum (z.B. Lidocain) transdermal | 1011td | Lokalanästhetikum (z.B. Lidocain) transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Analgetika (sämtliche Applikationsformen) | 1097xx | vorbehandelt mit Analgetika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.v. | 1098iv | sonstiges Analgetikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.o. | 1098io | sonstiges Analgetikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum i.m. | 1098im | sonstiges Analgetikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum s.c. | 1098sc | sonstiges Analgetikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum nasal | 1098nl | sonstiges Analgetikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum inhalativ | 1098ih | sonstiges Analgetikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum oral | 1098po | sonstiges Analgetikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum sublingual/bukkal | 1098sl | sonstiges Analgetikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum rektal | 1098rl | sonstiges Analgetikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Analgetikum transdermal | 1098td | sonstiges Analgetikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker i.v. | 1101iv | Betablocker i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker i.o. | 1101io | Betablocker i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Betablocker oral | 1101po | Betablocker oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron i.v. | 1102iv | Amiodaron i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron i.o. | 1102io | Amiodaron i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Amiodaron oral | 1102po | Amiodaron oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Adenosin i.v. | 1103iv | Adenosin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Adenosin i.o. | 1103io | Adenosin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin i.v. | 1104iv | Atropin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin i.o. | 1104io | Atropin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil i.v. | 1105iv | Verapamil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil i.o. | 1105io | Verapamil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Verapamil oral | 1105po | Verapamil oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ajmalin i.v. | 1106iv | Ajmalin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ajmalin i.o. | 1106io | Ajmalin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Digitalisglykosid i.v. | 1107iv | Digitalisglykosid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Digitalisglykosid i.o. | 1107io | Digitalisglykosid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lidocain i.v. | 1108iv | Lidocain i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lidocain i.o. | 1108io | Lidocain i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen) | 1197xx | vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.v. | 1198iv | sonstiges Antiarrhythmikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.o. | 1198io | sonstiges Antiarrhythmikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum i.m. | 1198im | sonstiges Antiarrhythmikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum s.c. | 1198sc | sonstiges Antiarrhythmikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum nasal | 1198nl | sonstiges Antiarrhythmikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum inhalativ | 1198ih | sonstiges Antiarrhythmikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum oral | 1198po | sonstiges Antiarrhythmikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum sublingual/bukkal | 1198sl | sonstiges Antiarrhythmikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum rektal | 1198rl | sonstiges Antiarrhythmikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiarrhythmikum transdermal | 1198td | sonstiges Antiarrhythmikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil i.v. | 1201iv | Flumazenil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil i.o. | 1201io | Flumazenil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Flumazenil nasal | 1201nl | Flumazenil nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Carbo medicinalis (Kohle) oral | 1202po | Carbo medicinalis (Kohle) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.v. | 1203iv | Naloxon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.o. | 1203io | Naloxon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon i.m. | 1203im | Naloxon i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon s.c. | 1203sc | Naloxon s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Naloxon nasal | 1203nl | Naloxon nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Physostigmin i.v. | 1204iv | Physostigmin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Physostigmin i.o. | 1204io | Physostigmin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin (als Antidot) i.v. | 1205iv | Atropin (als Antidot) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Atropin (als Antidot) i.o. | 1205io | Atropin (als Antidot) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Obidoxim i.v. | 1206iv | Obidoxim i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Obidoxim i.o. | 1206io | Obidoxim i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Hydroxocobalamin i.v. | 1207iv | Hydroxocobalamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Hydroxocobalamin i.o. | 1207io | Hydroxocobalamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumthiosulfat i.v. | 1208iv | Natriumthiosulfat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumthiosulfat i.o. | 1208io | Natriumthiosulfat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 4-Dimethylaminophenol (4-DMAP) i.v. | 1209iv | 4-Dimethylaminophenol (4-DMAP) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 4-Dimethylaminophenol (4-DMAP) i.o. | 1209io | 4-Dimethylaminophenol (4-DMAP) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Toloniumchlorid (Toluidinblau) i.v. | 1210iv | Toloniumchlorid (Toluidinblau) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Toloniumchlorid (Toluidinblau) i.o. | 1210io | Toloniumchlorid (Toluidinblau) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methylthioniniumchlorid (Methylenblau) i.v. | 1211iv | Methylthioniniumchlorid (Methylenblau) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methylthioniniumchlorid (Methylenblau) i.o. | 1211io | Methylthioniniumchlorid (Methylenblau) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antidota (sämtliche Applikationsformen) | 1297xx | vorbehandelt mit Antidota (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.v. | 1298iv | sonstiges Antidot i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.o. | 1298io | sonstiges Antidot i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot i.m. | 1298im | sonstiges Antidot i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot s.c. | 1298sc | sonstiges Antidot s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot nasal | 1298nl | sonstiges Antidot nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot inhalativ | 1298ih | sonstiges Antidot inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot oral | 1298po | sonstiges Antidot oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot sublingual/bukkal | 1298sl | sonstiges Antidot sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot rektal | 1298rl | sonstiges Antidot rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antidot transdermal | 1298td | sonstiges Antidot transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat i.v. | 1301iv | Dimenhydrinat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat i.o. | 1301io | Dimenhydrinat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat oral | 1301po | Dimenhydrinat oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dimenhydrinat rektal | 1301rl | Dimenhydrinat rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid i.v. | 1302iv | Metoclopramid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid i.o. | 1302io | Metoclopramid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Metoclopramid oral | 1302po | Metoclopramid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) i.v. | 1303iv | 5HT3 Antagonist (z. B. Ondansetron) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) i.o. | 1303io | 5HT3 Antagonist (z. B. Ondansetron) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) oral | 1303po | 5HT3 Antagonist (z. B. Ondansetron) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| 5HT3 Antagonist (z. B. Ondansetron) rektal | 1303rl | 5HT3 Antagonist (z. B. Ondansetron) rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antiemetika (sämtliche Applikationsformen) | 1397xx | vorbehandelt mit Antiemetika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.v. | 1398iv | sonstiges Antiemetikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.o. | 1398io | sonstiges Antiemetikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum i.m. | 1398im | sonstiges Antiemetikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum s.c. | 1398sc | sonstiges Antiemetikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum nasal | 1398nl | sonstiges Antiemetikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum inhalativ | 1398ih | sonstiges Antiemetikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum oral | 1398po | sonstiges Antiemetikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum sublingual/bukkal | 1398sl | sonstiges Antiemetikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum rektal | 1398rl | sonstiges Antiemetikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antiemetikum transdermal | 1398td | sonstiges Antiemetikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonazepam i.v. | 1401iv | Clonazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonazepam i.o. | 1401io | Clonazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.v. | 1402iv | Diazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.o. | 1402io | Diazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam i.m. | 1402im | Diazepam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam s.c. | 1402sc | Diazepam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam oral | 1402po | Diazepam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam sublingual/bukkal | 1402sl | Diazepam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam nasal | 1402nl | Diazepam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Diazepam rektal | 1402rl | Diazepam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.v. | 1403iv | Lorazepam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.o. | 1403io | Lorazepam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam i.m. | 1403im | Lorazepam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam s.c. | 1403sc | Lorazepam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam oral | 1403po | Lorazepam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam sublingual/bukkal | 1403sl | Lorazepam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam nasal | 1403nl | Lorazepam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lorazepam rektal | 1403rl | Lorazepam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.v. | 1404iv | Midazolam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.o. | 1404io | Midazolam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam i.m. | 1404im | Midazolam i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam s.c. | 1404sc | Midazolam s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam oral | 1404po | Midazolam oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam sublingual/bukkal | 1404sl | Midazolam sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam nasal | 1404nl | Midazolam nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Midazolam rektal | 1404rl | Midazolam rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Phenytoin i.v. | 1405iv | Phenytoin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Phenytoin i.o. | 1405io | Phenytoin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Levetiracetam i.v. | 1406iv | Levetiracetam i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Levetiracetam i.o. | 1406io | Levetiracetam i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen) | 1497xx | vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.v. | 1498iv | sonstiges Sedativum/Antiepileptikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.o. | 1498io | sonstiges Sedativum/Antiepileptikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum i.m. | 1498im | sonstiges Sedativum/Antiepileptikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum s.c. | 1498sc | sonstiges Sedativum/Antiepileptikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum nasal | 1498nl | sonstiges Sedativum/Antiepileptikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum inhalativ | 1498ih | sonstiges Sedativum/Antiepileptikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum oral | 1498po | sonstiges Sedativum/Antiepileptikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum sublingual/bukkal | 1498sl | sonstiges Sedativum/Antiepileptikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum rektal | 1498rl | sonstiges Sedativum/Antiepileptikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Sedativum/Antiepileptikum transdermal | 1498td | sonstiges Sedativum/Antiepileptikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Urapidil i.v. | 1501iv | Urapidil i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Urapidil i.o. | 1501io | Urapidil i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat i.v. | 1502iv | Glyceroltrinitrat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat i.o. | 1502io | Glyceroltrinitrat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glyceroltrinitrat sublingual/bukkal | 1502sl | Glyceroltrinitrat sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin i.v. | 1503iv | Clonidin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin i.o. | 1503io | Clonidin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clonidin oral | 1503po | Clonidin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen) | 1597xx | vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.v. | 1598iv | sonstiges Antihypertensivum/Vasodilatans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.o. | 1598io | sonstiges Antihypertensivum/Vasodilatans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans i.m. | 1598im | sonstiges Antihypertensivum/Vasodilatans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans s.c. | 1598sc | sonstiges Antihypertensivum/Vasodilatans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans nasal | 1598nl | sonstiges Antihypertensivum/Vasodilatans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans inhalativ | 1598ih | sonstiges Antihypertensivum/Vasodilatans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans oral | 1598po | sonstiges Antihypertensivum/Vasodilatans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal | 1598sl | sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans rektal | 1598rl | sonstiges Antihypertensivum/Vasodilatans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Antihypertensivum/Vasodilatans transdermal | 1598td | sonstiges Antihypertensivum/Vasodilatans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol i.v. | 1601iv | Salbutamol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol i.o. | 1601io | Salbutamol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Salbutamol inhalativ | 1601ih | Salbutamol inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol i.v. | 1602iv | Reproterol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol i.o. | 1602io | Reproterol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reproterol inhalativ | 1602ih | Reproterol inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.v. | 1603iv | Ipratropiumbromid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.o. | 1603io | Ipratropiumbromid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid i.m. | 1603im | Ipratropiumbromid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid s.c. | 1603sc | Ipratropiumbromid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Ipratropiumbromid inhalativ | 1603ih | Ipratropiumbromid inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin i.v. | 1604iv | Theophyllin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin i.o. | 1604io | Theophyllin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Theophyllin oral | 1604po | Theophyllin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen) | 1697xx | vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.v. | 1698iv | sonstiges Bronchodilatans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.o. | 1698io | sonstiges Bronchodilatans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans i.m. | 1698im | sonstiges Bronchodilatans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans s.c. | 1698sc | sonstiges Bronchodilatans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans nasal | 1698nl | sonstiges Bronchodilatans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans inhalativ | 1698ih | sonstiges Bronchodilatans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans oral | 1698po | sonstiges Bronchodilatans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans sublingual/bukkal | 1698sl | sonstiges Bronchodilatans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans rektal | 1698rl | sonstiges Bronchodilatans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Bronchodilatans transdermal | 1698td | sonstiges Bronchodilatans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Furosemid i.v. | 1701iv | Furosemid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Furosemid i.o. | 1701io | Furosemid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Diuretika (sämtliche Applikationsformen) | 1797xx | vorbehandelt mit Diuretika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.v. | 1798iv | sonstiges Diuretikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.o. | 1798io | sonstiges Diuretikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum i.m. | 1798im | sonstiges Diuretikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum s.c. | 1798sc | sonstiges Diuretikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum nasal | 1798nl | sonstiges Diuretikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum inhalativ | 1798ih | sonstiges Diuretikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum oral | 1798po | sonstiges Diuretikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum sublingual/bukkal | 1798sl | sonstiges Diuretikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum rektal | 1798rl | sonstiges Diuretikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Diuretikum transdermal | 1798td | sonstiges Diuretikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.v. | 1801iv | Epinephrin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.o. | 1801io | Epinephrin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin i.m. | 1801im | Epinephrin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin s.c. | 1801sc | Epinephrin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin nasal | 1801nl | Epinephrin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Epinephrin inhalativ | 1801ih | Epinephrin inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Norepinephrin i.v. | 1802iv | Norepinephrin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Norepinephrin i.o. | 1802io | Norepinephrin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Cafedrin/Theoadrenalin i.v. | 1803iv | Cafedrin/Theoadrenalin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Cafedrin/Theoadrenalin i.o. | 1803io | Cafedrin/Theoadrenalin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dobutamin i.v. | 1804iv | Dobutamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dobutamin i.o. | 1804io | Dobutamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Vasopressin i.v. | 1805iv | Vasopressin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Vasopressin i.o. | 1805io | Vasopressin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Katecholaminen (sämtliche Applikationsformen) | 1897xx | vorbehandelt mit Katecholaminen (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.v. | 1898iv | sonstige Katecholamine i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.o. | 1898io | sonstige Katecholamine i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine i.m. | 1898im | sonstige Katecholamine i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine s.c. | 1898sc | sonstige Katecholamine s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine nasal | 1898nl | sonstige Katecholamine nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine inhalativ | 1898ih | sonstige Katecholamine inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine oral | 1898po | sonstige Katecholamine oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine sublingual/bukkal | 1898sl | sonstige Katecholamine sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine rektal | 1898rl | sonstige Katecholamine rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Katecholamine transdermal | 1898td | sonstige Katecholamine transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason i.v. | 1901iv | Dexametason i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason i.o. | 1901io | Dexametason i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Dexametason inhalativ | 1901ih | Dexametason inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon i.v. | 1902iv | Methyl-/Prednisolon i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon i.o. | 1902io | Methyl-/Prednisolon i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon inhalativ | 1902ih | Methyl-/Prednisolon inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Methyl-/Prednisolon rektal | 1902rl | Methyl-/Prednisolon rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen) | 1997xx | vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.v. | 1998iv | sonstiges Corticoid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.o. | 1998io | sonstiges Corticoid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid i.m. | 1998im | sonstiges Corticoid i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid s.c. | 1998sc | sonstiges Corticoid s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid nasal | 1998nl | sonstiges Corticoid nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid inhalativ | 1998ih | sonstiges Corticoid inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid oral | 1998po | sonstiges Corticoid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid sublingual/bukkal | 1998sl | sonstiges Corticoid sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid rektal | 1998rl | sonstiges Corticoid rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Corticoid transdermal | 1998td | sonstiges Corticoid transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.v. | 2001iv | Suxamethonium i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.o. | 2001io | Suxamethonium i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Suxamethonium i.m. | 2001im | Suxamethonium i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Rocuronium i.v. | 2002iv | Rocuronium i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Rocuronium i.o. | 2002io | Rocuronium i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen) | 2097xx | vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.v. | 2098iv | sonstiges Muskelrelaxans i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.o. | 2098io | sonstiges Muskelrelaxans i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans i.m. | 2098im | sonstiges Muskelrelaxans i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans s.c. | 2098sc | sonstiges Muskelrelaxans s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans nasal | 2098nl | sonstiges Muskelrelaxans nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans inhalativ | 2098ih | sonstiges Muskelrelaxans inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans oral | 2098po | sonstiges Muskelrelaxans oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans sublingual/bukkal | 2098sl | sonstiges Muskelrelaxans sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans rektal | 2098rl | sonstiges Muskelrelaxans rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Muskelrelaxans transdermal | 2098td | sonstiges Muskelrelaxans transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Etomidat i.v. | 2101iv | Etomidat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Etomidat i.o. | 2101io | Etomidat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Propofol i.v. | 2102iv | Propofol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Propofol i.o. | 2102io | Propofol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiopental i.v. | 2103iv | Thiopental i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiopental i.o. | 2103io | Thiopental i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Narkotika (sämtliche Applikationsformen) | 2197xx | vorbehandelt mit Narkotika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.v. | 2198iv | sonstiges Narkotikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.o. | 2198io | sonstiges Narkotikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum i.m. | 2198im | sonstiges Narkotikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum s.c. | 2198sc | sonstiges Narkotikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum nasal | 2198nl | sonstiges Narkotikum nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum inhalativ | 2198ih | sonstiges Narkotikum inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum oral | 2198po | sonstiges Narkotikum oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum sublingual/bukkal | 2198sl | sonstiges Narkotikum sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum rektal | 2198rl | sonstiges Narkotikum rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Narkotikum transdermal | 2198td | sonstiges Narkotikum transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.v. | 2201iv | Haloperidol i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.o. | 2201io | Haloperidol i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Haloperidol i.m. | 2201im | Haloperidol i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.v. | 2202iv | Promethazin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.o. | 2202io | Promethazin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Promethazin i.m. | 2202im | Promethazin i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen) | 2297xx | vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.v. | 2298iv | sonstige Psychopharmaka i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.o. | 2298io | sonstige Psychopharmaka i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka i.m. | 2298im | sonstige Psychopharmaka i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka s.c. | 2298sc | sonstige Psychopharmaka s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka nasal | 2298nl | sonstige Psychopharmaka nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka inhalativ | 2298ih | sonstige Psychopharmaka inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka oral | 2298po | sonstige Psychopharmaka oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka sublingual/bukkal | 2298sl | sonstige Psychopharmaka sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka rektal | 2298rl | sonstige Psychopharmaka rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Psychopharmaka transdermal | 2298td | sonstige Psychopharmaka transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin i.v. | 2301iv | UF Heparin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin i.o. | 2301io | UF Heparin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| UF Heparin s.c. | 2301sc | UF Heparin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| NM Heparin s.c. | 2302sc | NM Heparin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen) | 2397xx | vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.v. | 2398iv | sonstige Antikoagulanzien i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.o. | 2398io | sonstige Antikoagulanzien i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien i.m. | 2398im | sonstige Antikoagulanzien i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien s.c. | 2398sc | sonstige Antikoagulanzien s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Antikoagulanzien oral | 2398po | sonstige Antikoagulanzien oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure i.v. | 2401iv | Acetylsalicylsäure i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure i.o. | 2401io | Acetylsalicylsäure i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Acetylsalicylsäure oral | 2401po | Acetylsalicylsäure oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. i.v. | 2402iv | Clopidogrel o.a. i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. i.o. | 2402io | Clopidogrel o.a. i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Clopidogrel o.a. oral | 2402po | Clopidogrel o.a. oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen) | 2497xx | vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.v. | 2498iv | sonstige TZ-Aggregationshemmer i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.o. | 2498io | sonstige TZ-Aggregationshemmer i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer i.m. | 2498im | sonstige TZ-Aggregationshemmer i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer s.c. | 2498sc | sonstige TZ-Aggregationshemmer s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer oral | 2498po | sonstige TZ-Aggregationshemmer oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige TZ-Aggregationshemmer sublingual/bukkal | 2498sl | sonstige TZ-Aggregationshemmer sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tenecteplase i.v. | 2601iv | Tenecteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tenecteplase i.o. | 2601io | Tenecteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Alteplase i.v. | 2602iv | Alteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Alteplase i.o. | 2602io | Alteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reteplase i.v. | 2603iv | Reteplase i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Reteplase i.o. | 2603io | Reteplase i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen) | 2697xx | vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.v. | 2698iv | sonstiges Thrombolytikum i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.o. | 2698io | sonstiges Thrombolytikum i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum i.m. | 2698im | sonstiges Thrombolytikum i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstiges Thrombolytikum s.c. | 2698sc | sonstiges Thrombolytikum s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose i.v. | 2501iv | Glukose i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose i.o. | 2501io | Glukose i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Glukose oral | 2501po | Glukose oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) i.v. | 2502iv | H1 Blocker (z.B. Dimetinden) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) i.o. | 2502io | H1 Blocker (z.B. Dimetinden) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H1 Blocker (z.B. Dimetinden) oral | 2502po | H1 Blocker (z.B. Dimetinden) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) i.v. | 2503iv | H2 Blocker (z.B. Ranitidin) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) i.o. | 2503io | H2 Blocker (z.B. Ranitidin) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| H2 Blocker (z.B. Ranitidin) oral | 2503po | H2 Blocker (z.B. Ranitidin) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin i.v. | 2504iv | Butylscopolamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin i.o. | 2504io | Butylscopolamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Butylscopolamin oral | 2504po | Butylscopolamin oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) i.v. | 2505iv | Antibiotikum (z. B. Ceftriaxon) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) i.o. | 2505io | Antibiotikum (z. B. Ceftriaxon) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Antibiotikum (z. B. Ceftriaxon) oral | 2505po | Antibiotikum (z. B. Ceftriaxon) oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden i.v. | 2506iv | Biperiden i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden i.o. | 2506io | Biperiden i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Biperiden oral | 2506po | Biperiden oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin i.v. | 2507iv | Oxytocin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin i.o. | 2507io | Oxytocin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Oxytocin nasal | 2507nl | Oxytocin nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) i.v. | 2508iv | Fenoterol (als Tokolytikum) i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) i.o. | 2508io | Fenoterol (als Tokolytikum) i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fenoterol (als Tokolytikum) inhalativ | 2508ih | Fenoterol (als Tokolytikum) inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid i.v. | 2509iv | Kaliumchlorid i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid i.o. | 2509io | Kaliumchlorid i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Kaliumchlorid oral | 2509po | Kaliumchlorid oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat i.v. | 2510iv | Calciumgluconat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat i.o. | 2510io | Calciumgluconat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Calciumgluconat transdermal | 2510td | Calciumgluconat transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Magnesiumsulfat i.v. | 2511iv | Magnesiumsulfat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Magnesiumsulfat i.o. | 2511io | Magnesiumsulfat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin i.v. | 2512iv | Insulin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin i.o. | 2512io | Insulin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Insulin s.c. | 2512sc | Insulin s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure i.v. | 2513iv | Tranexamsäure i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure i.o. | 2513io | Tranexamsäure i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Tranexamsäure nasal | 2513nl | Tranexamsäure nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumhydrogencarbonat i.v. | 2514iv | Natriumhydrogencarbonat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Natriumhydrogencarbonat i.o. | 2514io | Natriumhydrogencarbonat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Erythrozytenkonzentrat i.v. | 2515iv | Erythrozytenkonzentrat i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Erythrozytenkonzentrat i.o. | 2515io | Erythrozytenkonzentrat i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| FFP i.v. | 2516iv | FFP i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| FFP i.o. | 2516io | FFP i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| PPSB i.v. | 2517iv | PPSB i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| PPSB i.o. | 2517io | PPSB i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fibronogen i.v. | 2518iv | Fibronogen i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Fibronogen i.o. | 2518io | Fibronogen i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lyoplasma i.v. | 2519iv | Lyoplasma i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Lyoplasma i.o. | 2519io | Lyoplasma i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiamin i.v. | 2520iv | Thiamin i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Thiamin i.o. | 2520io | Thiamin i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| Simethicon oral | 2521po | Simethicon oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| abschwellende Nasentropfen (z.B. Xylometazolin) nasal | 2522nl | abschwellende Nasentropfen (z.B. Xylometazolin) nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen) | 2597xx | vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen) | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.v. | 2598iv | sonstige Medikamente i.v. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.o. | 2598io | sonstige Medikamente i.o. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente i.m. | 2598im | sonstige Medikamente i.m. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente s.c. | 2598sc | sonstige Medikamente s.c. | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente nasal | 2598nl | sonstige Medikamente nasal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente inhalativ | 2598ih | sonstige Medikamente inhalativ | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente oral | 2598po | sonstige Medikamente oral | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente sublingual/bukkal | 2598sl | sonstige Medikamente sublingual/bukkal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente rektal | 2598rl | sonstige Medikamente rektal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| sonstige Medikamente transdermal | 2598td | sonstige Medikamente transdermal | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |
| kein Medikament | 999999 | kein Medikament | [Medikamente](CodeSystem-aktin-cs-medikamente.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Medikamentengabe | Medikamente | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einzelne Infusionsgabe
1..* Rerforderlichwiederholbar1 Element5282

Eine einzelne Infusionsgabe: die Infusion mit Applikationsweg und die zugehörige Menge. Die Gruppe wird je Infusion wiederholt.

Die Gruppe ist eine Ergänzung der Modellierung. Die Spezifikation führt Infusionen und Infusionsmenge als getrennte Mehrfachfelder, deren Zuordnung sich nur aus der Reihenfolge der Angaben ergibt. Im MIND-Export bleiben die Felder flach.

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | InfusionsgabeEintrag |

Quelle:
AKTIN-Modellierung in ART-DECOR, Ergänzung zur Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| InfusionsgabeEintrag | Einzelne Infusionsgabe | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Infusionen
1..1 RerforderlicheinmalKode5201

Medikamentencodes für Art der Infusion und Applikationsweg

Nur einsatzrelevante Medikamente dokumentieren Dauermedikation und Verabreichung durch Andere (Hausarzt, andere Rettungsmittel etc.): nn97xx

Kommentar

Wenn Kapitel "MedikamentoeseTherapie" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 999999 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Infusionsgabe |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | MedikamentoeseTherapie |
| DIVI-Kapitel | Medikation |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Infusionen](ValueSet-aktin-vs-infusionen.md) | 2.16.840.1.113883.2.6.60.9.11.83 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Isotone Kochsalzlösung i.v. | 3001iv | Isotone Kochsalzlösung i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Isotone Kochsalzlösung i.o. | 3001io | Isotone Kochsalzlösung i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Isotone Kochsalzlösung s.c. | 3001sc | Isotone Kochsalzlösung s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung i.v. | 3002iv | Vollelektrolytlösung i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung i.o. | 3002io | Vollelektrolytlösung i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Vollelektrolytlösung s.c. | 3002sc | Vollelektrolytlösung s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| vorbehandelt mit Kristalloid (sämtliche Applikationsformen) | 3097xx | vorbehandelt mit Kristalloid (sämtliche Applikationsformen) | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid i.v. | 3098iv | sonstiges Kristalloid i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid i.o. | 3098io | sonstiges Kristalloid i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstiges Kristalloid s.c. | 3098sc | sonstiges Kristalloid s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| HÄS i.v. | 3101iv | HÄS i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| HÄS i.o. | 3101io | HÄS i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| SVR/Hyperosmol. NaCl i.v. | 3102iv | SVR/Hyperosmol. NaCl i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| SVR/Hyperosmol. NaCl i.o. | 3102io | SVR/Hyperosmol. NaCl i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Gelatine i.v. | 3103iv | Gelatine i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| Gelatine i.o. | 3103io | Gelatine i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| vorbehandelt mit Kolloid (sämtliche Applikationsformen) | 3197xx | vorbehandelt mit Kolloid (sämtliche Applikationsformen) | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige i.v. | 3198iv | sonstige i.v. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige i.o. | 3198io | sonstige i.o. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| sonstige s.c. | 3198sc | sonstige s.c. | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |
| keine Infusion | 999999 | keine Infusion | [Infusionen](CodeSystem-aktin-cs-infusionen.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Infusionsgabe | Infusionen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |




* 

Abschlussbefunde bei Transport
1..1 Rerforderlicheinmal15 Elemente5206

Abschlussbefunde bei Transport

Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat. Sofern der dokumentierende NA den Transport nicht begleitet, müssen die Befunde zum Zeitpunkt der Übergabe an das andere Rettungsmittel dokumentiert werden (d.h. für Feld OrtPatUeberg i.d.R. 15 = Einsatzstelle).

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AbschlussBefundeBT |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AbschlussBefundeBT | Abschlussbefunde bei Transport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Bewusstseinslage
1..1 RerforderlicheinmalKode5207

Bewusstseinslage

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Bewusstsein2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Bewusstseinslage](ValueSet-aktin-vs-bewusstseinslage.md) | 2.16.840.1.113883.2.6.60.9.11.25 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| analgosediert/Narkose | 01 | analgosediert/Narkose | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| wach | 02 | wach | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Ansprache | 03 | reagiert auf Ansprache | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| reagiert auf Schmerzreiz | 04 | reagiert auf Schmerzreiz | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| bewusstlos | 05 | bewusstlos | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| Sonstige | 98 | Sonstige | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Bewusstseinslage](CodeSystem-aktin-cs-bewusstseinslage.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Bewusstsein2 | Bewusstseinslage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

GCS
1..1 RerforderlicheinmalZähler5208

Glasgow Coma Scale

Bei Seitendifferenz bessere Seite.

* Wertebereich: 3 bis 15

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 3 | 15 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | GlasgowComaScale2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht untersucht / nicht beurteilbar](ValueSet-aktin-vs-nicht-untersucht-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.26 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht untersucht / nicht beurteilbar](CodeSystem-aktin-cs-nicht-untersucht-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| GlasgowComaScale2 | GCS | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Neurologische Auffälligkeiten
1..* RerforderlichwiederholbarKode5209

Neurologische Auffälligkeiten

* sNIHSS-EMS Items und BEFAST werden abgebildet.
* die Dokumentation von Schweregraden und der Körperseite ist im MIND nicht vorgesehen

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit 00, -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NeurologischeAuffaelligkeiten2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Akute neurologische Auffälligkeiten (ZNS, PNS)](ValueSet-aktin-vs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) | 2.16.840.1.113883.2.6.60.9.11.85 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| keine | 00 | keine | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | 01 | Gesichtslähmung (kein Lächeln/hängender Mundwinkel) F | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | 02 | Motorik Arme (einseitiges Absinken <10s/kein Anheben/keine Bewegung) A | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | 03 | Motorik Beine (einseitiges Absinken <5s/kein Anheben/keine Bewegung) | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sehstörung/Doppelbilder | 04 | Sehstörung/Doppelbilder | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | 05 | Sprachstörung (Aphasie)/Sprechstörung (Dysarthrie) S | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Schluckstörung | 06 | Schluckstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sensibilitätsstörung | 07 | Sensibilitätsstörung | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Gangunsicherheit/Schwindel | 08 | Gangunsicherheit/Schwindel | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Herdblick | 09 | Herdblick | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Übelkeit/Erbrechen | 10 | Übelkeit/Erbrechen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Kopfschmerzen | 11 | Kopfschmerzen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Meningismus | 12 | Meningismus | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Babinski Zeichen | 13 | Babinski Zeichen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Querschnittsymptomatik | 14 | Querschnittsymptomatik | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| gegenüber Erstbefund keine Änderungen | 96 | gegenüber Erstbefund keine Änderungen | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| Sonstige | 98 | Sonstige | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Akute neurologische Auffälligkeiten (ZNS, PNS)](CodeSystem-aktin-cs-akute-neurologische-auffaelligkeiten-zns-pns-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NeurologischeAuffaelligkeiten2 | Neurologische Auffälligkeiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Blutdruck systolisch
1..1 RerforderlicheinmalQuantität5210

Systolischer Blutdruck; Messwert in mmHg

Bedeutet RR-Messung durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SystolischerBlutdruck2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SystolischerBlutdruck2 | Blutdruck systolisch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

EKG-Befund
1..* RerforderlichwiederholbarKode5211

EKG-Befund

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Für QS wird EKG als durchgeführt gewertet, wenn Angabe ungleich -1.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig Kombinationen mit -1 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EKGBefund2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [EKG-Befund](ValueSet-aktin-vs-ekg-befund.md) | 2.16.840.1.113883.2.6.60.9.11.29 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kein EKG durchgeführtAusnahme | -1 | kein EKG durchgeführt | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sinusrhythmus | 01 | Sinusrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| absolute Arrhythmie | 02 | absolute Arrhythmie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block II | 03 | AV-Block II | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| AV-Block III | 04 | AV-Block III | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| schmale QRS-Tachykardie | 05 | schmale QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| breite QRS-Tachykardie | 06 | breite QRS-Tachykardie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Kammerflimmern | 07 | Kammerflimmern | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| pulslose elektrische Aktivität | 08 | pulslose elektrische Aktivität | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Asystolie | 09 | Asystolie | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schrittmacherrhythmus | 10 | Schrittmacherrhythmus | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| signifikante ST-Hebungen | 11 | signifikante ST-Hebungen | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Schenkelblock | 12 | Schenkelblock | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| Sonstige | 98 | Sonstige | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |
| nicht durchführbar/nicht beurteilbarAusnahme | 99 | nicht durchführbar/nicht beurteilbar | [EKG-Befund](CodeSystem-aktin-cs-ekg-befund.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EKGBefund2 | EKG-Befund | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzfrequenz
1..1 RerforderlicheinmalQuantität5212

Herzfrequenz; Messwert in /min

Vom Monitor abgelesene Herzfrequenz pro Minute (ggf. palpatorisch oder pulsoximetrisch bestimmte Pulsfrequenz, wenn kein EKG abgeleitet wurde).

* Wertebereich: 0 bis 300

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Wenn EKGBefund2 GLEICH 09, dann sind Werte GRÖSSER 0 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 300 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Herzfrequenz2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar.md) | 2.16.840.1.113883.2.6.60.9.11.30 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |
| nicht beurteilbarAusnahme | 999 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Herzfrequenz2 | Herzfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atemfrequenz
1..1 RerforderlicheinmalQuantität5213

Atemfrequenz; Messwert in /min

Ausgezählte oder vom Monitor abgelesene Atemfrequenz pro Minute.

* Wertebereich: 0 bis 98

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Wenn Atmung2 GLEICH 08, dann sind Werte GRÖSSER 0 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 98 | /min |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atemfrequenz2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atemfrequenz2 | Atemfrequenz | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sauerstoffsättigung (SpO₂)
1..1 RerforderlicheinmalQuantität5214

Sauerstoffsättigung; Messwert in %

Dieser Wert wird ggf. unter Sauerstofftherapie gemessen Bedeutet Pulsoxymetrie durchgeführt, wenn Angabe im Wertebereich oder 999.

* Wertebereich: 0 bis 100

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 100 | % |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Sauerstoffsaettigung2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Sauerstoffsaettigung2 | Sauerstoffsättigung (SpO₂) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Schmerz (NRS)
1..1 RerforderlicheinmalZähler5215

Schmerzempfinden nach Numerischer Rating Scala (NRS)

* Wertebereich: 0 bis 10

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Zähler

Eigenschaften:

| | |
| :--- | :--- |
| 0 | 10 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Schmerzempfinden2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht beurteilbar](ValueSet-aktin-vs-nicht-gemessen-nicht-beurteilbar-2.md) | 2.16.840.1.113883.2.6.60.9.11.31 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [nicht gemessen / nicht beurteilbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-beurteilbar-2.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Schmerzempfinden2 | Schmerz (NRS) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Atmung (klinisch)
1..* RerforderlichwiederholbarKode5216

Klinische Befunde Atmung

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Atmung2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Klinische Befunde Atmung](ValueSet-aktin-vs-klinische-befunde-atmung.md) | 2.16.840.1.113883.2.6.60.9.11.37 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| unauffällige Spontanatmung | 00 | unauffällige Spontanatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Dyspnoe | 01 | Dyspnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Zyanose | 02 | Zyanose | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Spastik | 03 | Spastik | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Rasselgeräusche | 04 | Rasselgeräusche | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Stridor | 05 | Stridor | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Atemwegsverlegung | 06 | Atemwegsverlegung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Schnappatmung | 07 | Schnappatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Apnoe | 08 | Apnoe | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Beatmung | 09 | Beatmung | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Hyperventilation | 10 | Hyperventilation | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| Sonstige | 98 | Sonstige | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Klinische Befunde Atmung](CodeSystem-aktin-cs-klinische-befunde-atmung.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Atmung2 | Atmung (klinisch) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Psychischer Zustand
1..* RerforderlichwiederholbarKode5217

Psychischer Zustand

Sollten bei Erhebung der Abschlussbefunde mehrere Befunde zutreffen, ist eine Mehrfachauswahl möglich (hier sollen keine Ausprägungen dokumentiert werden, die vorher im Verlauf des rettungsdienstlichen Einsatzes zutreffend waren und nicht mehr vorhanden sind!).

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Kombinationen mit -1, 00 oder 99 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Psyche2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Psychischer Zustand](ValueSet-aktin-vs-psychischer-zustand.md) | 2.16.840.1.113883.2.6.60.9.11.39 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| unauffällig | 00 | unauffällig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| aggressiv | 01 | aggressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| depressiv | 02 | depressiv | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| wahnhaft | 03 | wahnhaft | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verwirrt | 04 | verwirrt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| verlangsamt | 05 | verlangsamt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| manisch | 06 | manisch | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| erregt | 07 | erregt | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| ängstlich | 08 | ängstlich | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| suizidal | 09 | suizidal | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| motorisch unruhig | 10 | motorisch unruhig | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| Sonstige | 98 | Sonstige | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Psychischer Zustand](CodeSystem-aktin-cs-psychischer-zustand.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Psyche2 | Psychischer Zustand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Pupillenweite
1..1 RerforderlicheinmalKode5218

Pupillenweite

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Pupillenweite2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Pupillenweite](ValueSet-aktin-vs-prae-pupillenweite.md) | 2.16.840.1.113883.2.6.60.9.11.40 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits eng | 01 | beidseits eng | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits mittelweit | 02 | beidseits mittelweit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| beidseits weit | 03 | beidseits weit | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Anisokorie | 04 | Anisokorie | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| entrundet | 05 | entrundet | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| Sonstige | 98 | Sonstige | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Pupillenweite](CodeSystem-aktin-cs-prae-pupillenweite.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Pupillenweite2 | Pupillenweite | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Lichtreaktion
1..1 RerforderlicheinmalKode5219

Lichtreaktion

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Lichtreaktion2 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lichtreaktion](ValueSet-aktin-vs-lichtreaktion.md) | 2.16.840.1.113883.2.6.60.9.11.41 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht untersuchtAusnahme | -1 | nicht untersucht | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits prompt | 00 | beidseits prompt | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits träge | 01 | beidseits träge | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| beidseits keine | 02 | beidseits keine | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Seitendifferenz | 03 | Seitendifferenz | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| Sonstige | 98 | Sonstige | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |
| nicht beurteilbarAusnahme | 99 | nicht beurteilbar | [Lichtreaktion](CodeSystem-aktin-cs-lichtreaktion.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Lichtreaktion2 | Lichtreaktion | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Sondersignal bei Transport
1..1 RerforderlicheinmalKode5220

Sondersignal bei Transport:

Sondersignalverwendung des transportierenden Rettungsmittels. Bei Patiententransport durch Hubschrauber: 01 = Ja Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde.

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 01 ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 02 ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SoSiTransport |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Einsatzverlauf |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SoSiTransport | Sondersignal bei Transport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Übergabeort
1..1 RerforderlicheinmalKode5221

Der Ort, an dem der Patient primär übergeben wird. Sollten mehrere Auswahlmöglichkeiten zutreffen, ist die für die Weiterversorgung des jeweiligen Patienten spezifischste anzugeben. Sofern der dokumentierende NA den Transport nicht begleitet, ist i.d.R.

15 = Einsatzstelle zutreffend.

Kommentar

Wenn Kapitel "AbschlussbefundeBT" Pflicht, dann ist -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | OrtPatUeberg |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | AbschlussBefundeBT |
| DIVI-Kapitel | Uebergabe |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ort Patienten-Übergabe](ValueSet-aktin-vs-ort-patienten-uebergabe.md) | 2.16.840.1.113883.2.6.60.9.11.86 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ZNA/INA/PINA | 01 | ZNA/INA/PINA | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| INZ/KINZ | 02 | INZ/KINZ | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Schockraum | 03 | Schockraum | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Intensivstation | 04 | Intensivstation | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Allgemeinstation | 05 | Allgemeinstation | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Herzkatheterlabor (HKL) | 06 | Herzkatheterlabor (HKL) | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Stroke Unit | 07 | Stroke Unit | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| CT | 08 | CT | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| OP direkt | 09 | OP direkt | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Fachambulanz | 10 | Fachambulanz | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Chest Pain Unit (CPU) | 11 | Chest Pain Unit (CPU) | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Kreisssaal | 12 | Kreisssaal | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Arztpraxis | 13 | Arztpraxis | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Notfall-/Bereitschaftspraxis | 14 | Notfall-/Bereitschaftspraxis | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Einsatzstelle | 15 | Einsatzstelle | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |
| Sonstige | 98 | Sonstige | [Ort Patienten-Übergabe](CodeSystem-aktin-cs-ort-patienten-uebergabe.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| OrtPatUeberg | Übergabeort | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Abschlussbefunde bei Transport und ambulanter Versorgung
1..1 Rerforderlicheinmal2 Elemente5241

Abschlussbefunde bei Transport und ambulanter Versorgung

Pflicht für NA- und RD-Protokolle, wenn die Diagnose Hypoglykämie gestellt wurde oder wenn eine Atemwegssicherung oder eine maschinelle invasive Beatmung (unterstützt oder kontrolliert) stattgefunden hat

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05 ODER Diagnose ENTHÄLT 1601 (Hypoglykämie)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AbschlussBefundeBTAV |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AbschlussBefundeBTAV | Abschlussbefunde bei Transport und ambulanter Versorgung | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Blutzucker (letzter Wert)
1..1 RerforderlicheinmalQuantität5242

Blutzucker; Messwert in mg/dl bzw. mmol/l

Bedeutet Blutzuckermessung durchgeführt, wenn Angabe im Wertebereich, 997, 998 oder 999

* Wertebereich: 0 bis 900 bei Einheit mg/dl
* Wertebereich: 0.0 bis 50.0 bei Einheit mmol/l

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Bei Auswahl 0 bis 900 bzw. 0.0 bis 50.0 wird BlutzuckerEinheit zum Pflichtfeld Pflicht wenn:

Diagnose ENTHÄLT 1601 Wenn Blutzuckerwert2 Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | | |
| :--- | :--- | :--- | :--- |
| 0 | 900 | mg/dL |  |
| 0.0 | 50.0 | mmol/L | 1 |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Blutzuckerwert2 |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Blutzucker](ValueSet-aktin-vs-blutzucker.md) | 2.16.840.1.113883.2.6.60.9.11.34 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| lowAusnahme | 997 | low | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| highAusnahme | 998 | high | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [Blutzucker](CodeSystem-aktin-cs-blutzucker.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Blutzuckerwert2 | Blutzucker (letzter Wert) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

etCO₂ (letzter Wert)
1..1 RerforderlicheinmalQuantität5243

etCO2 Wert (zuletzt unter Beatmung in mmHg gemessen):

Bedeutet Kapnometrie durchgeführt, wenn Angabe im Wertebereich oder 999.

Pflicht wenn Atemwegssicherung oder maschinelle invasive Beatmung (unterstützt oder kontrolliert) dokumentiert.

* Wertebereich: 0 bis 120

Kommentar

Pflicht wenn:

Airway GLEICH (03 ODER 05 ODER 07)

ODER Atemunterst GLEICH 05 Wenn EtCO2Wert2 Pflicht, dann ist -2 unzulässig.

Datentyp:
Quantität

Eigenschaften:

| | | |
| :--- | :--- | :--- |
| 0 | 120 | mm[Hg] |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EtCO2Wert2 |
| Zugehörigkeit DIVI-MIND | M |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [nicht gemessen / nicht messbar](ValueSet-aktin-vs-nicht-gemessen-nicht-messbar.md) | 2.16.840.1.113883.2.6.60.9.11.28 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht gemessenAusnahme | -1 | nicht gemessen | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |
| nicht messbarAusnahme | 999 | nicht messbar | [nicht gemessen / nicht messbar](CodeSystem-aktin-cs-nicht-gemessen-nicht-messbar.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EtCO2Wert2 | etCO₂ (letzter Wert) | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Zielklinik
1..1 Rerforderlicheinmal2 Elemente5244

Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein bodengebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.

Pflicht für NA-Protokolle, wenn es sich bei dem dokumentierenden Rettungsmittel um ein luftgebundenes notarztbesetztes Rettungsmittel handelt, ein Patiententransport stattfindet und der Notarzt den Transport begleitet oder der RTW den Transport ohne ärztliche Begleitung durchführt.

Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 01)

ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 02)

ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Zielklinik |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Zielklinik | Zielklinik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Kennung Zielklinik
1..1 RerforderlicheinmalIdentifikator5245

Kennung der Zielklinik

* Standortnummer nach §293 Absatz 6 SGB V aus dem bundesweiten Verzeichnis der Standorte der nach § 108 SGB V zugelassenen Krankenhäuser und ihrer Ambulanzen. Falls nur die Standort-ID bekannt ist (= erste 6 Stellen der Standortnummer) ist diese nach der 6. Stelle mit "0" (Null) auf 9 Stellen aufzufüllen: Standortnummer (9-stellig: 77nnnnnnn) oder Standort-ID (6-stellig: 77nnnn000) der Zielklinik.
* Einmalige Anlage aller regelhaft angefahrenen/angeflogenen Krankenhäuser der Akutversorgung in Stammdatenbank erforderlich.
* Für Einrichtungen ohne Standortnummer müssen auf örtlicher Ebene alternative Definitionen getroffen werden.
* 000001001-000009990 = ID aus Krankenhausverzeichnis (Transportziele) für die Datenlieferung an die SQR-BW
* 770000000-779999999 = Standortnummer

Kommentar

Wenn Kapitel "Zielklinik" Pflicht, dann ist -2 unzulässig.

Datentyp:
Identifikator

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | NummerZK |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Zielklinik |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Kennung der Zielklinik](ValueSet-aktin-vs-kennung-der-zielklinik.md) | 2.16.840.1.113883.2.6.60.9.11.88 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| sonstige ZielklinikAusnahme | 000009998 | sonstige Zielklinik | [Kennung der Zielklinik](CodeSystem-aktin-cs-kennung-der-zielklinik.md) |
| anderes Transportziel (z.B. Arztpraxis)Ausnahme | 000009999 | anderes Transportziel (z.B. Arztpraxis) | [Kennung der Zielklinik](CodeSystem-aktin-cs-kennung-der-zielklinik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| NummerZK | Kennung Zielklinik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Voranmeldung erfolgt
1..1 RerforderlicheinmalKode5246

Wurde der Patient in der Zielklinik angemeldet?; Muss bei Patiententransport angegeben werden, auch wenn die Anmeldung durch die Leitstelle erfolgt.

* Patientenanmeldung durch Fahrzeugbesatzung oder Leitstellenpersonal.
* Mindestens einmal pro Patient erforderlich. Pflicht für NA-Protokolle, wenn ein Patiententransport stattgefunden hat, der durch den dokumentierenden NA begleitet wurde. Pflicht für RD-Protokolle, wenn ein Patiententransport stattfindet und der Transport nicht durch einen physisch anwesenden Notarzt, sondern allenfalls durch einen Telenotarzt begleitet wird und es sich nicht um einen Krankentransport handelt.

Kommentar

Wenn Kapitel "Zielklinik" Pflicht, dann ist -2 unzulässig.

Pflicht wenn:

Protokolltyp GLEICH NA UND DokRM GLEICH (01 ODER 04 ODER 07 ODER 13)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 01 ODER Protokolltyp GLEICH NA UND DokRM GLEICH (05 ODER 06)

UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit GLEICH 02 ODER Protokolltyp GLEICH RD UND RDTransport GLEICH (03 ODER 04 ODER 05 ODER 06 ODER 07 ODER 08 ODER 09 ODER 98)

UND AerztlBegleit ENTHÄLT (00 ODER 03)

UND AerztlBegleit ENTHÄLT NICHT (01 ODER 02 ODER 04 ODER 05 ODER 98)

UND EinsatzArt NICHT 10

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | AnmeldungPatient |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | Zielklinik |
| DIVI-Kapitel | EinsatztechnischeDaten |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| AnmeldungPatient | Voranmeldung erfolgt | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Einsatzbesonderheiten
1..1 Rerforderlicheinmal2 Elemente5250

Kapitel Einsatzbesonderheiten

Kommentar

Pflicht wenn:

EinsatzArt NICHT (11 ODER 12)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | EinsatzBesonderheiten |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| EinsatzBesonderheiten | Einsatzbesonderheiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Einsatzbesonderheiten
1..* RerforderlichwiederholbarKode5251

Einsatzbesonderheiten

* Abweichung von medizinischen Standards,
* Abweichung vom Zeitablauf,
* erhöhter Aufwand. Ablehnung indizierter Maßnahmen (z.B. Diagnostik, Therapie) durch Patienten: 02. Transportverweigerung ist im Feld KeinTranspMitPat zu dokumentieren (04 = Patient lehnt Transport ab). Pflicht, außer für Dienstfahrten und Pauseneinsätze

Kommentar

Kombinationen mit 00 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Einsatzbesonderheiten |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | EinsatzBesonderheiten |
| DIVI-Kapitel | Einsatzverlauf + Bemerkungen + EinsattechnDaten |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Einsatzbesonderheiten](ValueSet-aktin-vs-einsatzbesonderheiten.md) | 2.16.840.1.113883.2.6.60.9.11.90 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine | 00 | keine | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| nächste geeignete Klink nicht aufnahmebereit | 01 | nächste geeignete Klink nicht aufnahmebereit | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Pat. lehnt indizierte Maßnahmen ab | 02 | Pat. lehnt indizierte Maßnahmen ab | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| bewusster Therapieverzicht | 03 | bewusster Therapieverzicht | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| indizierte Maßnahme aufgrund Kontraindikation nicht durchgeführt | 04 | indizierte Maßnahme aufgrund Kontraindikation nicht durchgeführt | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Infektionstransport (mit Desinfektionsmaßnahmen) | 05 | Infektionstransport (mit Desinfektionsmaßnahmen) | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| aufwendiger Infektionstransport - über die reguläre Ausstattung hinausgehende Infektionsschutzmaßnahmen/- ausrüstung erforderlich | 06 | aufwendiger Infektionstransport - über die reguläre Ausstattung hinausgehende Infektionsschutzmaßnahmen/- ausrüstung erforderlich | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Schwerlasttransport | 07 | Schwerlasttransport | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Zwangsunterbringung | 08 | Zwangsunterbringung | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| aufwendige technische Rettung | 09 | aufwendige technische Rettung | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Einsatz mit LNA/OrgL | 10 | Einsatz mit LNA/OrgL | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| mehrere Patienten | 11 | mehrere Patienten | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| MANV | 12 | MANV | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| kein Notarzt in angemessener Zeit verfügbar | 13 | kein Notarzt in angemessener Zeit verfügbar | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| erschwerter Patientenzugang | 14 | erschwerter Patientenzugang | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| verzögerte Patientenübergabe | 15 | verzögerte Patientenübergabe | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Gewalt gegen Einsatzkräfte | 16 | Gewalt gegen Einsatzkräfte | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Wahl der Zielklinik durch Dritte (z.B. HA, Klinikarzt,...) | 17 | Wahl der Zielklinik durch Dritte (z.B. HA, Klinikarzt,...) | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Wahl der Zielklinik verursacht durch Patientenwunsch | 18 | Wahl der Zielklinik verursacht durch Patientenwunsch | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Einsatzabbruch (dieses Einsatzes) wegen Folgeeinsatz | 19 | Einsatzabbruch (dieses Einsatzes) wegen Folgeeinsatz | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| dieser Einsatz ist ein Folgeeinsatz | 20 | dieser Einsatz ist ein Folgeeinsatz | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |
| Sonstige | 98 | Sonstige | [Einsatzbesonderheiten](CodeSystem-aktin-cs-einsatzbesonderheiten.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Einsatzbesonderheiten | Einsatzbesonderheiten | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zustand vor dem Notfall
1..1 RerforderlicheinmalKode5252

Schwere der Vorerkrankungen, Zustand vor Eintritt des Notfalls.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | PreEmergencyStatus |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | EinsatzBesonderheiten |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Zustand vor Eintritt des Notfalls](ValueSet-aktin-vs-zustand-vor-eintritt-des-notfalls.md) | 2.16.840.1.113883.2.6.60.9.11.91 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| ohne Vorerkrankungen (VE) | 01 | ohne Vorerkrankungen (VE) | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| VE ohne nennenswerte Einschränkung des tgl. Lebens | 02 | VE ohne nennenswerte Einschränkung des tgl. Lebens | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| VE mit nennenswerter Einschränkung des tgl. Lebens | 03 | VE mit nennenswerter Einschränkung des tgl. Lebens | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| normales tgl. Leben unmöglich | 04 | normales tgl. Leben unmöglich | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| Pat. wird in den nächsten 24 Std. sterben, mit und ohne medizinische/-r Hilfe | 05 | Pat. wird in den nächsten 24 Std. sterben, mit und ohne medizinische/-r Hilfe | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Zustand vor Eintritt des Notfalls](CodeSystem-aktin-cs-zustand-vor-eintritt-des-notfalls.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| PreEmergencyStatus | Zustand vor dem Notfall | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Reanimation
1..1 Rerforderlicheinmal1 Element5253

Pflicht für NA-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand, ein SIDS, eine primäre Todesfeststellung (ohne CPR) oder "Patient im Einsatzverlauf verstorben" dokumentiert wurde.

Pflicht für RD-Protokolle, wenn die Diagnose Herz-Kreislauf-Stillstand dokumentiert wurde, oder bei einer Todesfeststellung bzw. einer Dokumentation des Todes im Einsatzverlauf, aber nur wenn eine Notfallrettung ohne erkennbare primäre NA-Beteiligung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND (Diagnose ENTHÄLT (1220 ODER 1813)

ODER KeinTranspMitPat GLEICH [02 ODER 03])

ODER Protokolltyp GLEICH RD UND (Diagnose ENTHÄLT (1220 ODER 1813)

ODER KeinTranspMitPat GLEICH [02 ODER 03])

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimation |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimation | Reanimation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Reanimationssituation
1..1 RerforderlicheinmalKode5254

Wurde eine Reanimation durchgeführt?

Eine begonnene Reanimation ist mit 01 oder 02 oder 03 zu dokumentieren.

Bei primärer Todesfeststellung (ohne CPR) ist nur "Reanimation nicht durchgeführt..." zulässig.

Ohne Patientenkontakt ist nur "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" zulässig.

Bei Diagnose Herz-Kreislauf-Stillstand oder SIDS bzw. bei Dokumentation "Patient im Einsatzverlauf verstorben" ist "keine Reanimationssituation (kein Tod/kein Kreislaufstillstand)" unzulässig.

Kommentar

Triggerfeld für Dokumentationsumfang und Plausibilitätsprüfungen.

Wenn KeinTranspMitPat GLEICH 02, dann ist Reanimationssituation GLEICH (00 ODER 01 ODER 02 ODER 03 ODER 04) unzulässig.

Wenn RDTransport GLEICH 02, dann ist nur Reanimationssituation GLEICH 00 zulässig.

Wenn Diagnose ENTHÄLT (1220 ODER 1813) ODER KeinTranspMitPat GLEICH 03 dann ist Reanimationssituation GLEICH 00 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimationssituation |
| Zugehörigkeit DIVI-MIND | M |
| MIND-Kapitel | Reanimation |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](ValueSet-aktin-vs-lag-eine-reanimationssituation-vor-wurde-von-der.md) | 2.16.840.1.113883.2.6.60.9.11.92 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Reanimationssituation (kein Tod/kein Kreislaufstillstand) | 00 | keine Reanimationssituation (kein Tod/kein Kreislaufstillstand) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt durch dokumentierendes Rettungsmittel | 01 | Reanimation durchgeführt durch dokumentierendes Rettungsmittel | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über fehlendes Therapieziel eingestellt | 02 | Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über fehlendes Therapieziel eingestellt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über mutmaßlichen Patientenwillen eingestellt | 03 | Reanimation durchgeführt und aufgrund nachträglicher Erkenntnis über mutmaßlichen Patientenwillen eingestellt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation durch Andere durchgeführt mit fortbestehendem ROSC bei eigenem Eintreffen | 04 | Reanimation durch Andere durchgeführt mit fortbestehendem ROSC bei eigenem Eintreffen | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, weil sichere Todeszeichen | 05 | Reanimation nicht durchgeführt, weil sichere Todeszeichen | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, aufgrund mutmaßlichen Patientenwillens (z.B. DNR-Order) | 06 | Reanimation nicht durchgeführt, aufgrund mutmaßlichen Patientenwillens (z.B. DNR-Order) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, weil aussichtslose Grunderkrankung bekannt | 07 | Reanimation nicht durchgeführt, weil aussichtslose Grunderkrankung bekannt | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |
| Reanimation nicht durchgeführt, wegen aussichtsloser sonstiger Faktoren (z.B. Zeit überschritten) | 08 | Reanimation nicht durchgeführt, wegen aussichtsloser sonstiger Faktoren (z.B. Zeit überschritten) | [Lag eine Reanimationssituation vor / wurde von der Rettungsmittelbesatzung eine Reanimation begonnen?](CodeSystem-aktin-cs-lag-eine-reanimationssituation-vor-wurde-von-der.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimationssituation | Reanimationssituation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



* 

Reanimation im Detail
1..1 Rerforderlicheinmal13 Elemente5255

Pflicht für NA-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat.

Pflicht für RD-Protokolle, wenn dokumentierendes Rettungsmittel Reanimation durchgeführt hat und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (01 ODER 02 ODER 03)

ODER Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (01 ODER 02 ODER 03)

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

UND NotarztNachgefordert GLEICH 02

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ReanimationDetails |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ReanimationDetails | Reanimation im Detail | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |

* 

Reanimationstechnik
1..* RerforderlichwiederholbarKode5256

Kommentar

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer -2 unzulässig.

Kombinationen mit -1 sind unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | Reanimationstechnik |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | M |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Reanimationstechnik](ValueSet-aktin-vs-reanimationstechnik.md) | 2.16.840.1.113883.2.6.60.9.11.93 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keineAusnahme | -1 | keine | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Einsatz eines public access AED | 01 | Einsatz eines public access AED | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Einsatz eines feedback-Systems | 02 | Einsatz eines feedback-Systems | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| Mechanisches Thoraxkompressionsgerät | 03 | Mechanisches Thoraxkompressionsgerät | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |
| extrakorporale CPR (eCPR) | 04 | extrakorporale CPR (eCPR) | [Reanimationstechnik](CodeSystem-aktin-cs-reanimationstechnik.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| Reanimationstechnik | Reanimationstechnik | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Vermutete Ursache Kreislaufstillstand
1..1 RerforderlicheinmalKode5257

Vermutete Ursache des Kreislaufstillstandes

Die internationalen Vorgaben des Utstein-Style Protokolls unterscheiden die Ursachen eines Kreislaufstillstandes in mehreren Sektionen. Gefragt ist die aus Sicht des Notarztes vermutliche Ursache.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | URKRSTST |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Vermutete Ursache des Kreislaufstillstandes](ValueSet-aktin-vs-vermutete-ursache-des-kreislaufstillstandes.md) | 2.16.840.1.113883.2.6.60.9.11.94 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| kardial | 01 | kardial | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Trauma | 02 | Trauma | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Ertrinken | 03 | Ertrinken | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Hypoxie | 04 | Hypoxie | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Intoxikation | 05 | Intoxikation | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| ICB/SAB | 06 | ICB/SAB | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| SIDS | 07 | SIDS | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Verbluten | 08 | Verbluten | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Stroke | 09 | Stroke | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| metabolisch | 10 | metabolisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Sepsis | 11 | Sepsis | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Anaphylaxie | 12 | Anaphylaxie | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| Stromschlag | 13 | Stromschlag | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| sonstiges nicht medizinisch | 97 | sonstiges nicht medizinisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| sonstiges medizinisch | 98 | sonstiges medizinisch | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Vermutete Ursache des Kreislaufstillstandes](CodeSystem-aktin-cs-vermutete-ursache-des-kreislaufstillstandes.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| URKRSTST | Vermutete Ursache Kreislaufstillstand | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zusammenhang mit Sport
1..1 RerforderlicheinmalKode5258

Zusammenhang mit sportlicher Aktivität:

Besteht ein Zusammenhang des Kreislaufstillstandes mit sportlicher Aktivität?

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | SPORT |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Ja / Nein](ValueSet-aktin-vs-ja-nein.md) | 2.16.840.1.113883.2.6.60.9.11.9 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| Ja | 01 | Ja | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |
| Nein | 02 | Nein | [Ja / Nein](CodeSystem-aktin-cs-ja-nein.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| SPORT | Zusammenhang mit Sport | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Eintreffen First Responder
1..1 RerforderlicheinmalDatum/Zeit5259

Zeitstempel Eintreffen First Responder Angabe von Datum und Uhrzeit

Eintreffzeit eines First Responders als "Vorausversorger" neben dem regulären Rettungsdienst am Einsatzort.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZEOFR |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Notfallgeschehen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZEOFR | Eintreffen First Responder | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Kollaps beobachtet durch
1..1 RerforderlicheinmalKode5260

Person Kollaps beobachtet

Wer hat den Kollaps beobachtet? Ersthelfer entspricht dem nichtmedizinischen Personal bzw. Laien.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCKB |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Kollaps beobachtet durch](ValueSet-aktin-vs-kollaps-beobachtet-durch.md) | 2.16.840.1.113883.2.6.60.9.11.95 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| nicht beobachtetAusnahme | -1 | nicht beobachtet | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| First Responder | 03 | First Responder | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| Sonstige | 98 | Sonstige | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Kollaps beobachtet durch](CodeSystem-aktin-cs-kollaps-beobachtet-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCKB | Kollaps beobachtet durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Herzdruckmassage begonnen durch
1..1 RerforderlicheinmalKode5261

Person Herzdruckmassage begonnen

Wer hat mit der Herzdruckmassage begonnen bzw. den Beginn angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu dokumentieren)

Kommentar

Wenn Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann ist 06 unzulässig.

Wenn Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind 05 ODER 06 unzulässig.

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCHDM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Beginn der Herzdruckmassage durch](ValueSet-aktin-vs-beginn-der-herzdruckmassage-durch.md) | 2.16.840.1.113883.2.6.60.9.11.96 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Herzdruckmassage durchgeführtAusnahme | -1 | keine Herzdruckmassage durchgeführt | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| First Responder | 03 | First Responder | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| Sonstige | 98 | Sonstige | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Beginn der Herzdruckmassage durch](CodeSystem-aktin-cs-beginn-der-herzdruckmassage-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCHDM | Herzdruckmassage begonnen durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Erste Defibrillation durch
1..1 RerforderlicheinmalKode5262

Person Defibrillation durchgeführt

Wer hat die erste Defibrillation durchgeführt bzw. angeordnet? (Es ist die jeweils am höchsten qualifizierte anwesende Person zu kodieren.)

Kommentar

Wenn Protokolltyp GLEICH NA UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann ist 06 unzulässig.

Wenn Protokolltyp GLEICH RD UND Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind 05 ODER 06 unzulässig.

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZCDEFI |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Erste Defibrillation durch](ValueSet-aktin-vs-erste-defibrillation-durch.md) | 2.16.840.1.113883.2.6.60.9.11.97 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Defibrillation durchgeführtAusnahme | -1 | keine Defibrillation durchgeführt | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| Ersthelfende | 01 | Ersthelfende | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| aktivierte Ersthelfende (z.B. App-Ersthelfende) | 02 | aktivierte Ersthelfende (z.B. App-Ersthelfende) | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| First Responder | 03 | First Responder | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| KTW-Besatzung | 04 | KTW-Besatzung | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| RTW-Besatzung | 05 | RTW-Besatzung | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| NA-Rettungsmittel | 06 | NA-Rettungsmittel | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| Sonstige | 98 | Sonstige | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |
| nicht bekanntAusnahme | 99 | nicht bekannt | [Erste Defibrillation durch](CodeSystem-aktin-cs-erste-defibrillation-durch.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZCDEFI | Erste Defibrillation durch | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Beginn Herzdruckmassage
1..1 RerforderlicheinmalDatum/Zeit5263

Zeitpunkt Beginn Herzdruckmassage; Angabe von Datum und Uhrzeit

Erster Zeitpunkt, zu dem mit der Herzdruckmassage begonnen wurde, ggf. schätzen.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZHDM |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZHDM | Beginn Herzdruckmassage | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt erste Defibrillation
1..1 RerforderlicheinmalDatum/Zeit5264

Zeitpunkt erste Defibrillation; Angabe von Datum und Uhrzeit

Zeitpunkt der ersten Defibrillation.

Pflicht für NA-Protokolle, wenn eine Defibrillation durch den KTW, RTW oder NA dokumentiert wurde Pflicht für RD-Protokolle, wenn eine Defibrillation durch den KTW oder RTW dokumentiert wurde und eine Notfallrettung ohne erkennbare NA-Beteiligung bzw. -Nachforderung vorliegt.

Kommentar

Pflicht wenn:

Protokolltyp GLEICH NA UND ZCDEFI GLEICH (04 ODER 05 ODER 06)

ODER Protokolltyp GLEICH RD UND ZCDEFI GLEICH (04 ODER 05)

UND EinsatzArt GLEICH (02 ODER 04 ODER 06 ODER 08)

UND NotarztNachgefordert GLEICH 02 Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer "1902-02-02T22:00:00.000+01:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZDEFI1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZDEFI1 | Zeitpunkt erste Defibrillation | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zeitpunkt erster ROSC
1..1 RerforderlicheinmalDatum/Zeit5265

Zeitpunkt 1. ROSC; Angabe von Datum und Uhrzeit

Bei Wiedereintritt eines Eigenkreislaufs (ROSC) ist die Zeit zu notieren. Ab diesem Zeitpunkt hat der Patient einen eigenen Kreislauf mit einem messbaren Puls. Auch wenn dieser wieder zusammenbricht.

ROSC = return of spontaneous circulation (Spontankreislauf)

Kommentar

Pflicht wenn:

ROSC GLEICH 02 Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer "1902-02- 02T00:00:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZROSC1 |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | siehe Hinweise/Plausibilitäten/Abhängigkeiten |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZROSC1 | Zeitpunkt erster ROSC | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

ROSC erreicht
1..1 RerforderlicheinmalKode5266

Erreichen eines Spontankreislaufs

Konnte durch die Reanimationsmaßnahmen jemals ein spontaner Kreislauf > 20 Sekunden etabliert werden?

Wenn laut Feld KHAUF "Krankenhausaufnahme mit ROSC", dann in Feld ROSC nur "jemals ROSC" zulässig.

Kommentar

Wenn KHAUF GLEICH 02, dann nur ROSC GLEICH 02 zulässig.

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer -2 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ROSC |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Massnahmen |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [niemals ROSC / jemals ROSC](ValueSet-aktin-vs-niemals-rosc-jemals-rosc.md) | 2.16.840.1.113883.2.6.60.9.11.98 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| niemals ROSC | 01 | niemals ROSC | [niemals ROSC / jemals ROSC](CodeSystem-aktin-cs-niemals-rosc-jemals-rosc.md) |
| jemals ROSC | 02 | jemals ROSC | [niemals ROSC / jemals ROSC](CodeSystem-aktin-cs-niemals-rosc-jemals-rosc.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ROSC | ROSC erreicht | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Zustand bei Klinikaufnahme
1..1 RerforderlicheinmalKode5267

Patientenzustand bei Krankenhausaufnahme

Zustand bei Übergabe an die Zielklinik.

Kommentar

Wenn Reanimationssituation GLEICH 00, dann sind alle Werte außer -2 unzulässig.

Wenn Reanimationssituation GLEICH (05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer 01 unzulässig.

Datentyp:
Kode

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | KHAUF |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Ja |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | -2 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5; Werteliste Kapitel 3

Konzeptliste

| | | |
| :--- | :--- | :--- |
| [Patientenzustand bei Krankenhausaufnahme](ValueSet-aktin-vs-patientenzustand-bei-krankenhausaufnahme.md) | 2.16.840.1.113883.2.6.60.9.11.99 | 2026-09-21 |

| | | | |
| :--- | :--- | :--- | :--- |
| keine Krankenhausaufnahme, Tod an der Einsatzstelle | 01 | keine Krankenhausaufnahme, Tod an der Einsatzstelle | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |
| Krankenhausaufnahme mit ROSC | 02 | Krankenhausaufnahme mit ROSC | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |
| Krankenhausaufnahme unter laufender Reanimation | 03 | Krankenhausaufnahme unter laufender Reanimation | [Patientenzustand bei Krankenhausaufnahme](CodeSystem-aktin-cs-patientenzustand-bei-krankenhausaufnahme.md) |

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| KHAUF | Zustand bei Klinikaufnahme | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |


* 

Ende der Reanimationsmaßnahmen
1..1 RerforderlicheinmalDatum/Zeit5268

Zeitpunkt TOD; Angabe von Datum und Uhrzeit

Beendigungszeitpunkt der Reanimationsmaßnahmen.

Kommentar

Wenn Reanimationssituation GLEICH (00 ODER 05 ODER 06 ODER 07 ODER 08), dann sind alle Werte außer "1902-02- 02T00:00:00" unzulässig.

Datentyp:
Datum/Zeit

Eigenschaften:

| |
| :--- |
| mindestens Tag, Monat und Jahr, Stunde und Minute |

Angaben der Spezifikation

| | |
| :--- | :--- |
| Feldname | ZTOD |
| Zugehörigkeit DIVI-MIND | DM |
| MIND-Kapitel | ReanimationDetails |
| DIVI-Kapitel | Reanimation |
| Einfach- oder Mehrfachfeld | E |
| Pflichtfeld laut Spezifikation | Nein |
| MIND-Teildatensatz | NA + RD |
| Technischer Default MIND | 1902-02-02T22:00:00.000+01:00 |

Quelle:
Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Release 2 vom 21.09.2026, Kapitel 5

Terminologie-Assoziationen

| | | |
| :--- | :--- | :--- |
| ZTOD | Ende der Reanimationsmaßnahmen | [Feldnamen DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1](CodeSystem-aktin-cs-feldnamen.md) |



ART-DECOR-Projekt „DIVI-Notfalleinsatzprotokoll und MIND“ (notap-), Datensatz „DIVI-Notfalleinsatzprotokoll 7.1 / MIND 7.1“ (2.16.840.1.113883.2.6.60.9.1.3), 2026 / Version 7.1.2
18 Gruppen, 2 Untergruppen, 123 Elemente. Erzeugt 2026-12-10.

