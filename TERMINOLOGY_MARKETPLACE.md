# Terminology Marketplace

Stand: 18.12.2026.

Diese Sammlung hält SNOMED-CT-Konzepte fest, die für den Leitfaden „AKTIN Notfalldokumentation“ nützlich sein können, aber noch nicht verwendet werden oder nur als Vergleich dienen. Die Abschnitte sind nach Themen geordnet. Jede Zeile nennt den Code, die bevorzugte Bezeichnung der internationalen Ausgabe, die Herkunft und ob der Code im Leitfaden heute vorkommt.

**Aufnahmeregel.** Aufgenommen sind nur Konzepte der internationalen Ausgabe von SNOMED CT. Jeder Code ist am 18.12.2026 gegen die internationale Ausgabe geprüft und dort aktiv. Codes aus nationalen Erweiterungen, zum Beispiel der niederländischen (Namensraum 1000146), übernimmt der Leitfaden nicht. Wo eine solche Erweiterung einen Bedarf belegt, den die internationale Ausgabe nicht deckt, steht der Bedarf in `TO_DECIDE_HL7_TC_TERMINOLOGIEN.md` (T-09).

**Quellen.**

* **Nictiz:** ART-DECOR-Projekt „Acute Zorg“ (acutezorg-), Release 2.5.0-beta.2 vom 03.12.2025, Transaktion „Sturen overdracht AMB aan SEH“ (Übergabe Rettungsdienst an Notaufnahme) und Transaktion „Sturen terugrapportage SEH aan AMB“ (Rückmeldung Notaufnahme an Rettungsdienst). In der Spalte Herkunft steht der Name der Werteliste bei Nictiz.
* **CH EMS:** FHIR-Leitfaden „CH EMS“ von HL7 Schweiz, Version 2.0.1 (STU 2), Einsatzprotokoll des Interverbands für Rettungswesen (IVR). In der Spalte Herkunft steht der Name der Werteliste „IVR …“. Codes aus dem eigenen Codesystem des IVR sind nicht aufgenommen. CH EMS liefert außerdem ein SNOMED-CT-Supplement mit Bezeichnungen in de-CH, fr-CH und it-CH. Es ist ein Vorbild für deutsche Anzeigenamen (T-06), aber nicht fehlerfrei: 89149003 „Stretcher“ ist dort mit „Schaufelbahre“ übersetzt, also einem anderen Gerät.
* **Eigene Auswahl:** Konzepte, die bei der Auswertung dieser Quellen in der internationalen Ausgabe gesucht und gefunden wurden.

**Status.** Die Sammlung ist eine Arbeitsgrundlage. Ein Eintrag ist kein Beschluss, den Code zu verwenden. Übernahmen in den Leitfaden stehen in der Spalte „Im Leitfaden“ oder im Text des Abschnitts.

## 1. Herzrhythmus und Puls

Nictiz verwendet 19 Codes für den Herzrhythmus, alle aus der internationalen Ausgabe. Sechs davon nutzt der Leitfaden bereits in der Werteliste zum EKG-Befund der Präklinik. CH EMS führt beim Puls Asystolie, Tachykardie und Bradykardie sowie die Messmethode und die Pulsqualität.

Zu 251150006 „Sinus rhythm“: Der Code war als Ersatz für 4251000202104 „Regular heart rhythm“ geprüft (D-07, T-02). Das Feld „Herzaktion rhythmisch“ des DIVI-Notfalleinsatzprotokolls fragt nach der Regelmäßigkeit, nicht nach dem Sinusrhythmus. Ein regelmäßiger Rhythmus kann auch ein anderer als der Sinusrhythmus sein, zum Beispiel ein Vorhofflattern mit fester Überleitung, ein Knotenrhythmus oder ein Schrittmacherrhythmus. Entscheidung (Kai, 18.12.2026): Der Leitfaden behält 4251000202104 und nimmt 251150006 nicht als Ziel für „Herzaktion rhythmisch: Ja“.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 397829000 | Asystole | Nictiz: Hartritmes SNOMED; CH EMS: IVR Pulse Result | EKG-Befund (Präklinik) |
| 234172002 | Pulseless electrical activity | Nictiz: Hartritmes SNOMED | EKG-Befund (Präklinik) |
| 71908006 | Ventricular fibrillation | Nictiz: Hartritmes SNOMED | EKG-Befund (Präklinik) |
| 405806007 | Pulseless ventricular tachycardia | Nictiz: Hartritmes SNOMED | nein |
| 48867003 | Bradycardia | Nictiz: Hartritmes SNOMED; CH EMS: IVR Pulse Result | nein |
| 3424008 | Tachycardia | CH EMS: IVR Pulse Result, IVR Symptom | nein |
| 251157009 | Narrow QRS ventricular tachycardia | Nictiz: Hartritmes SNOMED | nein |
| 251156000 | Wide QRS ventricular tachycardia | Nictiz: Hartritmes SNOMED | nein |
| 251150006 | Sinus rhythm | Nictiz: Hartritmes SNOMED | nein |
| 49436004 | Atrial fibrillation | Nictiz: Hartritmes SNOMED | EKG-Befund (Präklinik) |
| 11849007 | AV junctional rhythm | Nictiz: Hartritmes SNOMED | nein |
| 61277005 | Accelerated idioventricular rhythm | Nictiz: Hartritmes SNOMED | nein |
| 81898007 | Ventricular escape rhythm | Nictiz: Hartritmes SNOMED | nein |
| 63593006 | Supraventricular premature beats | Nictiz: Hartritmes SNOMED | nein |
| 270492004 | First degree atrioventricular block | Nictiz: Hartritmes SNOMED | nein |
| 195042002 | Second degree atrioventricular block | Nictiz: Hartritmes SNOMED | EKG-Befund (Präklinik) |
| 27885002 | Complete atrioventricular block | Nictiz: Hartritmes SNOMED | EKG-Befund (Präklinik) |
| 50799005 | Atrioventricular dissociation | Nictiz: Hartritmes SNOMED | nein |
| 1332373008 | Agonal rhythm | Nictiz: Hartritmes SNOMED | nein |
| 251176006 | Multiple premature ventricular complexes | Nictiz: Hartritmes SNOMED | nein |
| 113011001 | Palpation | CH EMS: IVR Pulse Method | nein |
| 260407003 | Weak | CH EMS: IVR Intensity | nein |
| 17621005 | Normal | CH EMS: IVR Findings Airway, IVR Intensity, IVR Size | nein |
| 260404005 | Strong | CH EMS: IVR Intensity | nein |
| 10179008 | Invasive | CH EMS: IVR Blood Pressure Method | nein |
| 22762002 | Non-invasive | CH EMS: IVR Blood Pressure Method | nein |

Der Wert 17621005 „Normal“ ist bei CH EMS ein allgemeiner Qualifikator, der in mehreren Wertelisten vorkommt. 10179008 und 22762002 beschreiben die Methode der Blutdruckmessung.

## 2. Körperregion bei Verletzungen

### 2.1 Zuordnung der Verletzungsschwere nach Körperregion (ConceptMap Verdachtsdiagnosen)

