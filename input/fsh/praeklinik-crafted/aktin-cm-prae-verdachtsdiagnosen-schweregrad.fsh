// Präklinik. Schweregrad der Verdachtsdiagnosen 2001 bis 2914 nach Condition.severity. Fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
// Zielcodes aus dem Value Set http://hl7.org/fhir/ValueSet/condition-severity, für „lebensbedrohlich oder tödlich“ 442452003 außerhalb des Value Sets. Anzeigenamen nach der internationalen Ausgabe von SNOMED CT.
Instance: aktin-cm-prae-verdachtsdiagnosen-schweregrad
InstanceOf: ConceptMap
Usage: #definition
Title: "ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity"
Description: "Ordnet die 44 Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), die eine Körperregion mit einem Schweregrad verbinden (2001 bis 2914), dem Schweregrad zu: „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity, „lebensbedrohlich oder tödlich“ dem Code 442452003 „Life threatening severity“, für den das Value Set keine Stufe hat. Die Region ordnet die ConceptMap aktin-cm-prae-verdachtsdiagnosen in Condition.code zu. Die übrigen Codes der Werteliste haben keinen Schweregrad und stehen nicht in dieser ConceptMap. Die Transformation wendet sie nur auf die Codes 2001 bis 2914 an."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-prae-verdachtsdiagnosen-schweregrad"
* version = "2.0.0"
* name = "AKTIN_CM_prae_verdachtsdiagnosen_schweregrad"
* title = "ConceptMap Präklinik: Schweregrad der Verdachtsdiagnosen (DIVI/MIND 7.1) nach Condition.severity"
* status = #draft
* experimental = false
* date = "2026-12-23"
* insert AKTIN_Publisher
* description = "Ordnet die 44 Codes der Werteliste „Verdachtsdiagnosen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), die eine Körperregion mit einem Schweregrad verbinden (2001 bis 2914), dem Schweregrad zu: „leicht“, „mittel“ und „schwer“ den Codes des Value Sets condition-severity, „lebensbedrohlich oder tödlich“ dem Code 442452003 „Life threatening severity“, für den das Value Set keine Stufe hat. Die Region ordnet die ConceptMap aktin-cm-prae-verdachtsdiagnosen in Condition.code zu. Die übrigen Codes der Werteliste haben keinen Schweregrad und stehen nicht in dieser ConceptMap. Die Transformation wendet sie nur auf die Codes 2001 bis 2914 an."
* copyright = "This material includes SNOMED Clinical Terms® (SNOMED CT®) which is used by permission of SNOMED International. All rights reserved."
* sourceUri = "http://aktin.org/fhir/ValueSet/aktin-vs-verdachtsdiagnosen"
* targetUri = "http://hl7.org/fhir/ValueSet/condition-severity"
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-verdachtsdiagnosen"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #2001
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „SHT“."
  * element[+]
    * code = #2002
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „SHT“."
  * element[+]
    * code = #2003
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „SHT“."
  * element[+]
    * code = #2004
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „SHT“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2101
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gesicht/Kopf/Hals“."
  * element[+]
    * code = #2102
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gesicht/Kopf/Hals“."
  * element[+]
    * code = #2103
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gesicht/Kopf/Hals“."
  * element[+]
    * code = #2104
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Gesicht/Kopf/Hals“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2201
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma HWS“."
  * element[+]
    * code = #2202
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma HWS“."
  * element[+]
    * code = #2203
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma HWS“."
  * element[+]
    * code = #2204
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma HWS“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2301
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Thorax“."
  * element[+]
    * code = #2302
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Thorax“."
  * element[+]
    * code = #2303
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Thorax“."
  * element[+]
    * code = #2304
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Thorax“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2401
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Abdomen“."
  * element[+]
    * code = #2402
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Abdomen“."
  * element[+]
    * code = #2403
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Abdomen“."
  * element[+]
    * code = #2404
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Abdomen“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2501
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma BWS/LWS“."
  * element[+]
    * code = #2502
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma BWS/LWS“."
  * element[+]
    * code = #2503
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma BWS/LWS“."
  * element[+]
    * code = #2504
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma BWS/LWS“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2601
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Becken“."
  * element[+]
    * code = #2602
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Becken“."
  * element[+]
    * code = #2603
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Becken“."
  * element[+]
    * code = #2604
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Becken“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2701
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma obere Extremität“."
  * element[+]
    * code = #2702
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma obere Extremität“."
  * element[+]
    * code = #2703
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma obere Extremität“."
  * element[+]
    * code = #2704
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma obere Extremität“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2801
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma untere Extremität“."
  * element[+]
    * code = #2802
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma untere Extremität“."
  * element[+]
    * code = #2803
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma untere Extremität“."
  * element[+]
    * code = #2804
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma untere Extremität“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2901
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Weichteile“."
  * element[+]
    * code = #2902
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Weichteile“."
  * element[+]
    * code = #2903
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Weichteile“."
  * element[+]
    * code = #2904
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Weichteile“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
  * element[+]
    * code = #2911
    * display = "leicht"
    * target[0]
      * code = #255604002
      * display = "Mild"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gefäßverletzungen“."
  * element[+]
    * code = #2912
    * display = "mittel"
    * target[0]
      * code = #6736007
      * display = "Moderate severity"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gefäßverletzungen“."
  * element[+]
    * code = #2913
    * display = "schwer"
    * target[0]
      * code = #24484000
      * display = "Severe"
      * equivalence = #equivalent
      * comment = "Region „Trauma Gefäßverletzungen“."
  * element[+]
    * code = #2914
    * display = "lebensbedrohlich oder tödlich"
    * target[0]
      * code = #442452003
      * display = "Life threatening severity"
      * equivalence = #narrower
      * comment = "Region „Trauma Gefäßverletzungen“. „Tödlich“ ist im Ziel nicht ausgedrückt. Der Code gehört nicht zum Value Set condition-severity, das keine Stufe oberhalb von „schwer“ kennt. Die Bindung von Condition.severity ist preferred, der Code ist deshalb zulässig."
