// Präklinik. Zuordnung der Verdachtsdiagnosen nach SNOMED CT, unter fachlichem Review. Die Transformation wendet sie nicht an.
// Zielcodes und Anzeigenamen geprüft gegen die internationale Ausgabe von SNOMED CT (Stand 2026-12-01, Ergänzungen vom 18.12.2026).
Instance: aktin-cm-prae-verdachtsdiagnosen
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Verdachtsdiagnosen (DIVI/MIND 7.1) nach SNOMED CT"
Description: "Ordnet die Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), Konzepten aus SNOMED CT zu. Die Zuordnung ist unter fachlichem Review. Die Transformation wendet sie noch nicht an. Von 146 Codes haben 142 mindestens ein Ziel. Sammelcodes sind dem nächsten Oberbegriff zugeordnet (wider). Codes, die mehrere Diagnosen zusammenfassen, tragen je Teil ein Ziel (narrower). Die 44 Codes für die Schwere einer Verletzung je Körperregion sind der Region zugeordnet (wider). Die Region steht in der Beschreibung des Konzepts im ART-DECOR-Datensatz. Den Schweregrad dieser Codes ordnet die eigene ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad dem Element Condition.severity zu."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-verdachtsdiagnosen"
* version = "2.0.0"
* name = "AKTIN_CM_prae_verdachtsdiagnosen"
* title = "ConceptMap Präklinik: Verdachtsdiagnosen (DIVI/MIND 7.1) nach SNOMED CT"
* status = #draft
* experimental = false
* date = "2026-12-18"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), Konzepten aus SNOMED CT zu. Die Zuordnung ist unter fachlichem Review. Die Transformation wendet sie noch nicht an. Von 146 Codes haben 142 mindestens ein Ziel. Sammelcodes sind dem nächsten Oberbegriff zugeordnet (wider). Codes, die mehrere Diagnosen zusammenfassen, tragen je Teil ein Ziel (narrower). Die 44 Codes für die Schwere einer Verletzung je Körperregion sind der Region zugeordnet (wider). Die Region steht in der Beschreibung des Konzepts im ART-DECOR-Datensatz. Den Schweregrad dieser Codes ordnet die eigene ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad dem Element Condition.severity zu."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #1100
    * display = "Hirninfarkt, TIA, intrakranielle Blutung (1101 bis 1104)"
    * target[0]
      * code = #62914000
      * display = "Cerebrovascular disease"
      * equivalence = #wider
      * comment = "Gruppencode für 1101 bis 1104."
  * element[+]
    * code = #1101
    * display = "TIA"
    * target[0]
      * code = #266257000
      * display = "Transient cerebral ischemia"
      * equivalence = #equivalent
  * element[+]
    * code = #1102
    * display = "Hirninfarkt"
    * target[0]
      * code = #432504007
      * display = "Cerebral infarction"
      * equivalence = #equivalent
  * element[+]
    * code = #1103
    * display = "ICB (klin. Diagn.)"
    * target[0]
      * code = #274100004
      * display = "Cerebral hemorrhage"
      * equivalence = #equivalent
  * element[+]
    * code = #1104
    * display = "SAB (klin. Diagn.)"
    * target[0]
      * code = #21454007
      * display = "Subarachnoid hemorrhage"
      * equivalence = #equivalent
  * element[+]
    * code = #1105
    * display = "Krampfanfall"
    * target[0]
      * code = #91175000
      * display = "Seizure"
      * equivalence = #equivalent
  * element[+]
    * code = #1106
    * display = "Fieberkrampf"
    * target[0]
      * code = #41497008
      * display = "Febrile convulsion"
      * equivalence = #equivalent
  * element[+]
    * code = #1107
    * display = "Status Epilepticus"
    * target[0]
      * code = #230456007
      * display = "Status epilepticus"
      * equivalence = #equivalent
  * element[+]
    * code = #1108
    * display = "Meningitis - Encephalitis"
    * target[0]
      * code = #128117002
      * display = "Infectious disease of central nervous system"
      * equivalence = #wider
      * comment = "Meningitis und Enzephalitis haben kein gemeinsames Konzept unterhalb der Infektionen des zentralen Nervensystems."
  * element[+]
    * code = #1198
    * display = "sonstige Erkrankung ZNS"
    * target[0]
      * code = #23853001
      * display = "Disorder of the central nervous system"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1201
    * display = "ACS"
    * target[0]
      * code = #394659003
      * display = "Acute coronary syndrome"
      * equivalence = #equivalent
  * element[+]
    * code = #1202
    * display = "STEMI VW"
    * target[0]
      * code = #703164000
      * display = "Acute anterior ST segment elevation myocardial infarction"
      * equivalence = #equivalent
  * element[+]
    * code = #1203
    * display = "STEMI HW"
    * target[0]
      * code = #703213009
      * display = "Acute ST segment elevation myocardial infarction of inferior wall"
      * equivalence = #inexact
      * comment = "„Hinterwand“ ist als inferiore Wand gelesen. Ob die Spezifikation die posteriore Wand einschließt, ist zu klären."
  * element[+]
    * code = #1204
    * display = "Thoraxschmerz unklarer Genese"
    * target[0]
      * code = #29857009
      * display = "Chest pain"
      * equivalence = #wider
      * comment = "„Unklarer Genese“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1205
    * display = "Kardiogener Schock"
    * target[0]
      * code = #89138009
      * display = "Cardiogenic shock"
      * equivalence = #equivalent
  * element[+]
    * code = #1206
    * display = "tachykarde Rhythmusstörung"
    * target[0]
      * code = #6285003
      * display = "Tachyarrhythmia"
      * equivalence = #equivalent
  * element[+]
    * code = #1207
    * display = "bradykarde Rhythmusstörung"
    * target[0]
      * code = #421869004
      * display = "Bradyarrhythmia"
      * equivalence = #equivalent
  * element[+]
    * code = #1208
    * display = "PM-Fehlfunktion"
    * target[0]
      * code = #432355004
      * display = "Malfunction of cardiac pacemaker"
      * equivalence = #equivalent
  * element[+]
    * code = #1209
    * display = "ICD-Fehlfunktion"
    * target[0]
      * code = #12245011000119100
      * display = "Malfunction of automatic implantable cardioverter defibrillator"
      * equivalence = #equivalent
  * element[+]
    * code = #1210
    * display = "Lungenembolie"
    * target[0]
      * code = #59282003
      * display = "Pulmonary embolism"
      * equivalence = #equivalent
  * element[+]
    * code = #1211
    * display = "Herzinsuffizienz"
    * target[0]
      * code = #84114007
      * display = "Heart failure"
      * equivalence = #equivalent
  * element[+]
    * code = #1212
    * display = "Lungenödem"
    * target[0]
      * code = #19242006
      * display = "Pulmonary edema"
      * equivalence = #equivalent
  * element[+]
    * code = #1213
    * display = "hypertensive Entgleisung"
    * target[0]
      * code = #443482000
      * display = "Hypertensive urgency"
      * equivalence = #inexact
      * comment = "„Hypertensive Entgleisung“ ist als hypertensive Krise ohne Organschaden gelesen."
  * element[+]
    * code = #1214
    * display = "hypertensiver Notfall"
    * target[0]
      * code = #132721000119104
      * display = "Hypertensive emergency"
      * equivalence = #equivalent
  * element[+]
    * code = #1215
    * display = "Aortenaneurysma/-dissektion"
    * target[0]
      * code = #67362008
      * display = "Aortic aneurysm"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #308546005
      * display = "Dissection of aorta"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1216
    * display = "Hypotonie"
    * target[0]
      * code = #45007003
      * display = "Low blood pressure"
      * equivalence = #equivalent
  * element[+]
    * code = #1217
    * display = "orthostatische Fehlregulation"
    * target[0]
      * code = #28651003
      * display = "Orthostatic hypotension"
      * equivalence = #inexact
      * comment = "Die orthostatische Fehlregulation ist als orthostatische Hypotonie gelesen."
  * element[+]
    * code = #1218
    * display = "Synkope"
    * target[0]
      * code = #271594007
      * display = "Syncope"
      * equivalence = #equivalent
  * element[+]
    * code = #1219
    * display = "Thrombose/arterieller Verschluss"
    * target[0]
      * code = #128053003
      * display = "Deep venous thrombosis"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab. Die Thrombose ist als tiefe Venenthrombose gelesen."
    * target[+]
      * code = #2929001
      * display = "Occlusion of artery"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1220
    * display = "Herz-Kreislauf-Stillstand"
    * target[0]
      * code = #410429000
      * display = "Cardiac arrest"
      * equivalence = #equivalent
  * element[+]
    * code = #1221
    * display = "hämorrhagischer Schock"
    * target[0]
      * code = #355001
      * display = "Hemorrhagic shock"
      * equivalence = #equivalent
  * element[+]
    * code = #1298
    * display = "sonstige Erkrankung Herz-Kreislauf"
    * target[0]
      * code = #49601007
      * display = "Disorder of cardiovascular system"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1301
    * display = "Asthma (Anfall)"
    * target[0]
      * code = #281239006
      * display = "Acute asthma"
      * equivalence = #equivalent
  * element[+]
    * code = #1302
    * display = "Status Asthmaticus"
    * target[0]
      * code = #733858005
      * display = "Acute severe refractory exacerbation of asthma"
      * equivalence = #equivalent
      * comment = "Synonym des Ziels: Status asthmaticus."
  * element[+]
    * code = #1303
    * display = "exacerbierte COPD"
    * target[0]
      * code = #195951007
      * display = "Acute exacerbation of chronic obstructive pulmonary disease"
      * equivalence = #equivalent
  * element[+]
    * code = #1304
    * display = "Aspiration"
    * target[0]
      * code = #413585005
      * display = "Aspiration into respiratory tract"
      * equivalence = #equivalent
  * element[+]
    * code = #1305
    * display = "Pneumonie/Bronchitis"
    * target[0]
      * code = #50417007
      * display = "Lower respiratory tract infection"
      * equivalence = #wider
      * comment = "Pneumonie und Bronchitis sind unter der Infektion der unteren Atemwege zusammengefasst. Eine nicht infektiöse Bronchitis ist damit nicht gedeckt."
  * element[+]
    * code = #1306
    * display = "Epiglottitis"
    * target[0]
      * code = #80384002
      * display = "Epiglottitis"
      * equivalence = #equivalent
  * element[+]
    * code = #1307
    * display = "Pseudokrupp"
    * target[0]
      * code = #71186008
      * display = "Croup"
      * equivalence = #equivalent
  * element[+]
    * code = #1308
    * display = "anderer respiratorischer Infekt"
    * target[0]
      * code = #275498002
      * display = "Respiratory tract infection"
      * equivalence = #wider
      * comment = "„Anderer“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1309
    * display = "Hyperventilationssyndrom"
    * target[0]
      * code = #191956005
      * display = "Psychogenic hyperventilation"
      * equivalence = #equivalent
      * comment = "Synonym des Ziels: Hyperventilation syndrome."
  * element[+]
    * code = #1310
    * display = "Spontanpneumothorax"
    * target[0]
      * code = #80423007
      * display = "Spontaneous pneumothorax"
      * equivalence = #equivalent
  * element[+]
    * code = #1311
    * display = "Hämoptysis"
    * target[0]
      * code = #66857006
      * display = "Hemoptysis"
      * equivalence = #equivalent
  * element[+]
    * code = #1312
    * display = "Dyspnoe unklarer Ursache"
    * target[0]
      * code = #267036007
      * display = "Dyspnea"
      * equivalence = #wider
      * comment = "„Unklarer Ursache“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1398
    * display = "sonstige Erkrankung Atmung"
    * target[0]
      * code = #50043002
      * display = "Disorder of respiratory system"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1401
    * display = "akutes Abdomen"
    * target[0]
      * code = #9209005
      * display = "Acute abdomen"
      * equivalence = #equivalent
  * element[+]
    * code = #1402
    * display = "obere GI Blutung"
    * target[0]
      * code = #37372002
      * display = "Upper gastrointestinal bleeding"
      * equivalence = #equivalent
  * element[+]
    * code = #1403
    * display = "untere GI Blutung"
    * target[0]
      * code = #87763006
      * display = "Lower gastrointestinal hemorrhage"
      * equivalence = #equivalent
  * element[+]
    * code = #1404
    * display = "Kolik (Galle, Niere,...)"
    * target[0]
      * code = #9991008
      * display = "Abdominal colic"
      * equivalence = #inexact
      * comment = "Die Nierenkolik ist streng genommen keine abdominelle Kolik."
  * element[+]
    * code = #1405
    * display = "(Infektiöse) Gastroenteritis"
    * target[0]
      * code = #25374005
      * display = "Gastroenteritis"
      * equivalence = #equivalent
      * comment = "Das Ziel schließt die nicht infektiöse Gastroenteritis ein, wie die Klammer der Spezifikation."
  * element[+]
    * code = #1406
    * display = "Mesenterialinfarkt"
    * target[0]
      * code = #3558002
      * display = "Mesenteric infarction"
      * equivalence = #equivalent
  * element[+]
    * code = #1498
    * display = "sonstige Erkrankung Abdomen"
    * target[0]
      * code = #118948005
      * display = "Disorder of abdomen"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1501
    * display = "Depression, Angst"
    * target[0]
      * code = #35489007
      * display = "Depressive disorder"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #197480006
      * display = "Anxiety disorder"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1502
    * display = "Manie, Psychose"
    * target[0]
      * code = #231494001
      * display = "Mania"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #69322001
      * display = "Psychotic disorder"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1503
    * display = "Entzugssymptomatik, Delir"
    * target[0]
      * code = #2776000
      * display = "Delirium"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab. Für die Entzugssymptomatik ohne Substanzangabe ist kein Ziel gewählt."
  * element[+]
    * code = #1504
    * display = "Suizidalität"
    * target[0]
      * code = #267073005
      * display = "Suicidal"
      * equivalence = #equivalent
  * element[+]
    * code = #1505
    * display = "psychosoziale Krise"
    * target[0]
      * equivalence = #unmatched
      * comment = "Für die psychosoziale Krise ist in SNOMED CT kein passendes Konzept gefunden."
  * element[+]
    * code = #1598
    * display = "sonstige Erkrankung Psychiatrie"
    * target[0]
      * code = #74732009
      * display = "Mental disorder"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1601
    * display = "Hypoglykämie"
    * target[0]
      * code = #302866003
      * display = "Hypoglycemia"
      * equivalence = #equivalent
  * element[+]
    * code = #1602
    * display = "Hyperglykämie"
    * target[0]
      * code = #80394007
      * display = "Hyperglycemia"
      * equivalence = #equivalent
  * element[+]
    * code = #1603
    * display = "Urämie/ANV"
    * target[0]
      * code = #44730006
      * display = "Uremia"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #14669001
      * display = "Acute kidney injury"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1604
    * display = "Exsikkose"
    * target[0]
      * code = #34095006
      * display = "Dehydration"
      * equivalence = #equivalent
  * element[+]
    * code = #1605
    * display = "Elektrolytstörungen"
    * target[0]
      * code = #237840007
      * display = "Disorder of electrolytes"
      * equivalence = #equivalent
  * element[+]
    * code = #1698
    * display = "sonstige Erkrankung Stoffwechsel"
    * target[0]
      * code = #75934005
      * display = "Metabolic disease"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1701
    * display = "Schwangerschaft > 35. SSW (zur Entbindung in die Klinik)"
    * target[0]
      * code = #77386006
      * display = "Pregnancy"
      * equivalence = #wider
      * comment = "Schwangerschaftswoche und Anlass des Transports sind im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1702
    * display = "Schwangerschaftskomplikation (z. B. Eklampsie)"
    * target[0]
      * code = #15938005
      * display = "Eclampsia"
      * equivalence = #narrower
      * comment = "Das Ziel ist nur das Beispiel der Spezifikation. Ein allgemeines Konzept für die Schwangerschaftskomplikation ist nicht gewählt."
  * element[+]
    * code = #1703
    * display = "Präklinische Geburt"
    * target[0]
      * code = #169818001
      * display = "Born before arrival"
      * equivalence = #inexact
      * comment = "Das Ziel beschreibt die Geburt vor Ankunft in der Klinik als Situation."
  * element[+]
    * code = #1704
    * display = "Extrauterine Gravidität"
    * target[0]
      * code = #34801009
      * display = "Ectopic pregnancy"
      * equivalence = #equivalent
  * element[+]
    * code = #1705
    * display = "vaginale Blutung"
    * target[0]
      * code = #289530006
      * display = "Vaginal bleeding"
      * equivalence = #equivalent
  * element[+]
    * code = #1798
    * display = "sonstige Erkrankung Gynäkologie"
    * target[0]
      * code = #310789003
      * display = "Disorder of female genital system"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1801
    * display = "Anaphylaxie Grad 1/2"
    * target[0]
      * code = #39579001
      * display = "Anaphylaxis"
      * equivalence = #wider
      * comment = "Der Schweregrad ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1802
    * display = "Anaphylaxie Grad 3/4"
    * target[0]
      * code = #39579001
      * display = "Anaphylaxis"
      * equivalence = #wider
      * comment = "Der Schweregrad ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1803
    * display = "Intoxikation Alkohol"
    * target[0]
      * code = #25702006
      * display = "Alcohol intoxication"
      * equivalence = #equivalent
  * element[+]
    * code = #1804
    * display = "Intoxikation Drogen"
    * target[0]
      * code = #772808000
      * display = "Intoxication caused by recreational drug misuse"
      * equivalence = #inexact
      * comment = "„Drogen“ ist als missbräuchlich verwendete Substanz gelesen."
  * element[+]
    * code = #1805
    * display = "Intoxikation Medikamente"
    * target[0]
      * code = #7895008
      * display = "Poisoning by drug AND/OR medicinal substance"
      * equivalence = #equivalent
  * element[+]
    * code = #1806
    * display = "sonstige Intoxikation"
    * target[0]
      * code = #75478009
      * display = "Poisoning"
      * equivalence = #wider
      * comment = "„Sonstige“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1807
    * display = "akzidentelle Intoxikation"
    * target[0]
      * code = #72431002
      * display = "Accidental poisoning"
      * equivalence = #equivalent
  * element[+]
    * code = #1808
    * display = "Sepsis/sept. Schock"
    * target[0]
      * code = #91302008
      * display = "Sepsis"
      * equivalence = #equivalent
      * comment = "Der septische Schock (76571007) ist in SNOMED CT ein Unterbegriff der Sepsis."
  * element[+]
    * code = #1809
    * display = "Hochkontagiöse Erreger (SARS, HKLE,...)"
    * target[0]
      * equivalence = #unmatched
      * comment = "Für den Verdacht auf hochkontagiöse Erreger ohne Angabe des Erregers ist kein passendes Konzept gefunden."
  * element[+]
    * code = #1810
    * display = "sonstige Infektionserkrankungen"
    * target[0]
      * code = #40733004
      * display = "Infectious disease"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1811
    * display = "Hitzeerschöpfung, Hitzschlag"
    * target[0]
      * code = #95868006
      * display = "Heat exhaustion"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #52072009
      * display = "Heat stroke"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1812
    * display = "Unterkühlung/Erfrierung"
    * target[0]
      * code = #386689009
      * display = "Hypothermia"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
    * target[+]
      * code = #370977006
      * display = "Frostbite"
      * equivalence = #narrower
      * comment = "Der Code der Spezifikation fasst mehrere Diagnosen zusammen. Jedes Ziel deckt nur einen Teil ab."
  * element[+]
    * code = #1813
    * display = "SIDS"
    * target[0]
      * code = #51178009
      * display = "Sudden infant death syndrome"
      * equivalence = #equivalent
  * element[+]
    * code = #1814
    * display = "akute Lumbago"
    * target[0]
      * code = #278862001
      * display = "Acute low back pain"
      * equivalence = #equivalent
  * element[+]
    * code = #1815
    * display = "Palliative Situation"
    * target[0]
      * equivalence = #unmatched
      * comment = "Die palliative Situation ist keine Diagnose. Kein Ziel."
  * element[+]
    * code = #1816
    * display = "medizinische Behandlungskomplikation"
    * target[0]
      * code = #35688006
      * display = "Complication of medical care"
      * equivalence = #equivalent
  * element[+]
    * code = #1817
    * display = "Epistaxis/HNO-Erkrankung"
    * target[0]
      * code = #232208008
      * display = "Ear, nose and throat disorder"
      * equivalence = #wider
      * comment = "Die Epistaxis ist unter den Erkrankungen von Hals, Nase und Ohren eingeschlossen."
  * element[+]
    * code = #1818
    * display = "urologische Erkrankung"
    * target[0]
      * code = #128606002
      * display = "Disorder of urinary system"
      * equivalence = #inexact
      * comment = "Das Fachgebiet Urologie umfasst auch die männlichen Geschlechtsorgane. Das Ziel deckt nur die Harnorgane ab."
  * element[+]
    * code = #1819
    * display = "Augenerkrankung"
    * target[0]
      * code = #371405004
      * display = "Disorder of eye"
      * equivalence = #equivalent
  * element[+]
    * code = #1820
    * display = "sonstiger akuter Schmerzzustand"
    * target[0]
      * code = #274663001
      * display = "Acute pain"
      * equivalence = #wider
      * comment = "„Sonstiger“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1821
    * display = "Schock unklarer Genese"
    * target[0]
      * code = #27942005
      * display = "Shock"
      * equivalence = #wider
      * comment = "„Unklarer Genese“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #1822
    * display = "Erysipel"
    * target[0]
      * code = #44653001
      * display = "Erysipelas"
      * equivalence = #equivalent
  * element[+]
    * code = #1898
    * display = "sonstige Erkrankung"
    * target[0]
      * code = #64572001
      * display = "Disease"
      * equivalence = #wider
      * comment = "Sammelcode der Spezifikation. Das Ziel ist der nächste gemeinsame Oberbegriff."
  * element[+]
    * code = #1899
    * display = "führendes soziales Problem"
    * target[0]
      * code = #56098000
      * display = "Social problem not due to a mental disorder"
      * equivalence = #inexact
      * comment = "„Führend“ ist im Ziel nicht ausgedrückt."
  * element[+]
    * code = #9999
    * display = "keine Erkrankung/Verletzung feststellbar"
    * target[0]
      * code = #281900007
      * display = "No abnormality detected"
      * equivalence = #inexact
      * comment = "Das Ziel ist ein Befund ohne Bezug auf Erkrankung oder Verletzung."
  * element[+]
    * code = #2001
    * display = "SHT: leicht"
    * target[0]
      * code = #127295002
      * display = "Traumatic brain injury"
      * equivalence = #wider
      * comment = "Region „SHT“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2002
    * display = "SHT: mittel"
    * target[0]
      * code = #127295002
      * display = "Traumatic brain injury"
      * equivalence = #wider
      * comment = "Region „SHT“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2003
    * display = "SHT: schwer"
    * target[0]
      * code = #127295002
      * display = "Traumatic brain injury"
      * equivalence = #wider
      * comment = "Region „SHT“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2004
    * display = "SHT: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #127295002
      * display = "Traumatic brain injury"
      * equivalence = #wider
      * comment = "Region „SHT“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2101
    * display = "Trauma Gesicht/Kopf/Hals: leicht"
    * target[0]
      * code = #897601009
      * display = "Injury of head and/or neck"
      * equivalence = #wider
      * comment = "Region „Trauma Gesicht/Kopf/Hals“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2102
    * display = "Trauma Gesicht/Kopf/Hals: mittel"
    * target[0]
      * code = #897601009
      * display = "Injury of head and/or neck"
      * equivalence = #wider
      * comment = "Region „Trauma Gesicht/Kopf/Hals“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2103
    * display = "Trauma Gesicht/Kopf/Hals: schwer"
    * target[0]
      * code = #897601009
      * display = "Injury of head and/or neck"
      * equivalence = #wider
      * comment = "Region „Trauma Gesicht/Kopf/Hals“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2104
    * display = "Trauma Gesicht/Kopf/Hals: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #897601009
      * display = "Injury of head and/or neck"
      * equivalence = #wider
      * comment = "Region „Trauma Gesicht/Kopf/Hals“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2201
    * display = "Trauma HWS: leicht"
    * target[0]
      * code = #262522002
      * display = "Injury of cervical spine"
      * equivalence = #wider
      * comment = "Region „Trauma HWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2202
    * display = "Trauma HWS: mittel"
    * target[0]
      * code = #262522002
      * display = "Injury of cervical spine"
      * equivalence = #wider
      * comment = "Region „Trauma HWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2203
    * display = "Trauma HWS: schwer"
    * target[0]
      * code = #262522002
      * display = "Injury of cervical spine"
      * equivalence = #wider
      * comment = "Region „Trauma HWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2204
    * display = "Trauma HWS: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #262522002
      * display = "Injury of cervical spine"
      * equivalence = #wider
      * comment = "Region „Trauma HWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2301
    * display = "Trauma Thorax: leicht"
    * target[0]
      * code = #262525000
      * display = "Chest injury"
      * equivalence = #wider
      * comment = "Region „Trauma Thorax“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2302
    * display = "Trauma Thorax: mittel"
    * target[0]
      * code = #262525000
      * display = "Chest injury"
      * equivalence = #wider
      * comment = "Region „Trauma Thorax“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2303
    * display = "Trauma Thorax: schwer"
    * target[0]
      * code = #262525000
      * display = "Chest injury"
      * equivalence = #wider
      * comment = "Region „Trauma Thorax“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2304
    * display = "Trauma Thorax: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #262525000
      * display = "Chest injury"
      * equivalence = #wider
      * comment = "Region „Trauma Thorax“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2401
    * display = "Trauma Abdomen: leicht"
    * target[0]
      * code = #128069005
      * display = "Injury of abdomen"
      * equivalence = #wider
      * comment = "Region „Trauma Abdomen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2402
    * display = "Trauma Abdomen: mittel"
    * target[0]
      * code = #128069005
      * display = "Injury of abdomen"
      * equivalence = #wider
      * comment = "Region „Trauma Abdomen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2403
    * display = "Trauma Abdomen: schwer"
    * target[0]
      * code = #128069005
      * display = "Injury of abdomen"
      * equivalence = #wider
      * comment = "Region „Trauma Abdomen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2404
    * display = "Trauma Abdomen: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #128069005
      * display = "Injury of abdomen"
      * equivalence = #wider
      * comment = "Region „Trauma Abdomen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2501
    * display = "Trauma BWS/LWS: leicht"
    * target[0]
      * code = #1156538002
      * display = "Injury of vertebral column region"
      * equivalence = #wider
      * comment = "Region „Trauma BWS/LWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Enger wären 262523007 (BWS) und 262524001 (LWS). Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2502
    * display = "Trauma BWS/LWS: mittel"
    * target[0]
      * code = #1156538002
      * display = "Injury of vertebral column region"
      * equivalence = #wider
      * comment = "Region „Trauma BWS/LWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Enger wären 262523007 (BWS) und 262524001 (LWS). Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2503
    * display = "Trauma BWS/LWS: schwer"
    * target[0]
      * code = #1156538002
      * display = "Injury of vertebral column region"
      * equivalence = #wider
      * comment = "Region „Trauma BWS/LWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Enger wären 262523007 (BWS) und 262524001 (LWS). Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2504
    * display = "Trauma BWS/LWS: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #1156538002
      * display = "Injury of vertebral column region"
      * equivalence = #wider
      * comment = "Region „Trauma BWS/LWS“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Enger wären 262523007 (BWS) und 262524001 (LWS). Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2601
    * display = "Trauma Becken: leicht"
    * target[0]
      * code = #282771003
      * display = "Pelvic injury"
      * equivalence = #wider
      * comment = "Region „Trauma Becken“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2602
    * display = "Trauma Becken: mittel"
    * target[0]
      * code = #282771003
      * display = "Pelvic injury"
      * equivalence = #wider
      * comment = "Region „Trauma Becken“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2603
    * display = "Trauma Becken: schwer"
    * target[0]
      * code = #282771003
      * display = "Pelvic injury"
      * equivalence = #wider
      * comment = "Region „Trauma Becken“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2604
    * display = "Trauma Becken: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #282771003
      * display = "Pelvic injury"
      * equivalence = #wider
      * comment = "Region „Trauma Becken“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2701
    * display = "Trauma obere Extremität: leicht"
    * target[0]
      * code = #127278005
      * display = "Injury of upper extremity"
      * equivalence = #wider
      * comment = "Region „Trauma obere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2702
    * display = "Trauma obere Extremität: mittel"
    * target[0]
      * code = #127278005
      * display = "Injury of upper extremity"
      * equivalence = #wider
      * comment = "Region „Trauma obere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2703
    * display = "Trauma obere Extremität: schwer"
    * target[0]
      * code = #127278005
      * display = "Injury of upper extremity"
      * equivalence = #wider
      * comment = "Region „Trauma obere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2704
    * display = "Trauma obere Extremität: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #127278005
      * display = "Injury of upper extremity"
      * equivalence = #wider
      * comment = "Region „Trauma obere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2801
    * display = "Trauma untere Extremität: leicht"
    * target[0]
      * code = #127279002
      * display = "Injury of lower limb"
      * equivalence = #wider
      * comment = "Region „Trauma untere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2802
    * display = "Trauma untere Extremität: mittel"
    * target[0]
      * code = #127279002
      * display = "Injury of lower limb"
      * equivalence = #wider
      * comment = "Region „Trauma untere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2803
    * display = "Trauma untere Extremität: schwer"
    * target[0]
      * code = #127279002
      * display = "Injury of lower limb"
      * equivalence = #wider
      * comment = "Region „Trauma untere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2804
    * display = "Trauma untere Extremität: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #127279002
      * display = "Injury of lower limb"
      * equivalence = #wider
      * comment = "Region „Trauma untere Extremität“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2901
    * display = "Trauma Weichteile: leicht"
    * target[0]
      * code = #282026002
      * display = "Injury of soft tissue"
      * equivalence = #wider
      * comment = "Region „Trauma Weichteile“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2902
    * display = "Trauma Weichteile: mittel"
    * target[0]
      * code = #282026002
      * display = "Injury of soft tissue"
      * equivalence = #wider
      * comment = "Region „Trauma Weichteile“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2903
    * display = "Trauma Weichteile: schwer"
    * target[0]
      * code = #282026002
      * display = "Injury of soft tissue"
      * equivalence = #wider
      * comment = "Region „Trauma Weichteile“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2904
    * display = "Trauma Weichteile: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #282026002
      * display = "Injury of soft tissue"
      * equivalence = #wider
      * comment = "Region „Trauma Weichteile“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2911
    * display = "Trauma Gefäßverletzungen: leicht"
    * target[0]
      * code = #57662003
      * display = "Injury of blood vessel"
      * equivalence = #wider
      * comment = "Region „Trauma Gefäßverletzungen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2912
    * display = "Trauma Gefäßverletzungen: mittel"
    * target[0]
      * code = #57662003
      * display = "Injury of blood vessel"
      * equivalence = #wider
      * comment = "Region „Trauma Gefäßverletzungen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2913
    * display = "Trauma Gefäßverletzungen: schwer"
    * target[0]
      * code = #57662003
      * display = "Injury of blood vessel"
      * equivalence = #wider
      * comment = "Region „Trauma Gefäßverletzungen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #2914
    * display = "Trauma Gefäßverletzungen: lebensbedrohlich oder tödlich"
    * target[0]
      * code = #57662003
      * display = "Injury of blood vessel"
      * equivalence = #wider
      * comment = "Region „Trauma Gefäßverletzungen“ aus der Beschreibung des Konzepts im ART-DECOR-Datensatz. Der Schweregrad steht in Condition.severity, siehe ConceptMap aktin-cm-prae-verdachtsdiagnosen-schweregrad."
  * element[+]
    * code = #3001
    * display = "Verbrennung/Verbrühung"
    * target[0]
      * code = #125666000
      * display = "Burn"
      * equivalence = #equivalent
      * comment = "Die Verbrühung ist in SNOMED CT ein Unterbegriff der Verbrennung."
  * element[+]
    * code = #3002
    * display = "Inhalationstrauma/Rauchgasinhalation"
    * target[0]
      * code = #423234004
      * display = "Inhalation injury"
      * equivalence = #equivalent
      * comment = "Die Rauchgasinhalation ist eingeschlossen. Ziel nach dem Vorbild von Nictiz (Acute Zorg 2.5.0-beta.2)."
  * element[+]
    * code = #3003
    * display = "Elektrounfall"
    * target[0]
      * code = #371708003
      * display = "Injury caused by electrical exposure"
      * equivalence = #equivalent
  * element[+]
    * code = #3004
    * display = "Verätzung"
    * target[0]
      * code = #426284001
      * display = "Chemical burn"
      * equivalence = #equivalent
  * element[+]
    * code = #3005
    * display = "(Beinahe-) Ertrinken"
    * target[0]
      * code = #87970004
      * display = "Nonfatal submersion"
      * equivalence = #narrower
      * comment = "Das Ziel deckt das Beinahe-Ertrinken ab. Das Ertrinken mit Todesfolge ist nicht gedeckt."
  * element[+]
    * code = #3006
    * display = "Tauchunfall"
    * target[0]
      * code = #217623006
      * display = "Accident due to pressure changes in diving"
      * equivalence = #inexact
      * comment = "Das Ziel ist ein Ereignis, keine Erkrankung oder Verletzung."
  * element[+]
    * code = #3098
    * display = "Sonstige"
    * target[0]
      * equivalence = #unmatched
      * comment = "„Sonstige“ ohne Bezugsgruppe. Kein Ziel."