Die Verdachtsdiagnosen des DIVI-Notfalleinsatzprotokolls führen Verletzungen als Schweregrad je Körperregion: „leicht“, „mittel“, „schwer“, „lebensbedrohlich oder tödlich“. Die Region steht nicht im Anzeigenamen, sondern in der Beschreibung des Konzepts im ART-DECOR-Datensatz („Gruppe: …“). Die ConceptMap `aktin-cm-prae-verdachtsdiagnosen` ordnet die 44 Codes der Region zu, mit der Äquivalenz `wider`. Der Schweregrad ist im Ziel nicht ausgedrückt. Die ConceptMap bleibt unter fachlichem Review.

Nictiz hat nicht für jede dieser Regionen ein Konzept. Wo Nictiz eines hat, ist es teils enger oder nach Mechanismus geteilt. Für diese Fälle ist ein Konzept der internationalen Ausgabe gewählt, das die Region als Ganzes trifft. CH EMS verwendet für das Schädel-Hirn-Trauma und die Gefäßverletzung dieselben Konzepte wie die ConceptMap.

| Codes | Region im Datensatz | Ziel | Bezeichnung (international) | Herkunft | Vergleich Nictiz |
|---|---|---|---|---|---|
| 2001–2004 | SHT | 127295002 | Traumatic brain injury | eigene Auswahl, ebenso CH EMS | 82271004 Injury of head (Kopfverletzung ohne Hirnbeteiligung eingeschlossen, daher zu weit) |
| 2101–2104 | Trauma Gesicht/Kopf/Hals | 897601009 | Injury of head and/or neck | eigene Auswahl | 125593007 Injury of face (nur Gesicht) |
| 2201–2204 | Trauma HWS | 262522002 | Injury of cervical spine | eigene Auswahl | 1156538002 Injury of vertebral column region (ganze Wirbelsäule) |
| 2301–2304 | Trauma Thorax | 262525000 | Chest injury | eigene Auswahl | 422916003 stumpf, 283473009 Stichverletzung |
| 2401–2404 | Trauma Abdomen | 128069005 | Injury of abdomen | eigene Auswahl | 424863004 stumpf, 443183003 penetrierend |
| 2501–2504 | Trauma BWS/LWS | 1156538002 | Injury of vertebral column region | Nictiz, Toestandsbeeld SNOMED | gleicher Code. Enger wären 262523007 (BWS) und 262524001 (LWS), die Region des Datensatzes umfasst beide |
| 2601–2604 | Trauma Becken | 282771003 | Pelvic injury | Nictiz, Toestandsbeeld SNOMED | gleicher Code |
| 2701–2704 | Trauma obere Extremität | 127278005 | Injury of upper extremity | eigene Auswahl | nur nach Art: Fraktur 23406007, Prellung 68142008, Distorsion 123536004, Luxation 263017003 |
| 2801–2804 | Trauma untere Extremität | 127279002 | Injury of lower limb | eigene Auswahl | nur nach Art: Fraktur 46866001, Prellung 91603007, Distorsion 281599007, Luxation 263028004 |
| 2901–2904 | Trauma Weichteile | 282026002 | Injury of soft tissue | eigene Auswahl | kein Konzept |
| 2911–2914 | Trauma Gefäßverletzungen | 57662003 | Injury of blood vessel | eigene Auswahl, ebenso CH EMS | kein Konzept |

### 2.2 Weitere Verletzungskonzepte

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 82271004 | Injury of head | Nictiz: Toestandsbeeld SNOMED | nein |
| 110030002 | Concussion injury of brain | Nictiz: Toestandsbeeld SNOMED | nein |
| 262689001 | Contusion of cerebrum | Nictiz: Toestandsbeeld SNOMED | nein |
| 125593007 | Injury of face | Nictiz: Toestandsbeeld SNOMED | nein |
| 282752000 | Injury of eye region | Nictiz: Toestandsbeeld SNOMED | nein |
| 232356000 | Traumatic epistaxis | Nictiz: Toestandsbeeld SNOMED | nein |
| 1156538002 | Injury of vertebral column region | Nictiz: Toestandsbeeld SNOMED | nein |
| 262523007 | Injury of thoracic spine | eigene Auswahl | nein |
| 262524001 | Injury of lumbar spine | eigene Auswahl | nein |
| 422916003 | Blunt injury of thorax | Nictiz: Toestandsbeeld SNOMED | nein |
| 283473009 | Stab wound of chest | Nictiz: Toestandsbeeld SNOMED | nein |
| 424863004 | Blunt injury of abdomen | Nictiz: Toestandsbeeld SNOMED | nein |
| 443183003 | Penetrating wound of abdomen | Nictiz: Toestandsbeeld SNOMED | nein |
| 282771003 | Pelvic injury | Nictiz: Toestandsbeeld SNOMED | nein |
| 23406007 | Fracture of upper limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 68142008 | Contusion of upper limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 123536004 | Sprain of ligament of upper limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 263017003 | Dislocation of joint of upper limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 46866001 | Fracture of lower limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 91603007 | Contusion of lower limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 281599007 | Sprain of ligament of lower limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 263028004 | Dislocation of joint of lower limb | Nictiz: Toestandsbeeld SNOMED | nein |
| 262595009 | Traumatic amputation | Nictiz: Toestandsbeeld SNOMED; CH EMS: IVR Diagnosis | nein |
| 125665001 | Crushing injury | Nictiz: Toestandsbeeld SNOMED | nein |
| 1163387009 | Multiple traumatic injuries | Nictiz: Toestandsbeeld SNOMED | nein |
| 213389000 | Severe multiple injuries | CH EMS: IVR Diagnosis | nein |
| 397181002 | Open fracture | CH EMS: IVR Diagnosis | nein |
| 125643001 | Open wound | CH EMS: IVR Diagnosis | nein |
| 125587004 | Superficial injury | CH EMS: IVR Diagnosis | nein |
| 125670008 | Foreign body | CH EMS: IVR Diagnosis | nein |
| 125666000 | Burn | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 426284001 | Chemical burn | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 371704001 | Injury due to chemical exposure | CH EMS: IVR Diagnosis | nein |
| 370977006 | Frostbite | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 44400004 | Toxic effect of venom | CH EMS: IVR Diagnosis | nein |

### 2.3 Anatomische Körperregionen

CH EMS führt eine Werteliste anatomischer Regionen für die Lokalisation von Verletzungen und Befunden. Die Notaufnahme kennt im Leitfaden die Werteliste „Körperregionen der Verletzung“, die Präklinik keine.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 69536005 | Head structure | CH EMS: IVR Body Region | nein |
| 81745001 | Eye structure | CH EMS: IVR Body Region | nein |
| 117590005 | Ear structure | CH EMS: IVR Body Region | nein |
| 45206002 | Nasal structure | CH EMS: IVR Body Region | nein |
| 661005 | Jaw region structure | CH EMS: IVR Body Region | nein |
| 312533001 | Structure of mouth and/or pharynx | CH EMS: IVR Body Region | nein |
| 245543004 | Dentition | CH EMS: IVR Body Region | nein |
| 45048000 | Neck structure | CH EMS: IVR Body Region | nein |
| 51185008 | Thoracic structure | CH EMS: IVR Body Region | Körperregionen der Verletzung (Notaufnahme) |
| 818983003 | Abdomen | CH EMS: IVR Body Region | nein |
| 71934003 | Genital structure | CH EMS: IVR Body Region | nein |
| 46862004 | Buttock structure | CH EMS: IVR Body Region | nein |
| 16982005 | Shoulder region structure | CH EMS: IVR Body Region | nein |
| 40983000 | Upper arm structure | CH EMS: IVR Body Region | nein |
| 127949000 | Elbow region structure | CH EMS: IVR Body Region | nein |
| 14975008 | Forearm structure | CH EMS: IVR Body Region | nein |
| 8205005 | Wrist region structure | CH EMS: IVR Body Region | nein |
| 85562004 | Hand structure | CH EMS: IVR Body Region | nein |
| 68367000 | Thigh structure | CH EMS: IVR Body Region | nein |
| 72696002 | Knee region structure | CH EMS: IVR Body Region | nein |
| 30021000 | Lower leg structure | CH EMS: IVR Body Region | nein |
| 344001 | Ankle region structure | CH EMS: IVR Body Region | nein |
| 56459004 | Foot structure | CH EMS: IVR Body Region | nein |

## 3. Diagnosen

### 3.1 Weitere Zielcodes für die ConceptMap der Verdachtsdiagnosen

| Code im Datensatz | Ziel heute | Vorschlag | Herkunft | Entscheidung |
|---|---|---|---|---|
| 3002 Inhalationstrauma/Rauchgasinhalation | 426936004 Smoke inhalation injury (`narrower`) | 423234004 Inhalation injury | Nictiz | übernommen: Ziel 423234004, `equivalent`. Der Anzeigename nennt das Inhalationstrauma allgemein, die Rauchgasinhalation ist ein Fall davon. |
| 3006 Tauchunfall | 217623006 Accident due to pressure changes in diving (`inexact`) | 241977008 Diving barotrauma | Nictiz | nicht übernommen: enger, unser Ziel trifft den Unfall besser |
| 1811 Hitzeerschöpfung, Hitzschlag | 52072009 Heat stroke (`narrower`) | 1197782006 Hyperthermia | Nictiz | geprüft, anders gelöst: zwei Ziele 95868006 Heat exhaustion und 52072009 Heat stroke, je `narrower`. 1197782006 ist ein Befund (erhöhte Körpertemperatur) und trifft die Hitzeerschöpfung nicht. Oberbegriff beider Ziele wäre 111735006 Effects of heat. |
| 1220 Herz-Kreislauf-Stillstand | 410429000 Cardiac arrest | 261195002 Circulatory arrest | Nictiz | nicht übernommen: unser Ziel passt zum Begriff „Herz-“ |
| 1504 Suizidalität | 267073005 | 82313006 Suicide attempt, 440144004 Injury due to suicide attempt | Nictiz | nicht übernommen: anderer Sachverhalt. CH EMS verwendet wie die ConceptMap 267073005. |
| 1213 hypertensive Entgleisung | 443482000 (`inexact`) | 706882009 Hypertensive crisis | CH EMS | offen, zum fachlichen Review |
| 1103 ICB (klin. Diagn.) | 274100004 | 738779002 Spontaneous intracranial haemorrhage | CH EMS | nicht übernommen: „intrakraniell“ ist weiter als „intrazerebral“ |

Nicht übernommen sind die Nictiz-Codes für „Palliative Situation“ (1815) und „Hochkontagiöse Erreger“ (1809). Beide stammen aus der niederländischen Erweiterung. Der Bedarf steht in T-09.

### 3.2 Diagnoseliste von CH EMS im Abgleich

CH EMS führt 85 Diagnosen in SNOMED CT, dazu weitere mit eigenen Codes des IVR. Die Verletzungen stehen in Abschnitt 2.2. Von den übrigen 71 Diagnosen sind 31 auch Ziel der ConceptMap der Verdachtsdiagnosen. Die anderen 40 sind Kandidaten für das fachliche Review der ConceptMap.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 840321001 | Signs of drug withdrawal | CH EMS: IVR Diagnosis | nein |
| 25702006 | Alcohol intoxication | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 7895008 | Poisoning by drug AND/OR medicinal substance | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 52448006 | Dementia | CH EMS: IVR Diagnosis | nein |
| 191956005 | Psychogenic hyperventilation | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 267073005 | Suicidal | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 281239006 | Acute asthma | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 409623005 | Respiratory insufficiency | CH EMS: IVR Diagnosis | nein |
| 79688008 | Respiratory obstruction | CH EMS: IVR Diagnosis | Atmung (Präklinik) |
| 267036007 | Dyspnea | CH EMS: IVR Diagnosis, IVR Respiration Observation, IVR Symptom | Atmung (Präklinik) |
| 195951007 | Acute exacerbation of chronic obstructive pulmonary disease | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 54150009 | Upper respiratory infection | CH EMS: IVR Diagnosis | nein |
| 50417007 | Lower respiratory tract infection | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 19242006 | Pulmonary edema | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 394659003 | Acute coronary syndrome | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 401303003 | Acute ST segment elevation myocardial infarction | CH EMS: IVR Diagnosis | nein |
| 39579001 | Anaphylaxis | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 84114007 | Heart failure | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 698247007 | Cardiac arrhythmia | CH EMS: IVR Diagnosis | nein |
| 706882009 | Hypertensive crisis | CH EMS: IVR Diagnosis | nein |
| 45007003 | Low blood pressure | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 355001 | Hemorrhagic shock | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 89138009 | Cardiogenic shock | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 735173007 | Anaphylactic shock | CH EMS: IVR Diagnosis | nein |
| 76571007 | Septic shock | CH EMS: IVR Diagnosis | nein |
| 129577007 | Neurogenic shock | CH EMS: IVR Diagnosis | nein |
| 16472761000119108 | Obstructive shock | CH EMS: IVR Diagnosis | nein |
| 410429000 | Cardiac arrest | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 59282003 | Pulmonary embolism | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 271594007 | Syncope | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 29857009 | Chest pain | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 95570007 | Kidney stone | CH EMS: IVR Diagnosis | nein |
| 723188008 | Renal insufficiency | CH EMS: IVR Diagnosis | nein |
| 81996005 | Torsion of testis | CH EMS: IVR Diagnosis | nein |
| 267064002 | Retention of urine | CH EMS: IVR Diagnosis | nein |
| 301822002 | Abnormal vaginal bleeding | CH EMS: IVR Diagnosis | nein |
| 85189001 | Acute appendicitis | CH EMS: IVR Diagnosis | nein |
| 9209005 | Acute abdomen | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 74474003 | Gastrointestinal hemorrhage | CH EMS: IVR Diagnosis | nein |
| 312158001 | Infection of digestive system | CH EMS: IVR Diagnosis | nein |
| 81060008 | Intestinal obstruction | CH EMS: IVR Diagnosis | nein |
| 62315008 | Diarrhea | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 14760008 | Constipation | CH EMS: IVR Diagnosis | nein |
| 16932000 | Nausea and vomiting | CH EMS: IVR Diagnosis | neurologische Auffälligkeiten (Präklinik) |
| 80384002 | Epiglottitis | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 71186008 | Croup | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 161891005 | Backache | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 51178009 | Sudden infant death syndrome | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 302866003 | Hypoglycemia | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 80394007 | Hyperglycemia | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 34095006 | Dehydration | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 237840007 | Disorder of electrolytes | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 249366005 | Bleeding from nose | CH EMS: IVR Diagnosis | nein |
| 386661006 | Fever | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 91302008 | Sepsis | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 419045004 | Loss of consciousness | CH EMS: IVR Diagnosis | nein |
| 3006004 | Disturbance of consciousness | CH EMS: IVR Diagnosis | nein |
| 41497008 | Febrile convulsion | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 91175000 | Seizure | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 230456007 | Status epilepticus | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 7180009 | Meningitis | CH EMS: IVR Diagnosis | Grund der Isolation (Notaufnahme) |
| 738779002 | Spontaneous intracranial hemorrhage | CH EMS: IVR Diagnosis | nein |
| 264552009 | Neurological deficit | CH EMS: IVR Diagnosis | nein |
| 286933003 | Confusional state | CH EMS: IVR Diagnosis | psychischer Zustand (Präklinik) |
| 230690007 | Cerebrovascular accident | CH EMS: IVR Diagnosis | nein |
| 362973001 | Disorder of puerperium | CH EMS: IVR Diagnosis | nein |
| 398254007 | Pre-eclampsia | CH EMS: IVR Diagnosis | nein |
| 34801009 | Ectopic pregnancy | CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen |
| 48782003 | Delivery normal | CH EMS: IVR Diagnosis | nein |
| 404640003 | Dizziness | CH EMS: IVR Diagnosis | neurologische Auffälligkeiten (Präklinik) |
| 419620001 | Death | CH EMS: IVR Diagnosis | nein |

### 3.3 Status einer Diagnose

CH EMS unterscheidet Arbeits-, Verdachts-, Differenzial- und gesicherte Diagnose. Im Leitfaden trägt die Verdachtsdiagnose der Präklinik den Status über `verificationStatus` der Condition.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 5558000 | Working diagnosis | CH EMS: IVR Diagnosis Type | nein |
| 2931005 | Probable diagnosis | CH EMS: IVR Diagnosis Type | nein |
| 47965005 | Differential diagnosis | CH EMS: IVR Diagnosis Type | nein |
| 14657009 | Established diagnosis | CH EMS: IVR Diagnosis Type | nein |

## 4. Unfallgeschehen und Ereignis

### 4.1 Mechanismus und Ereignisart

Nictiz führt ein einziges Element „Mechanisme“. Darin stehen Unfallart, Absicht und Folge nebeneinander. CH EMS führt eine Ereignisart, die zwischen Krankheit und Unfall sowie nach dem Umfeld des Unfalls unterscheidet (Arbeit, Sport, Haushalt, Verkehr). Der Leitfaden trennt Unfallursache (Absicht, LOINC 11375-3), Unfallkinetik und Unfallart Traumaregister. Der Code 33501000146107 „hoog energetisch trauma“ (Hochrasanztrauma) ist nicht aufgenommen, er stammt aus der niederländischen Erweiterung (T-09).

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden | Passt zu |
|---|---|---|---|---|
| 39104002 | Illness | CH EMS: IVR Event | nein | Ereignisart (Krankheit statt Unfall) |
| 418161006 | Vehicle accident | CH EMS: IVR Event | nein | Unfallart Traumaregister (Verkehr) |
| 17542004 | Accident while engaged in work-related activity | CH EMS: IVR Event | nein | Umfeld des Unfalls |
| 57701003 | Accident while engaged in sports activity | CH EMS: IVR Event | nein | Umfeld des Unfalls |
| 79573009 | Accident while engaged in household activity | CH EMS: IVR Event | nein | Umfeld des Unfalls |
| 1912002 | Fall | Nictiz: Mechanisme SNOMED; CH EMS: IVR Event | nein | Unfallkinetik |
| 35468003 | Crushed in between objects | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 217176002 | Accident caused by fire and flames | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 80032004 | Fire | CH EMS: IVR Event | nein | Unfallkinetik |
| 242532003 | Burning caused by caustic organic chemical | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 418908004 | Exposure to electric current | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 39826003 | Struck by explosion | Nictiz: Mechanisme SNOMED | Unfallart Traumaregister (Notaufnahme) | Unfallkinetik |
| 19440001 | Explosion | CH EMS: IVR Event | nein | Unfallkinetik |
| 218190002 | Exposure to radiation | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 88817006 | Exposure to inanimate mechanical force | Nictiz: Mechanisme SNOMED | nein | Unfallkinetik |
| 87970004 | Nonfatal submersion | Nictiz: Mechanisme SNOMED; CH EMS: IVR Diagnosis | ConceptMap Verdachtsdiagnosen (3005) | Unfallkinetik |
| 271877004 | Suffocating | Nictiz: Mechanisme SNOMED | nein | Folge, kein Mechanismus |
| 428200002 | Assault by person | Nictiz: Mechanisme SNOMED | nein | Unfallursache (Absicht) |
| 52684005 | Assault | CH EMS: IVR Event, IVR Violence Result | nein | Unfallursache (Absicht) |
| 418019003 | Accidental event | Nictiz: Mechanisme SNOMED | nein | Unfallursache (Absicht) |
| 82313006 | Suicide attempt | Nictiz: Mechanisme SNOMED | nein | Unfallursache (Absicht) |
| 1631000175102 | Patient not asked | CH EMS: IVR Event | nein | Angabe fehlt |
| 261665006 | Unknown | CH EMS: IVR Event, IVR Yes/No/Unknown | Ja/Nein/Unbekannt (Notaufnahme) | Angabe fehlt |

### 4.2 Fahrzeug und Unfallgegner

Nictiz kodiert das Fahrzeug des Patienten und das des Unfallgegners als physisches Objekt, wie der Leitfaden beim Fahrzeug des Verunfallten. Für das Fahrrad bleibt der Leitfaden bei 31493009 „Pedal cycle, device“. Nictiz verwendet 70224005 „Bicycle“. Beide sind international.

Der Fußgänger ist bei Nictiz ein Wert der Werteliste zum Fahrzeug, mit 257518000 „Pedestrian“ (Person). Der Leitfaden führt ihn beim Fahrzeug des Verunfallten als „kein Fahrzeug – als Fußgänger angefahren“ mit dem ICD-10-Code V09.3. Die vorgeschlagene Zuordnungsvorschrift zwischen Unfallkinetik und Unfallart Traumaregister beginnt mit dem Fußgänger (S-27). 257518000 wäre der international verfügbare SNOMED-CT-Code für diesen Wert. Die Frage, ob er den ICD-10-Code ersetzt, steht als S-29 in `TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md`. Für die CDA-Implementierung brauchte das eine neue Version der Werteliste in ART-DECOR.

Nicht aufgenommen sind E-Bike (33601000146106), Speedbike (33611000146108) und Hindernis (33621000146103), alle aus der niederländischen Erweiterung.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 71783008 | Automobile | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 25139002 | Moped | Nictiz: Vervoermiddel Patiënt SNOMED | nein |
| 22674006 | Motor bus | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 70224005 | Bicycle | Nictiz: Vervoermiddel Patiënt SNOMED | nein |
| 90748009 | Motorcycle | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 38548008 | Streetcar | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 62193008 | Railway train | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 12247004 | Truck | Nictiz: Vervoermiddel Patiënt SNOMED | Fahrzeug des Verunfallten |
| 705431005 | Assistive scooter | Nictiz: Vervoermiddel Patiënt SNOMED | nein |
| 257518000 | Pedestrian | Nictiz: Vervoermiddel Patiënt SNOMED | nein |
| 32906002 | Victim, pedestrian in vehicular AND/OR traffic accident | Nictiz: Vervoermiddel contra SNOMED | nein |
| 387961004 | Kingdom Animalia | Nictiz: Vervoermiddel contra SNOMED | nein |

## 5. Schutzausrüstung beim Unfall

Der Leitfaden kennt keine Angabe zur Schutzausrüstung beim Unfall. Die Frage, ob der Datensatz sie aufnehmen soll, steht als S-28 in `TO_DECIDE_DIVI_SEKTION_NOTFALLDOKUMENTATION.md`.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 285695004 | Helmet | Nictiz: Beschermingsmiddelen SNOMED | nein |
| 60054005 | Seat belt | Nictiz: Beschermingsmiddelen SNOMED | nein |
| 102384007 | Motor vehicle airbag | Nictiz: Beschermingsmiddelen SNOMED | nein |
| 464916003 | Assistive automobile child safety seat | Nictiz: Beschermingsmiddelen SNOMED | nein |

## 6. Pupillen und Auge

Für die Pupillenweite „weit“ verwendet der Leitfaden 188557000 „Large pupil“, nicht 37125009 „Dilated pupil“ wie Nictiz. CH EMS kodiert die Weite mit allgemeinen Größenqualifikatoren und die Form mit 421356009 „Pupil round“ und 79017007 „Deformed pupil“. Der Leitfaden kodiert die Form und die Lichtreaktion nach dem Vorbild der MII mit LOINC (T-07). Den Herdblick bildet der Leitfaden mit LOINC 70187-0 und dem Antwortcode LA18447-5 ab. Die Nictiz-Codes für die Blicklähmung nach links und rechts (32361000146105, 32371000146104) stammen aus der niederländischen Erweiterung und sind nicht aufgenommen.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 247010007 | Pupil finding | Nictiz: Kopfcode der Pupillenbefunde | nein |
| 301941003 | Normal size pupil | Nictiz: Pupillen SNOMED | nein |
| 271608006 | Pin point pupils | Nictiz: Pupillen SNOMED | nein |
| 37125009 | Dilated pupil | Nictiz: Pupillen SNOMED | nicht mehr, ersetzt durch 188557000 |
| 13353005 | Absent pupil reaction | Nictiz: Pupillen SNOMED | nein |
| 563001 | Nystagmus | Nictiz: Pupillen SNOMED | nein |
| 421356009 | Pupil round | CH EMS: IVR Eye Form | nein |
| 79017007 | Deformed pupil | CH EMS: IVR Eye Form | nein |
| 255507004 | Small | CH EMS: IVR Size | nein |
| 255509001 | Large | CH EMS: IVR Size | nein |
| 260376009 | Enlarged | CH EMS: IVR Size | nein |

## 7. Haut, Rekapillarisierung und Seite

Nicht aufgenommen ist 52611000146103 „rode verkleuring van huid“ (Rötung der Haut) aus der niederländischen Erweiterung.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 1237486008 | Pale discoloration of entire skin of body | Nictiz: Huidskleur SNOMED | nein |
| 248245006 | Clammy sweat | Nictiz: Huidskleur SNOMED | nein |
| 119419001 | Cyanosis of skin | Nictiz: Huidskleur SNOMED | nein |
| 267030001 | Yellow or jaundiced color | Nictiz: Huidskleur SNOMED | nein |
| 15527001 | Capillary filling | Nictiz: Kopfcode Rekapillarisierung | nein |
| 50427001 | Increased capillary filling time | Nictiz: Capillaire refill | nein |
| 45332005 | Normal capillary filling | Nictiz: Capillaire refill | nein |
| 272741003 | Laterality | Nictiz: Attribut Lateralität | nein |
| 7771000 | Left | Nictiz: LateraliteitCodelijst; CH EMS: IVR Laterality | nein |
| 24028007 | Right | Nictiz: LateraliteitCodelijst; CH EMS: IVR Laterality | nein |
| 51440002 | Right and left | Nictiz: LateraliteitCodelijst; CH EMS: IVR Laterality | nein |

## 8. Bewusstsein (AVPU und GCS)

Der Wert „A“ stimmt mit dem Leitfaden überein. Für „P“ verwendet Nictiz 22253000 „Pain“. Das ist der Befund Schmerz, nicht die Reaktion auf einen Schmerzreiz, und ist nicht übernommen. CH EMS kodiert AVPU mit eigenen Codes und verwendet für die GCS-Stufe „keine Reaktion“ 260389003 „No reaction“. Der Leitfaden bleibt für die GCS bei den LOINC-Antwortcodes.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 449159002 | AVPU - alert voice pain unresponsive scale | Nictiz: AVPU SNOMED | nein |
| 248234008 | Mentally alert | Nictiz: AVPU SNOMED | Bewusstseinslage (Präklinik) |
| 288599003 | Able to use verbal communication | Nictiz: AVPU SNOMED | nein |
| 422768004 | Unresponsive | Nictiz: AVPU SNOMED | nein |
| 260389003 | No reaction | CH EMS: IVR GCS | nein |

## 9. Atemweg und Atmung (Befunde)

Thema nur bei CH EMS. Die Präklinik des Leitfadens kodiert die Atmung mit der Werteliste „Atmung (Präklinik)“, vier Codes stimmen überein.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 23875004 | No pathologic diagnosis | CH EMS: IVR Findings Airway | nein |
| 263821009 | Obstructed | CH EMS: IVR Findings Airway | nein |
| 79688008 | Respiratory obstruction | CH EMS: IVR Diagnosis | Atmung (Präklinik) |
| 44416002 | Constriction of airway | CH EMS: IVR Respiration Observation | nein |
| 68052005 | Pulmonary aspiration | CH EMS: IVR Findings Airway | nein |
| 52765003 | Intubation | CH EMS: IVR Findings Airway, IVR Procedure Airway Type | nein |
| 48387007 | Incision of trachea | CH EMS: IVR Findings Airway | nein |
| 58596002 | Inspiratory stridor | CH EMS: IVR Findings Airway | nein |
| 301287002 | Expiratory stridor | CH EMS: IVR Findings Airway | nein |
| 1023001 | Apnea | CH EMS: IVR Respiration Observation | Atmung (Präklinik) |
| 267036007 | Dyspnea | CH EMS: IVR Diagnosis, IVR Respiration Observation, IVR Symptom | Atmung (Präklinik) |
| 86684002 | Slow respiration | CH EMS: IVR Respiration Observation | nein |
| 271823003 | Tachypnea | CH EMS: IVR Respiration Observation | nein |
| 23141003 | Gasping for breath | CH EMS: IVR Respiration Observation | nein |
| 3415004 | Cyanosis | CH EMS: IVR Respiration Observation | Atmung (Präklinik) |
| 221360009 | Spasticity | CH EMS: IVR Respiration Observation | nein |
| 58840004 | Decreased breath sounds | CH EMS: IVR Respiration Observation | nein |
| 65949001 | Increased breath sounds | CH EMS: IVR Respiration Observation | nein |
| 707765006 | On ventilator | CH EMS: IVR Ventilation | nein |

## 10. Maßnahmen (Vorlage für Priorität 2)

Die präklinischen Maßnahmen des DIVI-Notfalleinsatzprotokolls haben im Leitfaden bisher nur die Codes der Spezifikation, keine SNOMED-CT-Codes. Die Wertelisten „Handelingen“ von Nictiz sind eine Sammlung präklinischer Maßnahmen in SNOMED CT, CH EMS ergänzt Hilfsmittel zur Rettung, Wundversorgung, Lagerung und Maßnahmen vor Eintreffen. Sie dienen als Vorlage, wenn die Maßnahmen in Priorität 2 Zielcodes erhalten (DESIDERATA D-11).

Der Abgleich mit dem Leitfaden ergibt nur einen gemeinsamen Code: 170497006 „Isolation because of infection“ in der Werteliste zur Isolation der Notaufnahme. Alle übrigen Codes kommen im Leitfaden nicht vor.

Die Spalte „Entsprechung im Datensatz“ ist ein erster Vorschlag ohne fachliche Prüfung. Sie nennt die Werteliste des DIVI-Notfalleinsatzprotokolls und den Code. Bei CH EMS sind Tourniquet, Halskragen und Defibrillator als Gerät kodiert (physisches Objekt), bei Nictiz als Prozedur.

Nicht aufgenommen sind die Codes der niederländischen Erweiterung, zum Beispiel für das Pupillenreaktionsonderzoek, die Sauerstoffgabe über Non-Rebreather-Maske, die Beckenschlinge, die Wirbelsäulenimmobilisation und die Infusion mit Druckbeutel. Der Code 170499009 „contactisolatie“ ist in der internationalen Ausgabe nicht aktiv und ebenfalls nicht aufgenommen.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden | Entsprechung im Datensatz |
|---|---|---|---|---|
| 408867002 | Taking respiratory rate | Nictiz: Handelingen ademhaling en beademing SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 104847001 | Oxygen saturation measurement | Nictiz: Handelingen ademhaling en beademing SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 31542002 | Carbon dioxide content measurement | Nictiz: Handelingen ademhaling en beademing SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 37931006 | Auscultation | Nictiz: Handelingen ademhaling en beademing SNOMED | nein | – |
| 5880005 | Physical examination | Nictiz: Handelingen overig diagnostisch SNOMED | nein | – |
| 56342008 | Taking temperature to evaluate body temperature | Nictiz: Handelingen overig diagnostisch SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 36048009 | Glucose measurement | Nictiz: Handelingen overig diagnostisch SNOMED | nein | Blutzucker, im Leitfaden als Observation |
| 232664002 | Manual establishment of airway | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 01 mechanisches Freimachen |
| 232666000 | Jaw thrust | Nictiz: Handelingen luchtweg management SNOMED; CH EMS: IVR Procedure Airway Type | nein | Airway-Maßnahmen 2: 01 |
| 232665001 | Chin lift | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 01 |
| 10849003 | Removal of foreign body | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 01 (teilweise) |
| 84856008 | Oropharyngeal suctioning | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 02 Absaugen |
| 112798008 | Insertion of endotracheal tube | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 08, 09 Endotracheale Intubation |
| 173067007 | Cricothyroidotomy | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen: 07 Koniotomie/chir. Atemweg |
| 182705007 | Tension pneumothorax relief | Nictiz: Handelingen luchtweg management SNOMED | nein | Spezielle Maßnahmen: 11, weitere Maßnahmen: 06, 07 Entlastungspunktion |
| 87750000 | Insertion of nasogastric tube | Nictiz: Handelingen luchtweg management SNOMED | nein | Weitere Maßnahmen: 10 Magensonde |
| 427753009 | Insertion of esophageal tracheal double lumen supraglottic airway | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 07 Larynxtubus (ähnlich, zu prüfen) |
| 309812005 | Extubation of trachea | Nictiz: Handelingen luchtweg management SNOMED | nein | – |
| 7443007 | Insertion of oropharyngeal airway | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 05 Guedel-Tubus |
| 182692007 | Nasopharyngeal airway insertion | Nictiz: Handelingen luchtweg management SNOMED | nein | Airway-Maßnahmen 2: 04 Wendl-Tubus |
| 718447001 | Difficult intubation | Nictiz: Moeizame intubatie | nein | Airway-Maßnahmen: 06 Intubation erschwert |
| 11140008 | Respiratory assist, manual | Nictiz: Handelingen oxygenatie en ventilatie SNOMED | nein | Atemunterstützung: 03 manuelle Beatmung |
| 371907003 | Oxygen administration by nasal cannula | Nictiz: Handelingen oxygenatie en ventilatie SNOMED | nein | Atemunterstützung: 01 Sauerstoffgabe (teilweise) |
| 47545007 | Continuous positive airway pressure ventilation treatment | Nictiz: Handelingen oxygenatie en ventilatie SNOMED | nein | Atemunterstützung: 04 NIV (teilweise) |
| 1149092001 | Positive pressure ventilation | Nictiz: Handelingen oxygenatie en ventilatie SNOMED | nein | Atemunterstützung: 05 maschinelle invasive Beatmung (teilweise) |
| 83099006 | Manual external cardiac massage with closed chest | Nictiz: Handelingen circulatie SNOMED | nein | Reanimation (Feld zu prüfen) |
| 20655006 | Application of tourniquet | Nictiz: Handelingen circulatie SNOMED | nein | Spezielle Maßnahmen: 09 Tourniquet |
| 308842001 | Direct current defibrillation | Nictiz: Handelingen circulatie SNOMED | nein | Reanimation (Feld zu prüfen) |
| 250980009 | Cardioversion | Nictiz: Handelingen circulatie SNOMED | nein | Spezielle Maßnahmen: 07 Kardioversion |
| 128968000 | Vagal stimulation | Nictiz: Handelingen circulatie SNOMED | nein | – |
| 233181000 | Transthoracic cardiac pacing procedure | Nictiz: Handelingen circulatie SNOMED | nein | – (zu prüfen) |
| 371909000 | Magnet induced pacing | Nictiz: Handelingen circulatie SNOMED | nein | – |
| 51241000 | Control of hemorrhage | Nictiz: Handelingen circulatie SNOMED | nein | Spezielle Maßnahmen: 10 Hämostyptica (teilweise) |
| 392231009 | Intravenous cannulation | Nictiz: Handelingen circulatie SNOMED | nein | Zugang Art: 01 PVK |
| 430824005 | Intraosseous cannulation | Nictiz: Handelingen circulatie SNOMED | nein | Zugang Art: 03 intraossär |
| 429283006 | Mechanically assisted chest compression | Nictiz: Handelingen circulatie SNOMED | nein | Reanimationstechnik: 03 mechanisches Thoraxkompressionsgerät |
| 65653002 | Pulse taking | Nictiz: Handelingen circulatie SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 46973005 | Blood pressure taking | Nictiz: Handelingen circulatie SNOMED | nein | Vitalparameter, im Leitfaden als Observation |
| 268400002 | 12 lead ECG | Nictiz: Handelingen circulatie SNOMED | nein | EKG (Feld zu prüfen) |
| 49689007 | Application of cervical collar | Nictiz: Handelingen traumatologie SNOMED | nein | – (zu prüfen) |
| 710354007 | Rapid extrication | Nictiz: Handelingen traumatologie SNOMED | nein | – |
| 225358003 | Wound care | Nictiz: Handelingen traumatologie SNOMED | nein | – |
| 373675000 | Application of pressure bandage | Nictiz: Handelingen traumatologie SNOMED | nein | – |
| 430531002 | Tamponade of anterior nasal bleeding using nasal tampon | Nictiz: Handelingen traumatologie SNOMED | nein | – |
| 105382002 | Cooling the patient | Nictiz: Handelingen traumatologie SNOMED | nein | Spezielle Maßnahmen: 01, 02 Kühlung |
| 1290502005 | Vacuum mattress spinal immobilization | Nictiz: Handelingen traumatologie SNOMED | nein | – (zu prüfen) |
| 1290632006 | Immobilization of spine using scoop stretcher | Nictiz: Handelingen traumatologie SNOMED | nein | – (zu prüfen) |
| 1290630003 | Immobilization of spine using spine board | Nictiz: Handelingen traumatologie SNOMED | nein | – (zu prüfen) |
| 238248005 | Umbilical cord clamping | Nictiz: Handelingen Obstetrie SNOMED | nein | Spezielle Maßnahmen: 05 Neugeborenenversorgung (teilweise) |
| 410021007 | Urethral catheterization | Nictiz: Handelingen Obstetrie SNOMED | nein | Weitere Maßnahmen: 11 Blasenkatheter |
| 236995009 | Uterine massage | Nictiz: Handelingen Obstetrie SNOMED | nein | – |
| 1303237005 | Milking of umbilical cord | Nictiz: Handelingen Obstetrie SNOMED | nein | – |
| 236973005 | Delivery procedure | Nictiz: Handelingen Obstetrie SNOMED | nein | Spezielle Maßnahmen: 04 Entbindung |
| 409524006 | Airborne precautions | Nictiz: Handelingen Isolatie SNOMED | nein | Weitere Maßnahmen: 12 besondere Hygienemaßnahmen (teilweise) |
| 409525007 | Respiratory secretion precautions | Nictiz: Handelingen Isolatie SNOMED | nein | Weitere Maßnahmen: 12 (teilweise) |
| 170497006 | Isolation because of infection | Nictiz: Handelingen Isolatie SNOMED | Isolation (Notaufnahme) | Weitere Maßnahmen: 12 (teilweise) |
| 711410007 | Signs of return of spontaneous circulation | Nictiz: Return Of Spontaneous Circulation | nein | Reanimation, Ergebnis (Feld zu prüfen) |
| 230040009 | Airway suction technique | CH EMS: IVR Procedure Airway Type | nein | Airway-Maßnahmen 2: 02 Absaugen |
| 710971000 | Maintaining clear airway | CH EMS: IVR Procedure Airway Type | nein | Airway-Maßnahmen 2: 01 |
| 706177004 | Inhalation therapy device | CH EMS: IVR Procedure Airway Type | nein | – (Inhalationsgerät) |
| 373784005 | Dispensing medication | CH EMS: IVR Pretreatment Type | nein | Vorbehandlung (Feld zu prüfen) |
| 386308007 | First aid | CH EMS: IVR Pretreatment Type | nein | Ersthelfermaßnahmen (Feld zu prüfen) |
| 266700009 | Assisted breathing | CH EMS: IVR Pretreatment Type | nein | Atemunterstützung (teilweise) |
| 89666000 | Cardiopulmonary resuscitation | CH EMS: IVR Pretreatment Type | nein | Reanimation (Feld zu prüfen) |
| 19257004 | Defibrillator | CH EMS: IVR Pretreatment Type | nein | Reanimationstechnik: 01 public access AED (Gerät) |
| 223366009 | Healthcare professional | CH EMS: IVR Pretreatment | nein | – |
| 156009 | Spine board | CH EMS: IVR Recovery Aid | nein | – (zu prüfen) |
| 63562005 | Cervical collar | CH EMS: IVR Recovery Aid | nein | – (zu prüfen) |
| 89149003 | Stretcher | CH EMS: IVR Recovery Aid | nein | – |
| 257389003 | Lap belt | CH EMS: IVR Recovery Aid | nein | – (zu prüfen) |
| 386028003 | Surgical patch | CH EMS: IVR Wound Treatment | nein | – |
| 9458007 | Elastic bandage | CH EMS: IVR Wound Treatment | nein | – |
| 38141007 | Tourniquet | CH EMS: IVR Wound Treatment | nein | Spezielle Maßnahmen: 09 Tourniquet (Gerät) |
| 423212001 | Trendelenburg positioning | CH EMS: IVR Transport Bedding | nein | – |

**Zeitpunkte des Einsatzes.** Nictiz kodiert die Zeitstempel des Einsatzes (Auftrag durch die Leitstelle, Ankunft am Patienten, Abfahrt, Ankunft am Ziel, Freimeldung) mit Konzepten der niederländischen Erweiterung. CH EMS führt dafür ein eigenes Codesystem. Keines davon ist aufgenommen. Für die Zeiten des DIVI-Notfalleinsatzprotokolls bleibt es bei der Lösung des Leitfadens.

## 11. Einsatzort

Thema nur bei CH EMS. Die Werteliste „Aufenthaltsorte“ der Notaufnahme beschreibt Orte in der Klinik und ist etwas anderes. Ob das DIVI-Notfalleinsatzprotokoll eine Art des Einsatzorts kennt, ist zu prüfen.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 257564005 | Apartment | CH EMS: IVR Location Type | nein |
| 257688003 | Residential home | CH EMS: IVR Location Type | nein |
| 285141008 | Work environment | CH EMS: IVR Location Type | nein |
| 257704009 | Sports ground | CH EMS: IVR Location Type | nein |
| 257710009 | Street | CH EMS: IVR Location Type | nein |
| 257674002 | Public building | CH EMS: IVR Location Type | nein |
| 257603009 | Educational establishment | CH EMS: IVR Location Type | nein |
| 83891005 | Solo practice private office | CH EMS: IVR Location Type | nein |
| 22232009 | Hospital | CH EMS: IVR Location Type | nein |
| 274409007 | Special care unit | CH EMS: IVR Location Type | nein |

## 12. Rettungsmittel

Thema nur bei CH EMS. Die Notaufnahme kodiert das Transportmittel mit einer eigenen Werteliste, zwei Codes stimmen überein.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 83887000 | Rescue vehicle | CH EMS: IVR Ambulance Type | nein |
| 465341007 | Automobile ambulance | CH EMS: IVR Ambulance Type | nein |
| 55121009 | Light land transport vehicle | CH EMS: IVR Ambulance Type | nein |
| 469233002 | Helicopter ambulance | CH EMS: IVR Ambulance Type | nein |
| 73957001 | Air transport ambulance | CH EMS: IVR Ambulance Type | Transportmittel (Notaufnahme) |

## 13. Personal, Qualifikation und Rollen

Thema nur bei CH EMS: Ausbildung des Personals, Rollen im Team, wer vorbehandelt hat und wer die Identität angegeben hat.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 397897005 | Paramedic | CH EMS: IVR Formation | nein |
| 159738005 | Ambulanceman | CH EMS: IVR Formation | nein |
| 309294001 | Emergency department physician | CH EMS: IVR Formation | nein |
| 309343006 | Physician | CH EMS: IVR Team Role | Aufenthalt (Notaufnahme) |
| 309445003 | Anesthetic nurse | CH EMS: IVR Formation | nein |
| 106292003 | Professional nurse | CH EMS: IVR Formation, IVR Team Role | nein |
| 224535009 | Registered nurse | CH EMS: IVR Formation | nein |
| 309453006 | Registered midwife | CH EMS: IVR Formation, IVR Team Role | nein |
| 28411006 | Neonatologist | CH EMS: IVR Team Role | nein |
| 224549000 | Neonatal nurse | CH EMS: IVR Team Role | nein |
| 308040008 | Pilot - aircraft | CH EMS: IVR Team Role | nein |
| 133932002 | Caregiver | CH EMS: IVR Team Role | nein |
| 62247001 | Family medicine specialist | CH EMS: IVR Team Role | nein |
| 223366009 | Healthcare professional | CH EMS: IVR Pretreatment | nein |
| 409971007 | Emergency medical services | CH EMS: IVR Owner | nein |
| 116154003 | Patient | CH EMS: IVR Owner, IVR Identification Source, IVR Offender | nein |
| 125677006 | Relative | CH EMS: IVR Identification Source, IVR Offender | nein |
| 14406004 | Policeman | CH EMS: IVR Identification Source | nein |

## 14. Leitsymptome

Thema nur bei CH EMS. Mehrere Symptome kommen im Leitfaden bereits bei den neurologischen Auffälligkeiten, der Atmung oder dem psychischen Zustand der Präklinik vor.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 24199005 | Feeling agitated | CH EMS: IVR Symptom | psychischer Zustand (Präklinik) |
| 267036007 | Dyspnea | CH EMS: IVR Diagnosis, IVR Respiration Observation, IVR Symptom | Atmung (Präklinik) |
| 418107008 | Unconscious | CH EMS: IVR Symptom | Bewusstseinslage (Präklinik) |
| 131148009 | Bleeding | CH EMS: IVR Symptom | nein |
| 62315008 | Diarrhea | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 422400008 | Vomiting | CH EMS: IVR Symptom | nein |
| 386661006 | Fever | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 3424008 | Tachycardia | CH EMS: IVR Pulse Result, IVR Symptom | nein |
| 418363000 | Itching of skin | CH EMS: IVR Symptom | nein |
| 91175000 | Seizure | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 44695005 | Paralysis | CH EMS: IVR Symptom | nein |
| 80313002 | Palpitations | CH EMS: IVR Symptom | nein |
| 21522001 | Abdominal pain | CH EMS: IVR Symptom | nein |
| 29857009 | Chest pain | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 162397003 | Pain in throat | CH EMS: IVR Symptom | nein |
| 25064002 | Headache | CH EMS: IVR Symptom | neurologische Auffälligkeiten (Präklinik) |
| 301354004 | Pain of ear | CH EMS: IVR Symptom | nein |
| 161891005 | Backache | CH EMS: IVR Diagnosis, IVR Symptom | nein |
| 27355003 | Toothache | CH EMS: IVR Symptom | nein |
| 399153001 | Vertigo | CH EMS: IVR Symptom | nein |
| 271594007 | Syncope | CH EMS: IVR Diagnosis, IVR Symptom | ConceptMap Verdachtsdiagnosen |
| 247412007 | Labor pain | CH EMS: IVR Symptom | nein |
| 422587007 | Nausea | CH EMS: IVR Symptom | nein |
| 22253000 | Pain | CH EMS: IVR Symptom | nein |

## 15. Todesart

Thema nur bei CH EMS. Das DIVI-Notfalleinsatzprotokoll kennt die Todesart mit den Werten „natürlich“, „unklar“ und „nicht natürlich“ (Codesystem `aktin-cs-natuerlich-unklar-nicht-natuerlich`), bisher ohne SNOMED CT. 38605008 und 87309006 passen zu „natürlich“ und „unklar“. 418309003 „Suspicious death“ ist nicht dasselbe wie „nicht natürlich“.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 38605008 | Natural death | CH EMS: IVR Death Manner | nein |
| 87309006 | Death of unknown cause | CH EMS: IVR Death Manner | nein |
| 418309003 | Suspicious death | CH EMS: IVR Death Manner | nein |
| 419620001 | Death | CH EMS: IVR Diagnosis | nein |

## 16. Sichtungskategorie und Verlauf

Thema nur bei CH EMS: Sichtungsfarben für die Priorität der Aufnahme und der Verlauf des Zustands während des Einsatzes.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 371240000 | Red color | CH EMS: IVR Hospital Priority | nein |
| 371244009 | Yellow color | CH EMS: IVR Hospital Priority | nein |
| 371246006 | Green color | CH EMS: IVR Hospital Priority | nein |
| 385425000 | Improved | CH EMS: IVR Result | nein |
| 260388006 | No status change | CH EMS: IVR Result | nein |
| 231877006 | Worse | CH EMS: IVR Result | nein |

## 17. Gewalt gegen Einsatzkräfte

Thema nur bei CH EMS. Das Einsatzprotokoll des IVR erfasst, ob und in welcher Form Gewalt gegen die Einsatzkräfte ausgeübt wurde, von wem und mit welcher Folge.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 284616006 | Verbally threatening behavior | CH EMS: IVR Violence Form | nein |
| 12405001 | Spitting | CH EMS: IVR Violence Form | nein |
| 248109002 | Sexual offending behavior | CH EMS: IVR Violence Form | nein |
| 52684005 | Assault | CH EMS: IVR Event, IVR Violence Result | nein |
| 260413007 | None | CH EMS: IVR Pretreatment Type, IVR Violence Form, IVR Violence Result | Transportmittel (Notaufnahme) |

Als Täter nennt CH EMS den Patienten (116154003) und Angehörige (125677006), siehe Abschnitt 13.

## 18. Infektionsschutz des Personals

Thema nur bei CH EMS. Der Leitfaden kennt besondere Hygienemaßnahmen (DIVI, weitere Maßnahmen 12) und die Isolation in der Notaufnahme, aber keine Angabe zur Schutzausrüstung des Personals.

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 409528009 | Surgical face mask | CH EMS: IVR Infection Transport Precaution Personnel | nein |
| 469008007 | Airway protection face mask | CH EMS: IVR Infection Transport Precaution Personnel | nein |
| 38126007 | Protective glasses | CH EMS: IVR Infection Transport Precaution Personnel | nein |
| 52291003 | Glove | CH EMS: IVR Infection Transport Precaution Personnel | nein |

## 19. Allgemeine Antwortcodes

| SNOMED CT | Bezeichnung (international) | Herkunft | Im Leitfaden |
|---|---|---|---|
| 373066001 | Yes | CH EMS: IVR Urgency Adequate, IVR Yes/No/Unknown | Ja/Nein/Unbekannt (Notaufnahme) |
| 373067005 | No | CH EMS: IVR Urgency Adequate, IVR Yes/No/Unknown | Ja/Nein/Unbekannt (Notaufnahme) |
| 261665006 | Unknown | CH EMS: IVR Event, IVR Yes/No/Unknown | Ja/Nein/Unbekannt (Notaufnahme) |

