// Quelle der Zuordnungen: till-ko/de-ems, MIND-CM-Medikamentengabe-SNOMED-ATC.fsh (Stand 30.10.2026), aufgeteilt und angepasst
Instance: aktin-cm-medikamente-wirkstoff
InstanceOf: ConceptMap
Usage: #definition
Title: "Medikamente und Infusionen (DIVI/MIND 7.1) nach Wirkstoff (SNOMED CT, ATC)"
Description: "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Wirkstoff oder der Stoffklasse in SNOMED CT und in der ATC-Klassifikation zu. Ziel ist Medication.code beziehungsweise medicationCodeableConcept. Die Codes der Spezifikation verbinden Wirkstoff und Applikationsweg, der Applikationsweg steht in der ConceptMap aktin-cm-medikamente-applikationsweg. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft."
* url = "http://aktin.org/fhir/ConceptMap/aktin-cm-medikamente-wirkstoff"
* identifier
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.16.840.1.113883.2.6.60.9.22.1"
* version = "2.0.0"
* name = "AKTIN_CM_medikamente_wirkstoff"
* title = "Medikamente und Infusionen (DIVI/MIND 7.1) nach Wirkstoff (SNOMED CT, ATC)"
* status = #draft
* experimental = false
* date = "2026-12-14"
* insert AKTIN_Publisher
* description = "Ordnet die Codes der Wertelisten „Medikamente“ und „Infusionen“ der Spezifikation MIND 7.1 / DIVI-Notfalleinsatzprotokoll 7.1, Version 7.1.2 (7.1 R2), dem Wirkstoff oder der Stoffklasse in SNOMED CT und in der ATC-Klassifikation zu. Ziel ist Medication.code beziehungsweise medicationCodeableConcept. Die Codes der Spezifikation verbinden Wirkstoff und Applikationsweg, der Applikationsweg steht in der ConceptMap aktin-cm-medikamente-applikationsweg. Grundlage ist die ConceptMap MindMedikamentengabe2SnomedAtc von Till Koch (Repository till-ko/de-ems, Stand 30.10.2026), hier in zwei ConceptMaps aufgeteilt, an die Codes des Datensatzes 7.1.2 angepasst und geprüft."
* group[0]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #1001iv
    * display = "Fentanyl i.v."
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001io
    * display = "Fentanyl i.o."
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001im
    * display = "Fentanyl i.m."
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001sc
    * display = "Fentanyl s.c."
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001nl
    * display = "Fentanyl nasal"
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001sl
    * display = "Fentanyl sublingual/bukkal"
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001td
    * display = "Fentanyl transdermal"
    * target[0]
      * code = #373492002
      * display = "Fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1002iv
    * display = "Morphin i.v."
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002io
    * display = "Morphin i.o."
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002im
    * display = "Morphin i.m."
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002sc
    * display = "Morphin s.c."
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002nl
    * display = "Morphin nasal"
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002po
    * display = "Morphin oral"
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002td
    * display = "Morphin transdermal"
    * target[0]
      * code = #373529000
      * display = "Morphine"
      * equivalence = #wider
  * element[+]
    * code = #1003iv
    * display = "Piritramid i.v."
    * target[0]
      * code = #707837002
      * display = "Piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003io
    * display = "Piritramid i.o."
    * target[0]
      * code = #707837002
      * display = "Piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003im
    * display = "Piritramid i.m."
    * target[0]
      * code = #707837002
      * display = "Piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003sc
    * display = "Piritramid s.c."
    * target[0]
      * code = #707837002
      * display = "Piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1004iv
    * display = "Sufentanil i.v."
    * target[0]
      * code = #49998007
      * display = "Sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004io
    * display = "Sufentanil i.o."
    * target[0]
      * code = #49998007
      * display = "Sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004nl
    * display = "Sufentanil nasal"
    * target[0]
      * code = #49998007
      * display = "Sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004sl
    * display = "Sufentanil sublingual/bukkal"
    * target[0]
      * code = #49998007
      * display = "Sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1005iv
    * display = "anderes Opioid i.v."
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005io
    * display = "anderes Opioid i.o."
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005im
    * display = "anderes Opioid i.m."
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005sc
    * display = "anderes Opioid s.c."
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005nl
    * display = "anderes Opioid nasal"
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005po
    * display = "anderes Opioid oral"
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005sl
    * display = "anderes Opioid sublingual/bukkal"
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005rl
    * display = "anderes Opioid rektal"
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1005td
    * display = "anderes Opioid transdermal"
    * target[0]
      * code = #404642006
      * display = "Opioid receptor agonist"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen allgemeinen Stoffbegriff „Opioid“; Zuordnung zum Opioid-Rezeptor-Agonisten als näherungsweise Klassenabbildung."
  * element[+]
    * code = #1006iv
    * display = "Metamizol i.v."
    * target[0]
      * code = #780831000
      * display = "Metamizole"
      * equivalence = #wider
  * element[+]
    * code = #1006io
    * display = "Metamizol i.o."
    * target[0]
      * code = #780831000
      * display = "Metamizole"
      * equivalence = #wider
  * element[+]
    * code = #1006po
    * display = "Metamizol oral"
    * target[0]
      * code = #780831000
      * display = "Metamizole"
      * equivalence = #wider
  * element[+]
    * code = #1007iv
    * display = "Paracetamol i.v."
    * target[0]
      * code = #387517004
      * display = "Acetaminophen"
      * equivalence = #wider
  * element[+]
    * code = #1007io
    * display = "Paracetamol i.o."
    * target[0]
      * code = #387517004
      * display = "Acetaminophen"
      * equivalence = #wider
  * element[+]
    * code = #1007po
    * display = "Paracetamol oral"
    * target[0]
      * code = #387517004
      * display = "Acetaminophen"
      * equivalence = #wider
  * element[+]
    * code = #1007rl
    * display = "Paracetamol rektal"
    * target[0]
      * code = #387517004
      * display = "Acetaminophen"
      * equivalence = #wider
  * element[+]
    * code = #1008iv
    * display = "Oxycodon i.v."
    * target[0]
      * code = #55452001
      * display = "Oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008io
    * display = "Oxycodon i.o."
    * target[0]
      * code = #55452001
      * display = "Oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008sc
    * display = "Oxycodon s.c."
    * target[0]
      * code = #55452001
      * display = "Oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008po
    * display = "Oxycodon oral"
    * target[0]
      * code = #55452001
      * display = "Oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008sl
    * display = "Oxycodon sublingual/bukkal"
    * target[0]
      * code = #55452001
      * display = "Oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1009iv
    * display = "Ketamin/Esketamin i.v."
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009io
    * display = "Ketamin/Esketamin i.o."
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009im
    * display = "Ketamin/Esketamin i.m."
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009sc
    * display = "Ketamin/Esketamin s.c."
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009nl
    * display = "Ketamin/Esketamin nasal"
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009ih
    * display = "Ketamin/Esketamin inhalativ"
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1009rl
    * display = "Ketamin/Esketamin rektal"
    * target[0]
      * code = #373464007
      * display = "Ketamine"
      * equivalence = #wider
  * element[+]
    * code = #1010iv
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) i.v."
    * target[0]
      * code = #372665008
      * display = "Non-steroidal anti-inflammatory agent"
      * equivalence = #wider
  * element[+]
    * code = #1010io
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) i.o."
    * target[0]
      * code = #372665008
      * display = "Non-steroidal anti-inflammatory agent"
      * equivalence = #wider
  * element[+]
    * code = #1010po
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) oral"
    * target[0]
      * code = #372665008
      * display = "Non-steroidal anti-inflammatory agent"
      * equivalence = #wider
  * element[+]
    * code = #1010rl
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) rektal"
    * target[0]
      * code = #372665008
      * display = "Non-steroidal anti-inflammatory agent"
      * equivalence = #wider
  * element[+]
    * code = #1011sc
    * display = "Lokalanästhetikum (z.B. Lidocain) s.c."
    * target[0]
      * code = #373477003
      * display = "Local anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #1011td
    * display = "Lokalanästhetikum (z.B. Lidocain) transdermal"
    * target[0]
      * code = #373477003
      * display = "Local anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #1097xx
    * display = "vorbehandelt mit Analgetika (sämtliche Applikationsformen)"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098iv
    * display = "sonstiges Analgetikum i.v."
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098io
    * display = "sonstiges Analgetikum i.o."
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098im
    * display = "sonstiges Analgetikum i.m."
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098sc
    * display = "sonstiges Analgetikum s.c."
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098nl
    * display = "sonstiges Analgetikum nasal"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098ih
    * display = "sonstiges Analgetikum inhalativ"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098po
    * display = "sonstiges Analgetikum oral"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098sl
    * display = "sonstiges Analgetikum sublingual/bukkal"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098rl
    * display = "sonstiges Analgetikum rektal"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1098td
    * display = "sonstiges Analgetikum transdermal"
    * target[0]
      * code = #373265006
      * display = "Analgesic"
      * equivalence = #wider
  * element[+]
    * code = #1101iv
    * display = "Betablocker i.v."
    * target[0]
      * code = #373254001
      * display = "Beta adrenergic receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #1101io
    * display = "Betablocker i.o."
    * target[0]
      * code = #373254001
      * display = "Beta adrenergic receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #1101po
    * display = "Betablocker oral"
    * target[0]
      * code = #373254001
      * display = "Beta adrenergic receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #1102iv
    * display = "Amiodaron i.v."
    * target[0]
      * code = #372821002
      * display = "Amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1102io
    * display = "Amiodaron i.o."
    * target[0]
      * code = #372821002
      * display = "Amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1102po
    * display = "Amiodaron oral"
    * target[0]
      * code = #372821002
      * display = "Amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1103iv
    * display = "Adenosin i.v."
    * target[0]
      * code = #35431001
      * display = "Adenosine"
      * equivalence = #wider
  * element[+]
    * code = #1103io
    * display = "Adenosin i.o."
    * target[0]
      * code = #35431001
      * display = "Adenosine"
      * equivalence = #wider
  * element[+]
    * code = #1104iv
    * display = "Atropin i.v."
    * target[0]
      * code = #372832002
      * display = "Atropine"
      * equivalence = #wider
  * element[+]
    * code = #1104io
    * display = "Atropin i.o."
    * target[0]
      * code = #372832002
      * display = "Atropine"
      * equivalence = #wider
  * element[+]
    * code = #1105iv
    * display = "Verapamil i.v."
    * target[0]
      * code = #372754009
      * display = "Verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1105io
    * display = "Verapamil i.o."
    * target[0]
      * code = #372754009
      * display = "Verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1105po
    * display = "Verapamil oral"
    * target[0]
      * code = #372754009
      * display = "Verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1106iv
    * display = "Ajmalin i.v."
    * target[0]
      * code = #1156230005
      * display = "Ajmaline"
      * equivalence = #wider
  * element[+]
    * code = #1106io
    * display = "Ajmalin i.o."
    * target[0]
      * code = #1156230005
      * display = "Ajmaline"
      * equivalence = #wider
  * element[+]
    * code = #1107iv
    * display = "Digitalisglykosid i.v."
    * target[0]
      * code = #86922003
      * display = "Plant cardiac glycoside"
      * equivalence = #wider
      * comment = "Sammelzuordnung für pflanzliche Herzglykoside."
  * element[+]
    * code = #1107io
    * display = "Digitalisglykosid i.o."
    * target[0]
      * code = #86922003
      * display = "Plant cardiac glycoside"
      * equivalence = #wider
      * comment = "Sammelzuordnung für pflanzliche Herzglykoside."
  * element[+]
    * code = #1108iv
    * display = "Lidocain i.v."
    * target[0]
      * code = #387480006
      * display = "Lidocaine"
      * equivalence = #wider
  * element[+]
    * code = #1108io
    * display = "Lidocain i.o."
    * target[0]
      * code = #387480006
      * display = "Lidocaine"
      * equivalence = #wider
  * element[+]
    * code = #1197xx
    * display = "vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen)"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198iv
    * display = "sonstiges Antiarrhythmikum i.v."
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198io
    * display = "sonstiges Antiarrhythmikum i.o."
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198im
    * display = "sonstiges Antiarrhythmikum i.m."
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198sc
    * display = "sonstiges Antiarrhythmikum s.c."
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198nl
    * display = "sonstiges Antiarrhythmikum nasal"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198ih
    * display = "sonstiges Antiarrhythmikum inhalativ"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198po
    * display = "sonstiges Antiarrhythmikum oral"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198sl
    * display = "sonstiges Antiarrhythmikum sublingual/bukkal"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198rl
    * display = "sonstiges Antiarrhythmikum rektal"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1198td
    * display = "sonstiges Antiarrhythmikum transdermal"
    * target[0]
      * code = #372813008
      * display = "Antiarrhythmic agent"
      * equivalence = #wider
  * element[+]
    * code = #1201iv
    * display = "Flumazenil i.v."
    * target[0]
      * code = #387575000
      * display = "Flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1201io
    * display = "Flumazenil i.o."
    * target[0]
      * code = #387575000
      * display = "Flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1201nl
    * display = "Flumazenil nasal"
    * target[0]
      * code = #387575000
      * display = "Flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1202po
    * display = "Carbo medicinalis (Kohle) oral"
    * target[0]
      * code = #32519007
      * display = "Activated charcoal"
      * equivalence = #wider
  * element[+]
    * code = #1203iv
    * display = "Naloxon i.v."
    * target[0]
      * code = #372890007
      * display = "Naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203io
    * display = "Naloxon i.o."
    * target[0]
      * code = #372890007
      * display = "Naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203im
    * display = "Naloxon i.m."
    * target[0]
      * code = #372890007
      * display = "Naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203sc
    * display = "Naloxon s.c."
    * target[0]
      * code = #372890007
      * display = "Naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203nl
    * display = "Naloxon nasal"
    * target[0]
      * code = #372890007
      * display = "Naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1204iv
    * display = "Physostigmin i.v."
    * target[0]
      * code = #373347005
      * display = "Physostigmine"
      * equivalence = #wider
  * element[+]
    * code = #1204io
    * display = "Physostigmin i.o."
    * target[0]
      * code = #373347005
      * display = "Physostigmine"
      * equivalence = #wider
  * element[+]
    * code = #1205iv
    * display = "Atropin (als Antidot) i.v."
    * target[0]
      * code = #372832002
      * display = "Atropine"
      * equivalence = #wider
  * element[+]
    * code = #1205io
    * display = "Atropin (als Antidot) i.o."
    * target[0]
      * code = #372832002
      * display = "Atropine"
      * equivalence = #wider
  * element[+]
    * code = #1206iv
    * display = "Obidoxim i.v."
    * target[0]
      * code = #1156241007
      * display = "Obidoxime"
      * equivalence = #wider
  * element[+]
    * code = #1206io
    * display = "Obidoxim i.o."
    * target[0]
      * code = #1156241007
      * display = "Obidoxime"
      * equivalence = #wider
  * element[+]
    * code = #1207iv
    * display = "Hydroxocobalamin i.v."
    * target[0]
      * code = #1217428002
      * display = "Hydroxocobalamin"
      * equivalence = #wider
  * element[+]
    * code = #1207io
    * display = "Hydroxocobalamin i.o."
    * target[0]
      * code = #1217428002
      * display = "Hydroxocobalamin"
      * equivalence = #wider
  * element[+]
    * code = #1208iv
    * display = "Natriumthiosulfat i.v."
    * target[0]
      * code = #387209006
      * display = "Sodium thiosulfate"
      * equivalence = #wider
  * element[+]
    * code = #1208io
    * display = "Natriumthiosulfat i.o."
    * target[0]
      * code = #387209006
      * display = "Sodium thiosulfate"
      * equivalence = #wider
  * element[+]
    * code = #1209iv
    * display = "4-Dimethylaminophenol (4-DMAP) i.v."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
      * comment = "Für 4-DMAP existiert kein eigener SNOMED-CT-Begriff; Zuordnung zum Oberbegriff Antidot."
  * element[+]
    * code = #1209io
    * display = "4-Dimethylaminophenol (4-DMAP) i.o."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
      * comment = "Für 4-DMAP existiert kein eigener SNOMED-CT-Begriff; Zuordnung zum Oberbegriff Antidot."
  * element[+]
    * code = #1210iv
    * display = "Toloniumchlorid (Toluidinblau) i.v."
    * target[0]
      * code = #29522004
      * display = "Tolonium chloride"
      * equivalence = #wider
  * element[+]
    * code = #1210io
    * display = "Toloniumchlorid (Toluidinblau) i.o."
    * target[0]
      * code = #29522004
      * display = "Tolonium chloride"
      * equivalence = #wider
      * comment = "Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
  * element[+]
    * code = #1211iv
    * display = "Methylthioniniumchlorid (Methylenblau) i.v."
    * target[0]
      * code = #6725000
      * display = "Methylene blue"
      * equivalence = #wider
  * element[+]
    * code = #1211io
    * display = "Methylthioniniumchlorid (Methylenblau) i.o."
    * target[0]
      * code = #6725000
      * display = "Methylene blue"
      * equivalence = #wider
  * element[+]
    * code = #1297xx
    * display = "vorbehandelt mit Antidota (sämtliche Applikationsformen)"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298iv
    * display = "sonstiges Antidot i.v."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298io
    * display = "sonstiges Antidot i.o."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298im
    * display = "sonstiges Antidot i.m."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298sc
    * display = "sonstiges Antidot s.c."
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298nl
    * display = "sonstiges Antidot nasal"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298ih
    * display = "sonstiges Antidot inhalativ"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298po
    * display = "sonstiges Antidot oral"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298sl
    * display = "sonstiges Antidot sublingual/bukkal"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298rl
    * display = "sonstiges Antidot rektal"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1298td
    * display = "sonstiges Antidot transdermal"
    * target[0]
      * code = #372892004
      * display = "Antidote"
      * equivalence = #wider
  * element[+]
    * code = #1301iv
    * display = "Dimenhydrinat i.v."
    * target[0]
      * code = #387469006
      * display = "Dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301io
    * display = "Dimenhydrinat i.o."
    * target[0]
      * code = #387469006
      * display = "Dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301po
    * display = "Dimenhydrinat oral"
    * target[0]
      * code = #387469006
      * display = "Dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301rl
    * display = "Dimenhydrinat rektal"
    * target[0]
      * code = #387469006
      * display = "Dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1302iv
    * display = "Metoclopramid i.v."
    * target[0]
      * code = #372776000
      * display = "Metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1302io
    * display = "Metoclopramid i.o."
    * target[0]
      * code = #372776000
      * display = "Metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1302po
    * display = "Metoclopramid oral"
    * target[0]
      * code = #372776000
      * display = "Metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1303iv
    * display = "5HT3 Antagonist (z. B. Ondansetron) i.v."
    * target[0]
      * code = #372487007
      * display = "Ondansetron"
      * equivalence = #wider
  * element[+]
    * code = #1303io
    * display = "5HT3 Antagonist (z. B. Ondansetron) i.o."
    * target[0]
      * code = #372487007
      * display = "Ondansetron"
      * equivalence = #wider
  * element[+]
    * code = #1303po
    * display = "5HT3 Antagonist (z. B. Ondansetron) oral"
    * target[0]
      * code = #372487007
      * display = "Ondansetron"
      * equivalence = #wider
  * element[+]
    * code = #1303rl
    * display = "5HT3 Antagonist (z. B. Ondansetron) rektal"
    * target[0]
      * code = #372487007
      * display = "Ondansetron"
      * equivalence = #wider
  * element[+]
    * code = #1397xx
    * display = "vorbehandelt mit Antiemetika (sämtliche Applikationsformen)"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398iv
    * display = "sonstiges Antiemetikum i.v."
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398io
    * display = "sonstiges Antiemetikum i.o."
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398im
    * display = "sonstiges Antiemetikum i.m."
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398sc
    * display = "sonstiges Antiemetikum s.c."
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398nl
    * display = "sonstiges Antiemetikum nasal"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398ih
    * display = "sonstiges Antiemetikum inhalativ"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398po
    * display = "sonstiges Antiemetikum oral"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398sl
    * display = "sonstiges Antiemetikum sublingual/bukkal"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398rl
    * display = "sonstiges Antiemetikum rektal"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1398td
    * display = "sonstiges Antiemetikum transdermal"
    * target[0]
      * code = #773875006
      * display = "Antiemetic therapeutic role"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen Stoffbegriff „Antiemetikum“; Zuordnung zur therapeutischen Rolle."
  * element[+]
    * code = #1401iv
    * display = "Clonazepam i.v."
    * target[0]
      * code = #387383007
      * display = "Clonazepam"
      * equivalence = #wider
  * element[+]
    * code = #1401io
    * display = "Clonazepam i.o."
    * target[0]
      * code = #387383007
      * display = "Clonazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402iv
    * display = "Diazepam i.v."
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402io
    * display = "Diazepam i.o."
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402im
    * display = "Diazepam i.m."
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402sc
    * display = "Diazepam s.c."
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402po
    * display = "Diazepam oral"
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402sl
    * display = "Diazepam sublingual/bukkal"
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402nl
    * display = "Diazepam nasal"
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402rl
    * display = "Diazepam rektal"
    * target[0]
      * code = #387264003
      * display = "Diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403iv
    * display = "Lorazepam i.v."
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403io
    * display = "Lorazepam i.o."
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403im
    * display = "Lorazepam i.m."
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403sc
    * display = "Lorazepam s.c."
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403po
    * display = "Lorazepam oral"
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403sl
    * display = "Lorazepam sublingual/bukkal"
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403nl
    * display = "Lorazepam nasal"
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403rl
    * display = "Lorazepam rektal"
    * target[0]
      * code = #387106007
      * display = "Lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1404iv
    * display = "Midazolam i.v."
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404io
    * display = "Midazolam i.o."
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404im
    * display = "Midazolam i.m."
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404sc
    * display = "Midazolam s.c."
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404po
    * display = "Midazolam oral"
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404sl
    * display = "Midazolam sublingual/bukkal"
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404nl
    * display = "Midazolam nasal"
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404rl
    * display = "Midazolam rektal"
    * target[0]
      * code = #373476007
      * display = "Midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1405iv
    * display = "Phenytoin i.v."
    * target[0]
      * code = #387220006
      * display = "Phenytoin"
      * equivalence = #wider
  * element[+]
    * code = #1405io
    * display = "Phenytoin i.o."
    * target[0]
      * code = #387220006
      * display = "Phenytoin"
      * equivalence = #wider
  * element[+]
    * code = #1406iv
    * display = "Levetiracetam i.v."
    * target[0]
      * code = #387000003
      * display = "Levetiracetam"
      * equivalence = #wider
  * element[+]
    * code = #1406io
    * display = "Levetiracetam i.o."
    * target[0]
      * code = #387000003
      * display = "Levetiracetam"
      * equivalence = #wider
  * element[+]
    * code = #1497xx
    * display = "vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen)"
    * target[0]
      * code = #372614000
      * display = "Sedative"
      * equivalence = #wider
  * element[+]
    * code = #1498iv
    * display = "sonstiges Sedativum/Antiepileptikum i.v."
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498io
    * display = "sonstiges Sedativum/Antiepileptikum i.o."
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498im
    * display = "sonstiges Sedativum/Antiepileptikum i.m."
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498sc
    * display = "sonstiges Sedativum/Antiepileptikum s.c."
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498nl
    * display = "sonstiges Sedativum/Antiepileptikum nasal"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498ih
    * display = "sonstiges Sedativum/Antiepileptikum inhalativ"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498po
    * display = "sonstiges Sedativum/Antiepileptikum oral"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498sl
    * display = "sonstiges Sedativum/Antiepileptikum sublingual/bukkal"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498rl
    * display = "sonstiges Sedativum/Antiepileptikum rektal"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1498td
    * display = "sonstiges Sedativum/Antiepileptikum transdermal"
    * target[0]
      * code = #255632006
      * display = "Anticonvulsant"
      * equivalence = #wider
  * element[+]
    * code = #1501iv
    * display = "Urapidil i.v."
    * target[0]
      * code = #698807007
      * display = "Urapidil"
      * equivalence = #wider
  * element[+]
    * code = #1501io
    * display = "Urapidil i.o."
    * target[0]
      * code = #698807007
      * display = "Urapidil"
      * equivalence = #wider
      * comment = "Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
  * element[+]
    * code = #1502iv
    * display = "Glyceroltrinitrat i.v."
    * target[0]
      * code = #387404004
      * display = "Nitroglycerin"
      * equivalence = #wider
  * element[+]
    * code = #1502io
    * display = "Glyceroltrinitrat i.o."
    * target[0]
      * code = #387404004
      * display = "Nitroglycerin"
      * equivalence = #wider
  * element[+]
    * code = #1502sl
    * display = "Glyceroltrinitrat sublingual/bukkal"
    * target[0]
      * code = #387404004
      * display = "Nitroglycerin"
      * equivalence = #wider
  * element[+]
    * code = #1503iv
    * display = "Clonidin i.v."
    * target[0]
      * code = #372805007
      * display = "Clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1503io
    * display = "Clonidin i.o."
    * target[0]
      * code = #372805007
      * display = "Clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1503po
    * display = "Clonidin oral"
    * target[0]
      * code = #372805007
      * display = "Clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1597xx
    * display = "vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #372586001
      * display = "Hypotensive agent"
      * equivalence = #wider
  * element[+]
    * code = #1598iv
    * display = "sonstiges Antihypertensivum/Vasodilatans i.v."
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598io
    * display = "sonstiges Antihypertensivum/Vasodilatans i.o."
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598im
    * display = "sonstiges Antihypertensivum/Vasodilatans i.m."
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598sc
    * display = "sonstiges Antihypertensivum/Vasodilatans s.c."
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598nl
    * display = "sonstiges Antihypertensivum/Vasodilatans nasal"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598ih
    * display = "sonstiges Antihypertensivum/Vasodilatans inhalativ"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598po
    * display = "sonstiges Antihypertensivum/Vasodilatans oral"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598sl
    * display = "sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598rl
    * display = "sonstiges Antihypertensivum/Vasodilatans rektal"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1598td
    * display = "sonstiges Antihypertensivum/Vasodilatans transdermal"
    * target[0]
      * code = #372787008
      * display = "Vasodilator"
      * equivalence = #wider
  * element[+]
    * code = #1601iv
    * display = "Salbutamol i.v."
    * target[0]
      * code = #372897005
      * display = "Albuterol"
      * equivalence = #wider
  * element[+]
    * code = #1601io
    * display = "Salbutamol i.o."
    * target[0]
      * code = #372897005
      * display = "Albuterol"
      * equivalence = #wider
  * element[+]
    * code = #1601ih
    * display = "Salbutamol inhalativ"
    * target[0]
      * code = #372897005
      * display = "Albuterol"
      * equivalence = #wider
  * element[+]
    * code = #1602iv
    * display = "Reproterol i.v."
    * target[0]
      * code = #396465005
      * display = "Reproterol"
      * equivalence = #wider
  * element[+]
    * code = #1602io
    * display = "Reproterol i.o."
    * target[0]
      * code = #396465005
      * display = "Reproterol"
      * equivalence = #wider
  * element[+]
    * code = #1602ih
    * display = "Reproterol inhalativ"
    * target[0]
      * code = #396465005
      * display = "Reproterol"
      * equivalence = #wider
  * element[+]
    * code = #1603iv
    * display = "Ipratropiumbromid i.v."
    * target[0]
      * code = #386881005
      * display = "Ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603io
    * display = "Ipratropiumbromid i.o."
    * target[0]
      * code = #386881005
      * display = "Ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603im
    * display = "Ipratropiumbromid i.m."
    * target[0]
      * code = #386881005
      * display = "Ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603sc
    * display = "Ipratropiumbromid s.c."
    * target[0]
      * code = #386881005
      * display = "Ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603ih
    * display = "Ipratropiumbromid inhalativ"
    * target[0]
      * code = #386881005
      * display = "Ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1604iv
    * display = "Theophyllin i.v."
    * target[0]
      * code = #372810006
      * display = "Theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1604io
    * display = "Theophyllin i.o."
    * target[0]
      * code = #372810006
      * display = "Theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1604po
    * display = "Theophyllin oral"
    * target[0]
      * code = #372810006
      * display = "Theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1697xx
    * display = "vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698iv
    * display = "sonstiges Bronchodilatans i.v."
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698io
    * display = "sonstiges Bronchodilatans i.o."
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698im
    * display = "sonstiges Bronchodilatans i.m."
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698sc
    * display = "sonstiges Bronchodilatans s.c."
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698nl
    * display = "sonstiges Bronchodilatans nasal"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698ih
    * display = "sonstiges Bronchodilatans inhalativ"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698po
    * display = "sonstiges Bronchodilatans oral"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698sl
    * display = "sonstiges Bronchodilatans sublingual/bukkal"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698rl
    * display = "sonstiges Bronchodilatans rektal"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1698td
    * display = "sonstiges Bronchodilatans transdermal"
    * target[0]
      * code = #372580007
      * display = "Bronchodilator"
      * equivalence = #wider
  * element[+]
    * code = #1701iv
    * display = "Furosemid i.v."
    * target[0]
      * code = #387475002
      * display = "Furosemide"
      * equivalence = #wider
  * element[+]
    * code = #1701io
    * display = "Furosemid i.o."
    * target[0]
      * code = #387475002
      * display = "Furosemide"
      * equivalence = #wider
  * element[+]
    * code = #1797xx
    * display = "vorbehandelt mit Diuretika (sämtliche Applikationsformen)"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798iv
    * display = "sonstiges Diuretikum i.v."
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798io
    * display = "sonstiges Diuretikum i.o."
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798im
    * display = "sonstiges Diuretikum i.m."
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798sc
    * display = "sonstiges Diuretikum s.c."
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798nl
    * display = "sonstiges Diuretikum nasal"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798ih
    * display = "sonstiges Diuretikum inhalativ"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798po
    * display = "sonstiges Diuretikum oral"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798sl
    * display = "sonstiges Diuretikum sublingual/bukkal"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798rl
    * display = "sonstiges Diuretikum rektal"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1798td
    * display = "sonstiges Diuretikum transdermal"
    * target[0]
      * code = #372695000
      * display = "Diuretic"
      * equivalence = #wider
  * element[+]
    * code = #1801iv
    * display = "Epinephrin i.v."
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1801io
    * display = "Epinephrin i.o."
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1801im
    * display = "Epinephrin i.m."
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1801sc
    * display = "Epinephrin s.c."
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1801nl
    * display = "Epinephrin nasal"
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1801ih
    * display = "Epinephrin inhalativ"
    * target[0]
      * code = #387362001
      * display = "Epinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1802iv
    * display = "Norepinephrin i.v."
    * target[0]
      * code = #45555007
      * display = "Norepinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1802io
    * display = "Norepinephrin i.o."
    * target[0]
      * code = #45555007
      * display = "Norepinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1803iv
    * display = "Cafedrin/Theoadrenalin i.v."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen eigenen Begriff für Cafedrin/Theodrenalin; Zuordnung zur Stoffklasse der Katecholamine."
  * element[+]
    * code = #1803io
    * display = "Cafedrin/Theoadrenalin i.o."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
      * comment = "SNOMED CT enthält keinen eigenen Begriff für Cafedrin/Theodrenalin; Zuordnung zur Stoffklasse der Katecholamine."
  * element[+]
    * code = #1804iv
    * display = "Dobutamin i.v."
    * target[0]
      * code = #387145002
      * display = "Dobutamine"
      * equivalence = #wider
  * element[+]
    * code = #1804io
    * display = "Dobutamin i.o."
    * target[0]
      * code = #387145002
      * display = "Dobutamine"
      * equivalence = #wider
  * element[+]
    * code = #1805iv
    * display = "Vasopressin i.v."
    * target[0]
      * code = #77671006
      * display = "Antidiuretic hormone"
      * equivalence = #wider
  * element[+]
    * code = #1805io
    * display = "Vasopressin i.o."
    * target[0]
      * code = #77671006
      * display = "Antidiuretic hormone"
      * equivalence = #wider
  * element[+]
    * code = #1897xx
    * display = "vorbehandelt mit Katecholaminen (sämtliche Applikationsformen)"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898iv
    * display = "sonstige Katecholamine i.v."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898io
    * display = "sonstige Katecholamine i.o."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898im
    * display = "sonstige Katecholamine i.m."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898sc
    * display = "sonstige Katecholamine s.c."
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898nl
    * display = "sonstige Katecholamine nasal"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898ih
    * display = "sonstige Katecholamine inhalativ"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898po
    * display = "sonstige Katecholamine oral"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898sl
    * display = "sonstige Katecholamine sublingual/bukkal"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898rl
    * display = "sonstige Katecholamine rektal"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1898td
    * display = "sonstige Katecholamine transdermal"
    * target[0]
      * code = #34582008
      * display = "Catecholamine"
      * equivalence = #wider
  * element[+]
    * code = #1901iv
    * display = "Dexametason i.v."
    * target[0]
      * code = #372584003
      * display = "Dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1901io
    * display = "Dexametason i.o."
    * target[0]
      * code = #372584003
      * display = "Dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1901ih
    * display = "Dexametason inhalativ"
    * target[0]
      * code = #372584003
      * display = "Dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1902iv
    * display = "Methyl-/Prednisolon i.v."
    * target[0]
      * code = #116593003
      * display = "Methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
    * target[+]
      * code = #116601002
      * display = "Prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
  * element[+]
    * code = #1902io
    * display = "Methyl-/Prednisolon i.o."
    * target[0]
      * code = #116593003
      * display = "Methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
    * target[+]
      * code = #116601002
      * display = "Prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
  * element[+]
    * code = #1902ih
    * display = "Methyl-/Prednisolon inhalativ"
    * target[0]
      * code = #116593003
      * display = "Methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
    * target[+]
      * code = #116601002
      * display = "Prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
  * element[+]
    * code = #1902rl
    * display = "Methyl-/Prednisolon rektal"
    * target[0]
      * code = #116593003
      * display = "Methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
    * target[+]
      * code = #116601002
      * display = "Prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; zwei SNOMED-CT-Ziele."
  * element[+]
    * code = #1997xx
    * display = "vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen)"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998iv
    * display = "sonstiges Corticoid i.v."
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998io
    * display = "sonstiges Corticoid i.o."
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998im
    * display = "sonstiges Corticoid i.m."
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998sc
    * display = "sonstiges Corticoid s.c."
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998nl
    * display = "sonstiges Corticoid nasal"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998ih
    * display = "sonstiges Corticoid inhalativ"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998po
    * display = "sonstiges Corticoid oral"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998sl
    * display = "sonstiges Corticoid sublingual/bukkal"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998rl
    * display = "sonstiges Corticoid rektal"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #1998td
    * display = "sonstiges Corticoid transdermal"
    * target[0]
      * code = #419933005
      * display = "Glucocorticoid"
      * equivalence = #wider
  * element[+]
    * code = #2001iv
    * display = "Suxamethonium i.v."
    * target[0]
      * code = #372724004
      * display = "Succinylcholine"
      * equivalence = #wider
  * element[+]
    * code = #2001io
    * display = "Suxamethonium i.o."
    * target[0]
      * code = #372724004
      * display = "Succinylcholine"
      * equivalence = #wider
  * element[+]
    * code = #2001im
    * display = "Suxamethonium i.m."
    * target[0]
      * code = #372724004
      * display = "Succinylcholine"
      * equivalence = #wider
  * element[+]
    * code = #2002iv
    * display = "Rocuronium i.v."
    * target[0]
      * code = #372494005
      * display = "Rocuronium"
      * equivalence = #wider
  * element[+]
    * code = #2002io
    * display = "Rocuronium i.o."
    * target[0]
      * code = #372494005
      * display = "Rocuronium"
      * equivalence = #wider
  * element[+]
    * code = #2097xx
    * display = "vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098iv
    * display = "sonstiges Muskelrelaxans i.v."
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098io
    * display = "sonstiges Muskelrelaxans i.o."
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098im
    * display = "sonstiges Muskelrelaxans i.m."
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098sc
    * display = "sonstiges Muskelrelaxans s.c."
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098nl
    * display = "sonstiges Muskelrelaxans nasal"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098ih
    * display = "sonstiges Muskelrelaxans inhalativ"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098po
    * display = "sonstiges Muskelrelaxans oral"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098sl
    * display = "sonstiges Muskelrelaxans sublingual/bukkal"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098rl
    * display = "sonstiges Muskelrelaxans rektal"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2098td
    * display = "sonstiges Muskelrelaxans transdermal"
    * target[0]
      * code = #372666009
      * display = "Skeletal muscle relaxant"
      * equivalence = #wider
  * element[+]
    * code = #2101iv
    * display = "Etomidat i.v."
    * target[0]
      * code = #387218008
      * display = "Etomidate"
      * equivalence = #wider
  * element[+]
    * code = #2101io
    * display = "Etomidat i.o."
    * target[0]
      * code = #387218008
      * display = "Etomidate"
      * equivalence = #wider
  * element[+]
    * code = #2102iv
    * display = "Propofol i.v."
    * target[0]
      * code = #387423006
      * display = "Propofol"
      * equivalence = #wider
  * element[+]
    * code = #2102io
    * display = "Propofol i.o."
    * target[0]
      * code = #387423006
      * display = "Propofol"
      * equivalence = #wider
  * element[+]
    * code = #2103iv
    * display = "Thiopental i.v."
    * target[0]
      * code = #412605006
      * display = "Thiopental"
      * equivalence = #wider
  * element[+]
    * code = #2103io
    * display = "Thiopental i.o."
    * target[0]
      * code = #412605006
      * display = "Thiopental"
      * equivalence = #wider
  * element[+]
    * code = #2197xx
    * display = "vorbehandelt mit Narkotika (sämtliche Applikationsformen)"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198iv
    * display = "sonstiges Narkotikum i.v."
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198io
    * display = "sonstiges Narkotikum i.o."
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198im
    * display = "sonstiges Narkotikum i.m."
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198sc
    * display = "sonstiges Narkotikum s.c."
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198nl
    * display = "sonstiges Narkotikum nasal"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198ih
    * display = "sonstiges Narkotikum inhalativ"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198po
    * display = "sonstiges Narkotikum oral"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198sl
    * display = "sonstiges Narkotikum sublingual/bukkal"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198rl
    * display = "sonstiges Narkotikum rektal"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2198td
    * display = "sonstiges Narkotikum transdermal"
    * target[0]
      * code = #373288007
      * display = "General anesthetic"
      * equivalence = #wider
  * element[+]
    * code = #2201iv
    * display = "Haloperidol i.v."
    * target[0]
      * code = #386837002
      * display = "Haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2201io
    * display = "Haloperidol i.o."
    * target[0]
      * code = #386837002
      * display = "Haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2201im
    * display = "Haloperidol i.m."
    * target[0]
      * code = #386837002
      * display = "Haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2202iv
    * display = "Promethazin i.v."
    * target[0]
      * code = #372871004
      * display = "Promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2202io
    * display = "Promethazin i.o."
    * target[0]
      * code = #372871004
      * display = "Promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2202im
    * display = "Promethazin i.m."
    * target[0]
      * code = #372871004
      * display = "Promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2297xx
    * display = "vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen)"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298iv
    * display = "sonstige Psychopharmaka i.v."
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298io
    * display = "sonstige Psychopharmaka i.o."
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298im
    * display = "sonstige Psychopharmaka i.m."
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298sc
    * display = "sonstige Psychopharmaka s.c."
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298nl
    * display = "sonstige Psychopharmaka nasal"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298ih
    * display = "sonstige Psychopharmaka inhalativ"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298po
    * display = "sonstige Psychopharmaka oral"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298sl
    * display = "sonstige Psychopharmaka sublingual/bukkal"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298rl
    * display = "sonstige Psychopharmaka rektal"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2298td
    * display = "sonstige Psychopharmaka transdermal"
    * target[0]
      * code = #372482001
      * display = "Anti-psychotic agent"
      * equivalence = #wider
  * element[+]
    * code = #2301iv
    * display = "UF Heparin i.v."
    * target[0]
      * code = #372877000
      * display = "Heparin"
      * equivalence = #wider
  * element[+]
    * code = #2301io
    * display = "UF Heparin i.o."
    * target[0]
      * code = #372877000
      * display = "Heparin"
      * equivalence = #wider
  * element[+]
    * code = #2301sc
    * display = "UF Heparin s.c."
    * target[0]
      * code = #372877000
      * display = "Heparin"
      * equivalence = #wider
  * element[+]
    * code = #2302sc
    * display = "NM Heparin s.c."
    * target[0]
      * code = #372877000
      * display = "Heparin"
      * equivalence = #wider
  * element[+]
    * code = #2397xx
    * display = "vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen)"
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2398iv
    * display = "sonstige Antikoagulanzien i.v."
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2398io
    * display = "sonstige Antikoagulanzien i.o."
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2398im
    * display = "sonstige Antikoagulanzien i.m."
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2398sc
    * display = "sonstige Antikoagulanzien s.c."
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2398po
    * display = "sonstige Antikoagulanzien oral"
    * target[0]
      * code = #372862008
      * display = "Anticoagulant"
      * equivalence = #wider
  * element[+]
    * code = #2401iv
    * display = "Acetylsalicylsäure i.v."
    * target[0]
      * code = #387458008
      * display = "Aspirin"
      * equivalence = #wider
  * element[+]
    * code = #2401io
    * display = "Acetylsalicylsäure i.o."
    * target[0]
      * code = #387458008
      * display = "Aspirin"
      * equivalence = #wider
  * element[+]
    * code = #2401po
    * display = "Acetylsalicylsäure oral"
    * target[0]
      * code = #387458008
      * display = "Aspirin"
      * equivalence = #wider
  * element[+]
    * code = #2402iv
    * display = "Clopidogrel o.a. i.v."
    * target[0]
      * code = #386952008
      * display = "Clopidogrel"
      * equivalence = #wider
  * element[+]
    * code = #2402io
    * display = "Clopidogrel o.a. i.o."
    * target[0]
      * code = #386952008
      * display = "Clopidogrel"
      * equivalence = #wider
  * element[+]
    * code = #2402po
    * display = "Clopidogrel o.a. oral"
    * target[0]
      * code = #386952008
      * display = "Clopidogrel"
      * equivalence = #wider
  * element[+]
    * code = #2497xx
    * display = "vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen)"
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498iv
    * display = "sonstige TZ-Aggregationshemmer i.v."
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498io
    * display = "sonstige TZ-Aggregationshemmer i.o."
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498im
    * display = "sonstige TZ-Aggregationshemmer i.m."
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498sc
    * display = "sonstige TZ-Aggregationshemmer s.c."
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498po
    * display = "sonstige TZ-Aggregationshemmer oral"
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2498sl
    * display = "sonstige TZ-Aggregationshemmer sublingual/bukkal"
    * target[0]
      * code = #771452004
      * display = "Platelet aggregation inhibitor"
      * equivalence = #wider
  * element[+]
    * code = #2601iv
    * display = "Tenecteplase i.v."
    * target[0]
      * code = #387066007
      * display = "Tenecteplase"
      * equivalence = #wider
  * element[+]
    * code = #2601io
    * display = "Tenecteplase i.o."
    * target[0]
      * code = #387066007
      * display = "Tenecteplase"
      * equivalence = #wider
  * element[+]
    * code = #2602iv
    * display = "Alteplase i.v."
    * target[0]
      * code = #387152000
      * display = "Alteplase"
      * equivalence = #wider
  * element[+]
    * code = #2602io
    * display = "Alteplase i.o."
    * target[0]
      * code = #387152000
      * display = "Alteplase"
      * equivalence = #wider
  * element[+]
    * code = #2603iv
    * display = "Reteplase i.v."
    * target[0]
      * code = #386957002
      * display = "Reteplase"
      * equivalence = #wider
  * element[+]
    * code = #2603io
    * display = "Reteplase i.o."
    * target[0]
      * code = #386957002
      * display = "Reteplase"
      * equivalence = #wider
  * element[+]
    * code = #2697xx
    * display = "vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen)"
    * target[0]
      * code = #372742009
      * display = "Thrombolytic agent"
      * equivalence = #wider
  * element[+]
    * code = #2698iv
    * display = "sonstiges Thrombolytikum i.v."
    * target[0]
      * code = #372742009
      * display = "Thrombolytic agent"
      * equivalence = #wider
  * element[+]
    * code = #2698io
    * display = "sonstiges Thrombolytikum i.o."
    * target[0]
      * code = #372742009
      * display = "Thrombolytic agent"
      * equivalence = #wider
  * element[+]
    * code = #2698im
    * display = "sonstiges Thrombolytikum i.m."
    * target[0]
      * code = #372742009
      * display = "Thrombolytic agent"
      * equivalence = #wider
  * element[+]
    * code = #2698sc
    * display = "sonstiges Thrombolytikum s.c."
    * target[0]
      * code = #372742009
      * display = "Thrombolytic agent"
      * equivalence = #wider
  * element[+]
    * code = #2501iv
    * display = "Glukose i.v."
    * target[0]
      * code = #67079006
      * display = "Glucose"
      * equivalence = #wider
  * element[+]
    * code = #2501io
    * display = "Glukose i.o."
    * target[0]
      * code = #67079006
      * display = "Glucose"
      * equivalence = #wider
  * element[+]
    * code = #2501po
    * display = "Glukose oral"
    * target[0]
      * code = #67079006
      * display = "Glucose"
      * equivalence = #wider
  * element[+]
    * code = #2502iv
    * display = "H1 Blocker (z.B. Dimetinden) i.v."
    * target[0]
      * code = #373228009
      * display = "Histamine H1 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2502io
    * display = "H1 Blocker (z.B. Dimetinden) i.o."
    * target[0]
      * code = #373228009
      * display = "Histamine H1 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2502po
    * display = "H1 Blocker (z.B. Dimetinden) oral"
    * target[0]
      * code = #373228009
      * display = "Histamine H1 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2503iv
    * display = "H2 Blocker (z.B. Ranitidin) i.v."
    * target[0]
      * code = #372524001
      * display = "Histamine H2 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2503io
    * display = "H2 Blocker (z.B. Ranitidin) i.o."
    * target[0]
      * code = #372524001
      * display = "Histamine H2 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2503po
    * display = "H2 Blocker (z.B. Ranitidin) oral"
    * target[0]
      * code = #372524001
      * display = "Histamine H2 receptor antagonist"
      * equivalence = #wider
  * element[+]
    * code = #2504iv
    * display = "Butylscopolamin i.v."
    * target[0]
      * code = #1156229000
      * display = "Butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2504io
    * display = "Butylscopolamin i.o."
    * target[0]
      * code = #1156229000
      * display = "Butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2504po
    * display = "Butylscopolamin oral"
    * target[0]
      * code = #1156229000
      * display = "Butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2505iv
    * display = "Antibiotikum (z. B. Ceftriaxon) i.v."
    * target[0]
      * code = #768681000
      * display = "Antibacterial"
      * equivalence = #wider
      * comment = "Sammelzuordnung für Antibiotika; MIND nennt beispielhaft Ceftriaxon."
  * element[+]
    * code = #2505io
    * display = "Antibiotikum (z. B. Ceftriaxon) i.o."
    * target[0]
      * code = #768681000
      * display = "Antibacterial"
      * equivalence = #wider
      * comment = "Sammelzuordnung für Antibiotika; MIND nennt beispielhaft Ceftriaxon."
  * element[+]
    * code = #2505po
    * display = "Antibiotikum (z. B. Ceftriaxon) oral"
    * target[0]
      * code = #768681000
      * display = "Antibacterial"
      * equivalence = #wider
      * comment = "Sammelzuordnung für Antibiotika; MIND nennt beispielhaft Ceftriaxon."
  * element[+]
    * code = #2506iv
    * display = "Biperiden i.v."
    * target[0]
      * code = #387359004
      * display = "Biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2506io
    * display = "Biperiden i.o."
    * target[0]
      * code = #387359004
      * display = "Biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2506po
    * display = "Biperiden oral"
    * target[0]
      * code = #387359004
      * display = "Biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2507iv
    * display = "Oxytocin i.v."
    * target[0]
      * code = #112115002
      * display = "Oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2507io
    * display = "Oxytocin i.o."
    * target[0]
      * code = #112115002
      * display = "Oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2507nl
    * display = "Oxytocin nasal"
    * target[0]
      * code = #112115002
      * display = "Oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2508iv
    * display = "Fenoterol (als Tokolytikum) i.v."
    * target[0]
      * code = #395976006
      * display = "Fenoterol"
      * equivalence = #wider
  * element[+]
    * code = #2508io
    * display = "Fenoterol (als Tokolytikum) i.o."
    * target[0]
      * code = #395976006
      * display = "Fenoterol"
      * equivalence = #wider
  * element[+]
    * code = #2508ih
    * display = "Fenoterol (als Tokolytikum) inhalativ"
    * target[0]
      * code = #395976006
      * display = "Fenoterol"
      * equivalence = #wider
  * element[+]
    * code = #2509iv
    * display = "Kaliumchlorid i.v."
    * target[0]
      * code = #8631001
      * display = "Potassium chloride"
      * equivalence = #wider
  * element[+]
    * code = #2509io
    * display = "Kaliumchlorid i.o."
    * target[0]
      * code = #8631001
      * display = "Potassium chloride"
      * equivalence = #wider
  * element[+]
    * code = #2509po
    * display = "Kaliumchlorid oral"
    * target[0]
      * code = #8631001
      * display = "Potassium chloride"
      * equivalence = #wider
  * element[+]
    * code = #2510iv
    * display = "Calciumgluconat i.v."
    * target[0]
      * code = #387292008
      * display = "Calcium gluconate"
      * equivalence = #wider
  * element[+]
    * code = #2510io
    * display = "Calciumgluconat i.o."
    * target[0]
      * code = #387292008
      * display = "Calcium gluconate"
      * equivalence = #wider
  * element[+]
    * code = #2510td
    * display = "Calciumgluconat transdermal"
    * target[0]
      * code = #387292008
      * display = "Calcium gluconate"
      * equivalence = #wider
  * element[+]
    * code = #2511iv
    * display = "Magnesiumsulfat i.v."
    * target[0]
      * code = #387202002
      * display = "Magnesium sulfate"
      * equivalence = #wider
  * element[+]
    * code = #2511io
    * display = "Magnesiumsulfat i.o."
    * target[0]
      * code = #387202002
      * display = "Magnesium sulfate"
      * equivalence = #wider
  * element[+]
    * code = #2512iv
    * display = "Insulin i.v."
    * target[0]
      * code = #67866001
      * display = "Insulin"
      * equivalence = #wider
  * element[+]
    * code = #2512io
    * display = "Insulin i.o."
    * target[0]
      * code = #67866001
      * display = "Insulin"
      * equivalence = #wider
  * element[+]
    * code = #2512sc
    * display = "Insulin s.c."
    * target[0]
      * code = #67866001
      * display = "Insulin"
      * equivalence = #wider
  * element[+]
    * code = #2513iv
    * display = "Tranexamsäure i.v."
    * target[0]
      * code = #386960009
      * display = "Tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2513io
    * display = "Tranexamsäure i.o."
    * target[0]
      * code = #386960009
      * display = "Tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2513nl
    * display = "Tranexamsäure nasal"
    * target[0]
      * code = #386960009
      * display = "Tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2514iv
    * display = "Natriumhydrogencarbonat i.v."
    * target[0]
      * code = #387319002
      * display = "Sodium bicarbonate"
      * equivalence = #wider
  * element[+]
    * code = #2514io
    * display = "Natriumhydrogencarbonat i.o."
    * target[0]
      * code = #387319002
      * display = "Sodium bicarbonate"
      * equivalence = #wider
  * element[+]
    * code = #2515iv
    * display = "Erythrozytenkonzentrat i.v."
    * target[0]
      * code = #431069006
      * display = "Packed red blood cells"
      * equivalence = #wider
  * element[+]
    * code = #2515io
    * display = "Erythrozytenkonzentrat i.o."
    * target[0]
      * code = #431069006
      * display = "Packed red blood cells"
      * equivalence = #wider
  * element[+]
    * code = #2516iv
    * display = "FFP i.v."
    * target[0]
      * code = #346447007
      * display = "Fresh frozen plasma"
      * equivalence = #wider
  * element[+]
    * code = #2516io
    * display = "FFP i.o."
    * target[0]
      * code = #346447007
      * display = "Fresh frozen plasma"
      * equivalence = #wider
  * element[+]
    * code = #2517iv
    * display = "PPSB i.v."
    * target[0]
      * code = #54144004
      * display = "Factor IX complex"
      * equivalence = #wider
      * comment = "PPSB entspricht dem Prothrombinkomplex; SNOMED-CT-Begriff „Factor IX complex“."
  * element[+]
    * code = #2517io
    * display = "PPSB i.o."
    * target[0]
      * code = #54144004
      * display = "Factor IX complex"
      * equivalence = #wider
      * comment = "PPSB entspricht dem Prothrombinkomplex; SNOMED-CT-Begriff „Factor IX complex“."
  * element[+]
    * code = #2518iv
    * display = "Fibronogen i.v."
    * target[0]
      * code = #23295004
      * display = "Coagulation factor I"
      * equivalence = #wider
  * element[+]
    * code = #2518io
    * display = "Fibronogen i.o."
    * target[0]
      * code = #23295004
      * display = "Coagulation factor I"
      * equivalence = #wider
  * element[+]
    * code = #2519iv
    * display = "Lyoplasma i.v."
    * target[0]
      * code = #84879009
      * display = "Human plasma, blood product"
      * equivalence = #wider
      * comment = "Lyoplasma ist gefriergetrocknetes Humanplasma; Zuordnung zu Humanplasma."
  * element[+]
    * code = #2519io
    * display = "Lyoplasma i.o."
    * target[0]
      * code = #84879009
      * display = "Human plasma, blood product"
      * equivalence = #wider
      * comment = "Lyoplasma ist gefriergetrocknetes Humanplasma; Zuordnung zu Humanplasma."
  * element[+]
    * code = #2520iv
    * display = "Thiamin i.v."
    * target[0]
      * code = #259659006
      * display = "Thiamine"
      * equivalence = #wider
  * element[+]
    * code = #2520io
    * display = "Thiamin i.o."
    * target[0]
      * code = #259659006
      * display = "Thiamine"
      * equivalence = #wider
  * element[+]
    * code = #2521po
    * display = "Simethicon oral"
    * target[0]
      * code = #387442005
      * display = "Simethicone"
      * equivalence = #wider
  * element[+]
    * code = #2522nl
    * display = "abschwellende Nasentropfen (z.B. Xylometazolin) nasal"
    * target[0]
      * code = #372841007
      * display = "Xylometazoline"
      * equivalence = #wider
  * element[+]
    * code = #2597xx
    * display = "vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen)"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598iv
    * display = "sonstige Medikamente i.v."
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598io
    * display = "sonstige Medikamente i.o."
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598im
    * display = "sonstige Medikamente i.m."
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598sc
    * display = "sonstige Medikamente s.c."
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598nl
    * display = "sonstige Medikamente nasal"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598ih
    * display = "sonstige Medikamente inhalativ"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598po
    * display = "sonstige Medikamente oral"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598sl
    * display = "sonstige Medikamente sublingual/bukkal"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598rl
    * display = "sonstige Medikamente rektal"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
  * element[+]
    * code = #2598td
    * display = "sonstige Medikamente transdermal"
    * target[0]
      * code = #373873005
      * display = "Pharmaceutical / biologic product"
      * equivalence = #wider
      * comment = "Sammelzuordnung für sonstige Medikamente ohne spezifischen Wirkstoffbegriff."
* group[1]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-medikamente"
  * target = "http://fhir.de/CodeSystem/bfarm/atc"
  * element[0]
    * code = #1001iv
    * display = "Fentanyl i.v."
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001io
    * display = "Fentanyl i.o."
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001im
    * display = "Fentanyl i.m."
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001sc
    * display = "Fentanyl s.c."
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001nl
    * display = "Fentanyl nasal"
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001sl
    * display = "Fentanyl sublingual/bukkal"
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1001td
    * display = "Fentanyl transdermal"
    * target[0]
      * code = #N02AB03
      * display = "fentanyl"
      * equivalence = #wider
  * element[+]
    * code = #1002iv
    * display = "Morphin i.v."
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002io
    * display = "Morphin i.o."
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002im
    * display = "Morphin i.m."
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002sc
    * display = "Morphin s.c."
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002nl
    * display = "Morphin nasal"
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002po
    * display = "Morphin oral"
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1002td
    * display = "Morphin transdermal"
    * target[0]
      * code = #N02AA01
      * display = "morphine"
      * equivalence = #wider
  * element[+]
    * code = #1003iv
    * display = "Piritramid i.v."
    * target[0]
      * code = #N02AC03
      * display = "piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003io
    * display = "Piritramid i.o."
    * target[0]
      * code = #N02AC03
      * display = "piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003im
    * display = "Piritramid i.m."
    * target[0]
      * code = #N02AC03
      * display = "piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1003sc
    * display = "Piritramid s.c."
    * target[0]
      * code = #N02AC03
      * display = "piritramide"
      * equivalence = #wider
  * element[+]
    * code = #1004iv
    * display = "Sufentanil i.v."
    * target[0]
      * code = #N01AH03
      * display = "sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004io
    * display = "Sufentanil i.o."
    * target[0]
      * code = #N01AH03
      * display = "sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004nl
    * display = "Sufentanil nasal"
    * target[0]
      * code = #N01AH03
      * display = "sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1004sl
    * display = "Sufentanil sublingual/bukkal"
    * target[0]
      * code = #N01AH03
      * display = "sufentanil"
      * equivalence = #wider
  * element[+]
    * code = #1005iv
    * display = "anderes Opioid i.v."
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005io
    * display = "anderes Opioid i.o."
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005im
    * display = "anderes Opioid i.m."
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005sc
    * display = "anderes Opioid s.c."
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005nl
    * display = "anderes Opioid nasal"
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005po
    * display = "anderes Opioid oral"
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005sl
    * display = "anderes Opioid sublingual/bukkal"
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005rl
    * display = "anderes Opioid rektal"
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1005td
    * display = "anderes Opioid transdermal"
    * target[0]
      * code = #N02A
      * display = "OPIOIDS"
      * equivalence = #wider
      * comment = "ATC N02A als Sammelgruppe für Opioide."
  * element[+]
    * code = #1006iv
    * display = "Metamizol i.v."
    * target[0]
      * code = #N02BB02
      * display = "metamizole sodium"
      * equivalence = #wider
  * element[+]
    * code = #1006io
    * display = "Metamizol i.o."
    * target[0]
      * code = #N02BB02
      * display = "metamizole sodium"
      * equivalence = #wider
  * element[+]
    * code = #1006po
    * display = "Metamizol oral"
    * target[0]
      * code = #N02BB02
      * display = "metamizole sodium"
      * equivalence = #wider
  * element[+]
    * code = #1007iv
    * display = "Paracetamol i.v."
    * target[0]
      * code = #N02BE01
      * display = "paracetamol"
      * equivalence = #wider
  * element[+]
    * code = #1007io
    * display = "Paracetamol i.o."
    * target[0]
      * code = #N02BE01
      * display = "paracetamol"
      * equivalence = #wider
  * element[+]
    * code = #1007po
    * display = "Paracetamol oral"
    * target[0]
      * code = #N02BE01
      * display = "paracetamol"
      * equivalence = #wider
  * element[+]
    * code = #1007rl
    * display = "Paracetamol rektal"
    * target[0]
      * code = #N02BE01
      * display = "paracetamol"
      * equivalence = #wider
  * element[+]
    * code = #1008iv
    * display = "Oxycodon i.v."
    * target[0]
      * code = #N02AA05
      * display = "oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008io
    * display = "Oxycodon i.o."
    * target[0]
      * code = #N02AA05
      * display = "oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008sc
    * display = "Oxycodon s.c."
    * target[0]
      * code = #N02AA05
      * display = "oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008po
    * display = "Oxycodon oral"
    * target[0]
      * code = #N02AA05
      * display = "oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1008sl
    * display = "Oxycodon sublingual/bukkal"
    * target[0]
      * code = #N02AA05
      * display = "oxycodone"
      * equivalence = #wider
  * element[+]
    * code = #1009iv
    * display = "Ketamin/Esketamin i.v."
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009io
    * display = "Ketamin/Esketamin i.o."
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009im
    * display = "Ketamin/Esketamin i.m."
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009sc
    * display = "Ketamin/Esketamin s.c."
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009nl
    * display = "Ketamin/Esketamin nasal"
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009ih
    * display = "Ketamin/Esketamin inhalativ"
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1009rl
    * display = "Ketamin/Esketamin rektal"
    * target[0]
      * code = #N01AX
      * display = "Other general anesthetics"
      * equivalence = #wider
  * element[+]
    * code = #1010iv
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) i.v."
    * target[0]
      * code = #M01A
      * display = "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS"
      * equivalence = #wider
      * comment = "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
  * element[+]
    * code = #1010io
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) i.o."
    * target[0]
      * code = #M01A
      * display = "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS"
      * equivalence = #wider
      * comment = "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
  * element[+]
    * code = #1010po
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) oral"
    * target[0]
      * code = #M01A
      * display = "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS"
      * equivalence = #wider
      * comment = "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
  * element[+]
    * code = #1010rl
    * display = "NSAID (z.B. Ibuprofen, Diclofenac) rektal"
    * target[0]
      * code = #M01A
      * display = "ANTIINFLAMMATORY AND ANTIRHEUMATIC PRODUCTS, NON-STEROIDS"
      * equivalence = #wider
      * comment = "ATC M01A als Sammelgruppe für nichtsteroidale Antirheumatika."
  * element[+]
    * code = #1011sc
    * display = "Lokalanästhetikum (z.B. Lidocain) s.c."
    * target[0]
      * code = #N01B
      * display = "ANESTHETICS, LOCAL"
      * equivalence = #wider
      * comment = "ATC N01B als Sammelgruppe für Lokalanästhetika."
  * element[+]
    * code = #1011td
    * display = "Lokalanästhetikum (z.B. Lidocain) transdermal"
    * target[0]
      * code = #N01B
      * display = "ANESTHETICS, LOCAL"
      * equivalence = #wider
      * comment = "ATC N01B als Sammelgruppe für Lokalanästhetika."
  * element[+]
    * code = #1097xx
    * display = "vorbehandelt mit Analgetika (sämtliche Applikationsformen)"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098iv
    * display = "sonstiges Analgetikum i.v."
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098io
    * display = "sonstiges Analgetikum i.o."
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098im
    * display = "sonstiges Analgetikum i.m."
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098sc
    * display = "sonstiges Analgetikum s.c."
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098nl
    * display = "sonstiges Analgetikum nasal"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098ih
    * display = "sonstiges Analgetikum inhalativ"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098po
    * display = "sonstiges Analgetikum oral"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098sl
    * display = "sonstiges Analgetikum sublingual/bukkal"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098rl
    * display = "sonstiges Analgetikum rektal"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1098td
    * display = "sonstiges Analgetikum transdermal"
    * target[0]
      * code = #N02
      * display = "ANALGESICS"
      * equivalence = #wider
  * element[+]
    * code = #1101iv
    * display = "Betablocker i.v."
    * target[0]
      * code = #C07
      * display = "BETA BLOCKING AGENTS"
      * equivalence = #wider
      * comment = "ATC C07 als Sammelgruppe für Betablocker."
  * element[+]
    * code = #1101io
    * display = "Betablocker i.o."
    * target[0]
      * code = #C07
      * display = "BETA BLOCKING AGENTS"
      * equivalence = #wider
      * comment = "ATC C07 als Sammelgruppe für Betablocker."
  * element[+]
    * code = #1101po
    * display = "Betablocker oral"
    * target[0]
      * code = #C07
      * display = "BETA BLOCKING AGENTS"
      * equivalence = #wider
      * comment = "ATC C07 als Sammelgruppe für Betablocker."
  * element[+]
    * code = #1102iv
    * display = "Amiodaron i.v."
    * target[0]
      * code = #C01BD01
      * display = "amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1102io
    * display = "Amiodaron i.o."
    * target[0]
      * code = #C01BD01
      * display = "amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1102po
    * display = "Amiodaron oral"
    * target[0]
      * code = #C01BD01
      * display = "amiodarone"
      * equivalence = #wider
  * element[+]
    * code = #1103iv
    * display = "Adenosin i.v."
    * target[0]
      * code = #C01EB10
      * display = "adenosine"
      * equivalence = #wider
  * element[+]
    * code = #1103io
    * display = "Adenosin i.o."
    * target[0]
      * code = #C01EB10
      * display = "adenosine"
      * equivalence = #wider
  * element[+]
    * code = #1104iv
    * display = "Atropin i.v."
    * target[0]
      * code = #A03BA01
      * display = "atropine"
      * equivalence = #wider
  * element[+]
    * code = #1104io
    * display = "Atropin i.o."
    * target[0]
      * code = #A03BA01
      * display = "atropine"
      * equivalence = #wider
  * element[+]
    * code = #1105iv
    * display = "Verapamil i.v."
    * target[0]
      * code = #C08DA01
      * display = "verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1105io
    * display = "Verapamil i.o."
    * target[0]
      * code = #C08DA01
      * display = "verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1105po
    * display = "Verapamil oral"
    * target[0]
      * code = #C08DA01
      * display = "verapamil"
      * equivalence = #wider
  * element[+]
    * code = #1106iv
    * display = "Ajmalin i.v."
    * target[0]
      * code = #C01BA05
      * display = "ajmaline"
      * equivalence = #wider
  * element[+]
    * code = #1106io
    * display = "Ajmalin i.o."
    * target[0]
      * code = #C01BA05
      * display = "ajmaline"
      * equivalence = #wider
  * element[+]
    * code = #1107iv
    * display = "Digitalisglykosid i.v."
    * target[0]
      * code = #C01AA
      * display = "Digitalis glycosides"
      * equivalence = #wider
      * comment = "ATC C01AA als Sammelgruppe für Digitalisglykoside."
  * element[+]
    * code = #1107io
    * display = "Digitalisglykosid i.o."
    * target[0]
      * code = #C01AA
      * display = "Digitalis glycosides"
      * equivalence = #wider
      * comment = "ATC C01AA als Sammelgruppe für Digitalisglykoside."
  * element[+]
    * code = #1108iv
    * display = "Lidocain i.v."
    * target[0]
      * code = #C01BB01
      * display = "lidocaine"
      * equivalence = #wider
  * element[+]
    * code = #1108io
    * display = "Lidocain i.o."
    * target[0]
      * code = #C01BB01
      * display = "lidocaine"
      * equivalence = #wider
  * element[+]
    * code = #1197xx
    * display = "vorbehandelt mit Antiarrhythmika (sämtliche Applikationsformen)"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198iv
    * display = "sonstiges Antiarrhythmikum i.v."
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198io
    * display = "sonstiges Antiarrhythmikum i.o."
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198im
    * display = "sonstiges Antiarrhythmikum i.m."
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198sc
    * display = "sonstiges Antiarrhythmikum s.c."
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198nl
    * display = "sonstiges Antiarrhythmikum nasal"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198ih
    * display = "sonstiges Antiarrhythmikum inhalativ"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198po
    * display = "sonstiges Antiarrhythmikum oral"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198sl
    * display = "sonstiges Antiarrhythmikum sublingual/bukkal"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198rl
    * display = "sonstiges Antiarrhythmikum rektal"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1198td
    * display = "sonstiges Antiarrhythmikum transdermal"
    * target[0]
      * code = #C01B
      * display = "ANTIARRHYTHMICS, CLASS I AND III"
      * equivalence = #wider
  * element[+]
    * code = #1201iv
    * display = "Flumazenil i.v."
    * target[0]
      * code = #V03AB25
      * display = "flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1201io
    * display = "Flumazenil i.o."
    * target[0]
      * code = #V03AB25
      * display = "flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1201nl
    * display = "Flumazenil nasal"
    * target[0]
      * code = #V03AB25
      * display = "flumazenil"
      * equivalence = #wider
  * element[+]
    * code = #1202po
    * display = "Carbo medicinalis (Kohle) oral"
    * target[0]
      * code = #A07BA01
      * display = "medicinal charcoal"
      * equivalence = #wider
  * element[+]
    * code = #1203iv
    * display = "Naloxon i.v."
    * target[0]
      * code = #V03AB15
      * display = "naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203io
    * display = "Naloxon i.o."
    * target[0]
      * code = #V03AB15
      * display = "naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203im
    * display = "Naloxon i.m."
    * target[0]
      * code = #V03AB15
      * display = "naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203sc
    * display = "Naloxon s.c."
    * target[0]
      * code = #V03AB15
      * display = "naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1203nl
    * display = "Naloxon nasal"
    * target[0]
      * code = #V03AB15
      * display = "naloxone"
      * equivalence = #wider
  * element[+]
    * code = #1204iv
    * display = "Physostigmin i.v."
    * target[0]
      * code = #V03AB19
      * display = "physostigmine"
      * equivalence = #wider
  * element[+]
    * code = #1204io
    * display = "Physostigmin i.o."
    * target[0]
      * code = #V03AB19
      * display = "physostigmine"
      * equivalence = #wider
  * element[+]
    * code = #1205iv
    * display = "Atropin (als Antidot) i.v."
    * target[0]
      * code = #A03BA01
      * display = "atropine"
      * equivalence = #wider
      * comment = "Atropin wird in der ATC unabhängig vom Anwendungsgrund als A03BA01 klassifiziert."
  * element[+]
    * code = #1205io
    * display = "Atropin (als Antidot) i.o."
    * target[0]
      * code = #A03BA01
      * display = "atropine"
      * equivalence = #wider
      * comment = "Atropin wird in der ATC unabhängig vom Anwendungsgrund als A03BA01 klassifiziert."
  * element[+]
    * code = #1206iv
    * display = "Obidoxim i.v."
    * target[0]
      * code = #V03AB13
      * display = "obidoxime"
      * equivalence = #wider
  * element[+]
    * code = #1206io
    * display = "Obidoxim i.o."
    * target[0]
      * code = #V03AB13
      * display = "obidoxime"
      * equivalence = #wider
  * element[+]
    * code = #1207iv
    * display = "Hydroxocobalamin i.v."
    * target[0]
      * code = #V03AB33
      * display = "hydroxocobalamin"
      * equivalence = #wider
  * element[+]
    * code = #1207io
    * display = "Hydroxocobalamin i.o."
    * target[0]
      * code = #V03AB33
      * display = "hydroxocobalamin"
      * equivalence = #wider
  * element[+]
    * code = #1208iv
    * display = "Natriumthiosulfat i.v."
    * target[0]
      * code = #V03AB06
      * display = "thiosulfate"
      * equivalence = #wider
  * element[+]
    * code = #1208io
    * display = "Natriumthiosulfat i.o."
    * target[0]
      * code = #V03AB06
      * display = "thiosulfate"
      * equivalence = #wider
  * element[+]
    * code = #1209iv
    * display = "4-Dimethylaminophenol (4-DMAP) i.v."
    * target[0]
      * code = #V03AB27
      * display = "4-dimethylaminophenol"
      * equivalence = #wider
  * element[+]
    * code = #1209io
    * display = "4-Dimethylaminophenol (4-DMAP) i.o."
    * target[0]
      * code = #V03AB27
      * display = "4-dimethylaminophenol"
      * equivalence = #wider
  * element[+]
    * code = #1210iv
    * display = "Toloniumchlorid (Toluidinblau) i.v."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
      * comment = "Kein eigener ATC-Code im WHO-Index; Zuordnung zur Antidot-Gruppe V03AB."
  * element[+]
    * code = #1210io
    * display = "Toloniumchlorid (Toluidinblau) i.o."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
      * comment = "Kein eigener ATC-Code im WHO-Index; Zuordnung zur Antidot-Gruppe V03AB. Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
  * element[+]
    * code = #1211iv
    * display = "Methylthioniniumchlorid (Methylenblau) i.v."
    * target[0]
      * code = #V03AB17
      * display = "methylthioninium chloride"
      * equivalence = #wider
  * element[+]
    * code = #1211io
    * display = "Methylthioniniumchlorid (Methylenblau) i.o."
    * target[0]
      * code = #V03AB17
      * display = "methylthioninium chloride"
      * equivalence = #wider
  * element[+]
    * code = #1297xx
    * display = "vorbehandelt mit Antidota (sämtliche Applikationsformen)"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298iv
    * display = "sonstiges Antidot i.v."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298io
    * display = "sonstiges Antidot i.o."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298im
    * display = "sonstiges Antidot i.m."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298sc
    * display = "sonstiges Antidot s.c."
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298nl
    * display = "sonstiges Antidot nasal"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298ih
    * display = "sonstiges Antidot inhalativ"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298po
    * display = "sonstiges Antidot oral"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298sl
    * display = "sonstiges Antidot sublingual/bukkal"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298rl
    * display = "sonstiges Antidot rektal"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1298td
    * display = "sonstiges Antidot transdermal"
    * target[0]
      * code = #V03AB
      * display = "Antidotes"
      * equivalence = #wider
  * element[+]
    * code = #1301iv
    * display = "Dimenhydrinat i.v."
    * target[0]
      * code = #R06AA11
      * display = "dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301io
    * display = "Dimenhydrinat i.o."
    * target[0]
      * code = #R06AA11
      * display = "dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301po
    * display = "Dimenhydrinat oral"
    * target[0]
      * code = #R06AA11
      * display = "dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1301rl
    * display = "Dimenhydrinat rektal"
    * target[0]
      * code = #R06AA11
      * display = "dimenhydrinate"
      * equivalence = #wider
  * element[+]
    * code = #1302iv
    * display = "Metoclopramid i.v."
    * target[0]
      * code = #A03FA01
      * display = "metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1302io
    * display = "Metoclopramid i.o."
    * target[0]
      * code = #A03FA01
      * display = "metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1302po
    * display = "Metoclopramid oral"
    * target[0]
      * code = #A03FA01
      * display = "metoclopramide"
      * equivalence = #wider
  * element[+]
    * code = #1303iv
    * display = "5HT3 Antagonist (z. B. Ondansetron) i.v."
    * target[0]
      * code = #A04AA
      * display = "Serotonin (5HT3) antagonists"
      * equivalence = #wider
  * element[+]
    * code = #1303io
    * display = "5HT3 Antagonist (z. B. Ondansetron) i.o."
    * target[0]
      * code = #A04AA
      * display = "Serotonin (5HT3) antagonists"
      * equivalence = #wider
  * element[+]
    * code = #1303po
    * display = "5HT3 Antagonist (z. B. Ondansetron) oral"
    * target[0]
      * code = #A04AA
      * display = "Serotonin (5HT3) antagonists"
      * equivalence = #wider
  * element[+]
    * code = #1303rl
    * display = "5HT3 Antagonist (z. B. Ondansetron) rektal"
    * target[0]
      * code = #A04AA
      * display = "Serotonin (5HT3) antagonists"
      * equivalence = #wider
  * element[+]
    * code = #1397xx
    * display = "vorbehandelt mit Antiemetika (sämtliche Applikationsformen)"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398iv
    * display = "sonstiges Antiemetikum i.v."
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398io
    * display = "sonstiges Antiemetikum i.o."
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398im
    * display = "sonstiges Antiemetikum i.m."
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398sc
    * display = "sonstiges Antiemetikum s.c."
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398nl
    * display = "sonstiges Antiemetikum nasal"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398ih
    * display = "sonstiges Antiemetikum inhalativ"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398po
    * display = "sonstiges Antiemetikum oral"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398sl
    * display = "sonstiges Antiemetikum sublingual/bukkal"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398rl
    * display = "sonstiges Antiemetikum rektal"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1398td
    * display = "sonstiges Antiemetikum transdermal"
    * target[0]
      * code = #A04
      * display = "ANTIEMETICS AND ANTINAUSEANTS"
      * equivalence = #wider
  * element[+]
    * code = #1401iv
    * display = "Clonazepam i.v."
    * target[0]
      * code = #N03AE01
      * display = "clonazepam"
      * equivalence = #wider
  * element[+]
    * code = #1401io
    * display = "Clonazepam i.o."
    * target[0]
      * code = #N03AE01
      * display = "clonazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402iv
    * display = "Diazepam i.v."
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402io
    * display = "Diazepam i.o."
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402im
    * display = "Diazepam i.m."
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402sc
    * display = "Diazepam s.c."
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402po
    * display = "Diazepam oral"
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402sl
    * display = "Diazepam sublingual/bukkal"
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402nl
    * display = "Diazepam nasal"
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1402rl
    * display = "Diazepam rektal"
    * target[0]
      * code = #N05BA01
      * display = "diazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403iv
    * display = "Lorazepam i.v."
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403io
    * display = "Lorazepam i.o."
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403im
    * display = "Lorazepam i.m."
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403sc
    * display = "Lorazepam s.c."
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403po
    * display = "Lorazepam oral"
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403sl
    * display = "Lorazepam sublingual/bukkal"
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403nl
    * display = "Lorazepam nasal"
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1403rl
    * display = "Lorazepam rektal"
    * target[0]
      * code = #N05BA06
      * display = "lorazepam"
      * equivalence = #wider
  * element[+]
    * code = #1404iv
    * display = "Midazolam i.v."
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404io
    * display = "Midazolam i.o."
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404im
    * display = "Midazolam i.m."
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404sc
    * display = "Midazolam s.c."
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404po
    * display = "Midazolam oral"
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404sl
    * display = "Midazolam sublingual/bukkal"
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404nl
    * display = "Midazolam nasal"
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1404rl
    * display = "Midazolam rektal"
    * target[0]
      * code = #N05CD08
      * display = "midazolam"
      * equivalence = #wider
  * element[+]
    * code = #1405iv
    * display = "Phenytoin i.v."
    * target[0]
      * code = #N03AB02
      * display = "phenytoin"
      * equivalence = #wider
  * element[+]
    * code = #1405io
    * display = "Phenytoin i.o."
    * target[0]
      * code = #N03AB02
      * display = "phenytoin"
      * equivalence = #wider
  * element[+]
    * code = #1406iv
    * display = "Levetiracetam i.v."
    * target[0]
      * code = #N03AX14
      * display = "levetiracetam"
      * equivalence = #wider
  * element[+]
    * code = #1406io
    * display = "Levetiracetam i.o."
    * target[0]
      * code = #N03AX14
      * display = "levetiracetam"
      * equivalence = #wider
  * element[+]
    * code = #1497xx
    * display = "vorbehandelt mit Sedativa/Antiepileptika (sämtliche Applikationsformen)"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498iv
    * display = "sonstiges Sedativum/Antiepileptikum i.v."
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498io
    * display = "sonstiges Sedativum/Antiepileptikum i.o."
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498im
    * display = "sonstiges Sedativum/Antiepileptikum i.m."
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498sc
    * display = "sonstiges Sedativum/Antiepileptikum s.c."
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498nl
    * display = "sonstiges Sedativum/Antiepileptikum nasal"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498ih
    * display = "sonstiges Sedativum/Antiepileptikum inhalativ"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498po
    * display = "sonstiges Sedativum/Antiepileptikum oral"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498sl
    * display = "sonstiges Sedativum/Antiepileptikum sublingual/bukkal"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498rl
    * display = "sonstiges Sedativum/Antiepileptikum rektal"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1498td
    * display = "sonstiges Sedativum/Antiepileptikum transdermal"
    * target[0]
      * code = #N05C
      * display = "HYPNOTICS AND SEDATIVES"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
    * target[+]
      * code = #N03
      * display = "ANTIEPILEPTICS"
      * equivalence = #wider
      * comment = "MIND kombiniert Sedativa und Antiepileptika; ATC N05C und N03."
  * element[+]
    * code = #1501iv
    * display = "Urapidil i.v."
    * target[0]
      * code = #C02CA06
      * display = "urapidil"
      * equivalence = #wider
  * element[+]
    * code = #1501io
    * display = "Urapidil i.o."
    * target[0]
      * code = #C02CA06
      * display = "urapidil"
      * equivalence = #wider
      * comment = "Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
  * element[+]
    * code = #1502iv
    * display = "Glyceroltrinitrat i.v."
    * target[0]
      * code = #C01DA02
      * display = "glyceryl trinitrate"
      * equivalence = #wider
  * element[+]
    * code = #1502io
    * display = "Glyceroltrinitrat i.o."
    * target[0]
      * code = #C01DA02
      * display = "glyceryl trinitrate"
      * equivalence = #wider
  * element[+]
    * code = #1502sl
    * display = "Glyceroltrinitrat sublingual/bukkal"
    * target[0]
      * code = #C01DA02
      * display = "glyceryl trinitrate"
      * equivalence = #wider
  * element[+]
    * code = #1503iv
    * display = "Clonidin i.v."
    * target[0]
      * code = #C02AC01
      * display = "clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1503io
    * display = "Clonidin i.o."
    * target[0]
      * code = #C02AC01
      * display = "clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1503po
    * display = "Clonidin oral"
    * target[0]
      * code = #C02AC01
      * display = "clonidine"
      * equivalence = #wider
  * element[+]
    * code = #1597xx
    * display = "vorbehandelt mit Antihypertensiva/Vasodilatantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598iv
    * display = "sonstiges Antihypertensivum/Vasodilatans i.v."
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598io
    * display = "sonstiges Antihypertensivum/Vasodilatans i.o."
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598im
    * display = "sonstiges Antihypertensivum/Vasodilatans i.m."
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598sc
    * display = "sonstiges Antihypertensivum/Vasodilatans s.c."
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598nl
    * display = "sonstiges Antihypertensivum/Vasodilatans nasal"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598ih
    * display = "sonstiges Antihypertensivum/Vasodilatans inhalativ"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598po
    * display = "sonstiges Antihypertensivum/Vasodilatans oral"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598sl
    * display = "sonstiges Antihypertensivum/Vasodilatans sublingual/bukkal"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598rl
    * display = "sonstiges Antihypertensivum/Vasodilatans rektal"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1598td
    * display = "sonstiges Antihypertensivum/Vasodilatans transdermal"
    * target[0]
      * code = #C02
      * display = "ANTIHYPERTENSIVES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
    * target[+]
      * code = #C01D
      * display = "VASODILATORS USED IN CARDIAC DISEASES"
      * equivalence = #wider
      * comment = "ATC C02 und C01D als Sammelgruppen für Antihypertensiva/Vasodilatatoren."
  * element[+]
    * code = #1601iv
    * display = "Salbutamol i.v."
    * target[0]
      * code = #R03CC02
      * display = "salbutamol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
  * element[+]
    * code = #1601io
    * display = "Salbutamol i.o."
    * target[0]
      * code = #R03CC02
      * display = "salbutamol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
  * element[+]
    * code = #1601ih
    * display = "Salbutamol inhalativ"
    * target[0]
      * code = #R03AC02
      * display = "salbutamol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC02; intraossär/intravenös: R03CC02."
  * element[+]
    * code = #1602iv
    * display = "Reproterol i.v."
    * target[0]
      * code = #R03CC14
      * display = "reproterol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
  * element[+]
    * code = #1602io
    * display = "Reproterol i.o."
    * target[0]
      * code = #R03CC14
      * display = "reproterol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
  * element[+]
    * code = #1602ih
    * display = "Reproterol inhalativ"
    * target[0]
      * code = #R03AC15
      * display = "reproterol"
      * equivalence = #wider
      * comment = "Inhalativ: R03AC15; intraossär/intravenös: R03CC14."
  * element[+]
    * code = #1603iv
    * display = "Ipratropiumbromid i.v."
    * target[0]
      * code = #R03BB01
      * display = "ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603io
    * display = "Ipratropiumbromid i.o."
    * target[0]
      * code = #R03BB01
      * display = "ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603im
    * display = "Ipratropiumbromid i.m."
    * target[0]
      * code = #R03BB01
      * display = "ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603sc
    * display = "Ipratropiumbromid s.c."
    * target[0]
      * code = #R03BB01
      * display = "ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1603ih
    * display = "Ipratropiumbromid inhalativ"
    * target[0]
      * code = #R03BB01
      * display = "ipratropium bromide"
      * equivalence = #wider
  * element[+]
    * code = #1604iv
    * display = "Theophyllin i.v."
    * target[0]
      * code = #R03DA04
      * display = "theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1604io
    * display = "Theophyllin i.o."
    * target[0]
      * code = #R03DA04
      * display = "theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1604po
    * display = "Theophyllin oral"
    * target[0]
      * code = #R03DA04
      * display = "theophylline"
      * equivalence = #wider
  * element[+]
    * code = #1697xx
    * display = "vorbehandelt mit Brochodilatantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698iv
    * display = "sonstiges Bronchodilatans i.v."
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698io
    * display = "sonstiges Bronchodilatans i.o."
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698im
    * display = "sonstiges Bronchodilatans i.m."
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698sc
    * display = "sonstiges Bronchodilatans s.c."
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698nl
    * display = "sonstiges Bronchodilatans nasal"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698ih
    * display = "sonstiges Bronchodilatans inhalativ"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698po
    * display = "sonstiges Bronchodilatans oral"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698sl
    * display = "sonstiges Bronchodilatans sublingual/bukkal"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698rl
    * display = "sonstiges Bronchodilatans rektal"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1698td
    * display = "sonstiges Bronchodilatans transdermal"
    * target[0]
      * code = #R03
      * display = "DRUGS FOR OBSTRUCTIVE AIRWAY DISEASES"
      * equivalence = #wider
  * element[+]
    * code = #1701iv
    * display = "Furosemid i.v."
    * target[0]
      * code = #C03CA01
      * display = "furosemide"
      * equivalence = #wider
  * element[+]
    * code = #1701io
    * display = "Furosemid i.o."
    * target[0]
      * code = #C03CA01
      * display = "furosemide"
      * equivalence = #wider
  * element[+]
    * code = #1797xx
    * display = "vorbehandelt mit Diuretika (sämtliche Applikationsformen)"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798iv
    * display = "sonstiges Diuretikum i.v."
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798io
    * display = "sonstiges Diuretikum i.o."
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798im
    * display = "sonstiges Diuretikum i.m."
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798sc
    * display = "sonstiges Diuretikum s.c."
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798nl
    * display = "sonstiges Diuretikum nasal"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798ih
    * display = "sonstiges Diuretikum inhalativ"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798po
    * display = "sonstiges Diuretikum oral"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798sl
    * display = "sonstiges Diuretikum sublingual/bukkal"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798rl
    * display = "sonstiges Diuretikum rektal"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1798td
    * display = "sonstiges Diuretikum transdermal"
    * target[0]
      * code = #C03
      * display = "DIURETICS"
      * equivalence = #wider
  * element[+]
    * code = #1801iv
    * display = "Epinephrin i.v."
    * target[0]
      * code = #C01CA24
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1801io
    * display = "Epinephrin i.o."
    * target[0]
      * code = #C01CA24
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1801im
    * display = "Epinephrin i.m."
    * target[0]
      * code = #C01CA24
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1801sc
    * display = "Epinephrin s.c."
    * target[0]
      * code = #C01CA24
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1801nl
    * display = "Epinephrin nasal"
    * target[0]
      * code = #C01CA24
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1801ih
    * display = "Epinephrin inhalativ"
    * target[0]
      * code = #R03AA01
      * display = "epinephrine"
      * equivalence = #wider
      * comment = "Inhalativ: R03AA01; sonstige Wege: C01CA24."
  * element[+]
    * code = #1802iv
    * display = "Norepinephrin i.v."
    * target[0]
      * code = #C01CA03
      * display = "norepinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1802io
    * display = "Norepinephrin i.o."
    * target[0]
      * code = #C01CA03
      * display = "norepinephrine"
      * equivalence = #wider
  * element[+]
    * code = #1803iv
    * display = "Cafedrin/Theoadrenalin i.v."
    * target[0]
      * code = #C01CA30
      * display = "combinations"
      * equivalence = #wider
      * comment = "Akrinor ist die Fixkombination aus Cafedrin und Theodrenalin; ATC C01CA30 „combinations“."
  * element[+]
    * code = #1803io
    * display = "Cafedrin/Theoadrenalin i.o."
    * target[0]
      * code = #C01CA30
      * display = "combinations"
      * equivalence = #wider
      * comment = "Akrinor ist die Fixkombination aus Cafedrin und Theodrenalin; ATC C01CA30 „combinations“."
  * element[+]
    * code = #1804iv
    * display = "Dobutamin i.v."
    * target[0]
      * code = #C01CA07
      * display = "dobutamine"
      * equivalence = #wider
  * element[+]
    * code = #1804io
    * display = "Dobutamin i.o."
    * target[0]
      * code = #C01CA07
      * display = "dobutamine"
      * equivalence = #wider
  * element[+]
    * code = #1805iv
    * display = "Vasopressin i.v."
    * target[0]
      * code = #H01BA01
      * display = "vasopressin (argipressin)"
      * equivalence = #wider
  * element[+]
    * code = #1805io
    * display = "Vasopressin i.o."
    * target[0]
      * code = #H01BA01
      * display = "vasopressin (argipressin)"
      * equivalence = #wider
  * element[+]
    * code = #1897xx
    * display = "vorbehandelt mit Katecholaminen (sämtliche Applikationsformen)"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898iv
    * display = "sonstige Katecholamine i.v."
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898io
    * display = "sonstige Katecholamine i.o."
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898im
    * display = "sonstige Katecholamine i.m."
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898sc
    * display = "sonstige Katecholamine s.c."
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898nl
    * display = "sonstige Katecholamine nasal"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898ih
    * display = "sonstige Katecholamine inhalativ"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898po
    * display = "sonstige Katecholamine oral"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898sl
    * display = "sonstige Katecholamine sublingual/bukkal"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898rl
    * display = "sonstige Katecholamine rektal"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1898td
    * display = "sonstige Katecholamine transdermal"
    * target[0]
      * code = #C01CA
      * display = "Adrenergic and dopaminergic agents"
      * equivalence = #wider
  * element[+]
    * code = #1901iv
    * display = "Dexametason i.v."
    * target[0]
      * code = #H02AB02
      * display = "dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1901io
    * display = "Dexametason i.o."
    * target[0]
      * code = #H02AB02
      * display = "dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1901ih
    * display = "Dexametason inhalativ"
    * target[0]
      * code = #H02AB02
      * display = "dexamethasone"
      * equivalence = #wider
  * element[+]
    * code = #1902iv
    * display = "Methyl-/Prednisolon i.v."
    * target[0]
      * code = #H02AB04
      * display = "methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
    * target[+]
      * code = #H02AB06
      * display = "prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
  * element[+]
    * code = #1902io
    * display = "Methyl-/Prednisolon i.o."
    * target[0]
      * code = #H02AB04
      * display = "methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
    * target[+]
      * code = #H02AB06
      * display = "prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
  * element[+]
    * code = #1902ih
    * display = "Methyl-/Prednisolon inhalativ"
    * target[0]
      * code = #H02AB04
      * display = "methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
    * target[+]
      * code = #H02AB06
      * display = "prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
  * element[+]
    * code = #1902rl
    * display = "Methyl-/Prednisolon rektal"
    * target[0]
      * code = #H02AB04
      * display = "methylprednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
    * target[+]
      * code = #H02AB06
      * display = "prednisolone"
      * equivalence = #wider
      * comment = "MIND fasst Methylprednisolon und Prednisolon zusammen; ATC H02AB04 und H02AB06."
  * element[+]
    * code = #1997xx
    * display = "vorbehandelt mit Kortikosteroiden (sämtliche Applikationsformen)"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998iv
    * display = "sonstiges Corticoid i.v."
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998io
    * display = "sonstiges Corticoid i.o."
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998im
    * display = "sonstiges Corticoid i.m."
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998sc
    * display = "sonstiges Corticoid s.c."
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998nl
    * display = "sonstiges Corticoid nasal"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998ih
    * display = "sonstiges Corticoid inhalativ"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998po
    * display = "sonstiges Corticoid oral"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998sl
    * display = "sonstiges Corticoid sublingual/bukkal"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998rl
    * display = "sonstiges Corticoid rektal"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #1998td
    * display = "sonstiges Corticoid transdermal"
    * target[0]
      * code = #H02
      * display = "CORTICOSTEROIDS FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #2001iv
    * display = "Suxamethonium i.v."
    * target[0]
      * code = #M03AB01
      * display = "suxamethonium"
      * equivalence = #wider
  * element[+]
    * code = #2001io
    * display = "Suxamethonium i.o."
    * target[0]
      * code = #M03AB01
      * display = "suxamethonium"
      * equivalence = #wider
  * element[+]
    * code = #2001im
    * display = "Suxamethonium i.m."
    * target[0]
      * code = #M03AB01
      * display = "suxamethonium"
      * equivalence = #wider
  * element[+]
    * code = #2002iv
    * display = "Rocuronium i.v."
    * target[0]
      * code = #M03AC09
      * display = "rocuronium bromide"
      * equivalence = #wider
  * element[+]
    * code = #2002io
    * display = "Rocuronium i.o."
    * target[0]
      * code = #M03AC09
      * display = "rocuronium bromide"
      * equivalence = #wider
  * element[+]
    * code = #2097xx
    * display = "vorbehandelt mit Muskelrelaxantien (sämtliche Applikationsformen)"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098iv
    * display = "sonstiges Muskelrelaxans i.v."
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098io
    * display = "sonstiges Muskelrelaxans i.o."
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098im
    * display = "sonstiges Muskelrelaxans i.m."
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098sc
    * display = "sonstiges Muskelrelaxans s.c."
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098nl
    * display = "sonstiges Muskelrelaxans nasal"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098ih
    * display = "sonstiges Muskelrelaxans inhalativ"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098po
    * display = "sonstiges Muskelrelaxans oral"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098sl
    * display = "sonstiges Muskelrelaxans sublingual/bukkal"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098rl
    * display = "sonstiges Muskelrelaxans rektal"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2098td
    * display = "sonstiges Muskelrelaxans transdermal"
    * target[0]
      * code = #M03
      * display = "MUSCLE RELAXANTS"
      * equivalence = #wider
  * element[+]
    * code = #2101iv
    * display = "Etomidat i.v."
    * target[0]
      * code = #N01AX07
      * display = "etomidate"
      * equivalence = #wider
  * element[+]
    * code = #2101io
    * display = "Etomidat i.o."
    * target[0]
      * code = #N01AX07
      * display = "etomidate"
      * equivalence = #wider
  * element[+]
    * code = #2102iv
    * display = "Propofol i.v."
    * target[0]
      * code = #N01AX10
      * display = "propofol"
      * equivalence = #wider
  * element[+]
    * code = #2102io
    * display = "Propofol i.o."
    * target[0]
      * code = #N01AX10
      * display = "propofol"
      * equivalence = #wider
  * element[+]
    * code = #2103iv
    * display = "Thiopental i.v."
    * target[0]
      * code = #N01AF03
      * display = "thiopental"
      * equivalence = #wider
  * element[+]
    * code = #2103io
    * display = "Thiopental i.o."
    * target[0]
      * code = #N01AF03
      * display = "thiopental"
      * equivalence = #wider
  * element[+]
    * code = #2197xx
    * display = "vorbehandelt mit Narkotika (sämtliche Applikationsformen)"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198iv
    * display = "sonstiges Narkotikum i.v."
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198io
    * display = "sonstiges Narkotikum i.o."
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198im
    * display = "sonstiges Narkotikum i.m."
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198sc
    * display = "sonstiges Narkotikum s.c."
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198nl
    * display = "sonstiges Narkotikum nasal"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198ih
    * display = "sonstiges Narkotikum inhalativ"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198po
    * display = "sonstiges Narkotikum oral"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198sl
    * display = "sonstiges Narkotikum sublingual/bukkal"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198rl
    * display = "sonstiges Narkotikum rektal"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2198td
    * display = "sonstiges Narkotikum transdermal"
    * target[0]
      * code = #N01
      * display = "ANESTHETICS"
      * equivalence = #wider
  * element[+]
    * code = #2201iv
    * display = "Haloperidol i.v."
    * target[0]
      * code = #N05AD01
      * display = "haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2201io
    * display = "Haloperidol i.o."
    * target[0]
      * code = #N05AD01
      * display = "haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2201im
    * display = "Haloperidol i.m."
    * target[0]
      * code = #N05AD01
      * display = "haloperidol"
      * equivalence = #wider
  * element[+]
    * code = #2202iv
    * display = "Promethazin i.v."
    * target[0]
      * code = #R06AD02
      * display = "promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2202io
    * display = "Promethazin i.o."
    * target[0]
      * code = #R06AD02
      * display = "promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2202im
    * display = "Promethazin i.m."
    * target[0]
      * code = #R06AD02
      * display = "promethazine"
      * equivalence = #wider
  * element[+]
    * code = #2297xx
    * display = "vorbehandelt mit Psychopharmaka (sämtliche Applikationsformen)"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298iv
    * display = "sonstige Psychopharmaka i.v."
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298io
    * display = "sonstige Psychopharmaka i.o."
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298im
    * display = "sonstige Psychopharmaka i.m."
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298sc
    * display = "sonstige Psychopharmaka s.c."
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298nl
    * display = "sonstige Psychopharmaka nasal"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298ih
    * display = "sonstige Psychopharmaka inhalativ"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298po
    * display = "sonstige Psychopharmaka oral"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298sl
    * display = "sonstige Psychopharmaka sublingual/bukkal"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298rl
    * display = "sonstige Psychopharmaka rektal"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2298td
    * display = "sonstige Psychopharmaka transdermal"
    * target[0]
      * code = #N05
      * display = "PSYCHOLEPTICS"
      * equivalence = #wider
  * element[+]
    * code = #2301iv
    * display = "UF Heparin i.v."
    * target[0]
      * code = #B01AB01
      * display = "heparin"
      * equivalence = #wider
  * element[+]
    * code = #2301io
    * display = "UF Heparin i.o."
    * target[0]
      * code = #B01AB01
      * display = "heparin"
      * equivalence = #wider
  * element[+]
    * code = #2301sc
    * display = "UF Heparin s.c."
    * target[0]
      * code = #B01AB01
      * display = "heparin"
      * equivalence = #wider
  * element[+]
    * code = #2302sc
    * display = "NM Heparin s.c."
    * target[0]
      * code = #B01AB
      * display = "Heparin group"
      * equivalence = #wider
  * element[+]
    * code = #2397xx
    * display = "vorbehandelt mit Antikoagluanzien (sämtliche Applikationsformen)"
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2398iv
    * display = "sonstige Antikoagulanzien i.v."
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2398io
    * display = "sonstige Antikoagulanzien i.o."
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2398im
    * display = "sonstige Antikoagulanzien i.m."
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2398sc
    * display = "sonstige Antikoagulanzien s.c."
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2398po
    * display = "sonstige Antikoagulanzien oral"
    * target[0]
      * code = #B01
      * display = "ANTITHROMBOTIC AGENTS"
      * equivalence = #wider
  * element[+]
    * code = #2401iv
    * display = "Acetylsalicylsäure i.v."
    * target[0]
      * code = #B01AC06
      * display = "acetylsalicylic acid"
      * equivalence = #wider
  * element[+]
    * code = #2401io
    * display = "Acetylsalicylsäure i.o."
    * target[0]
      * code = #B01AC06
      * display = "acetylsalicylic acid"
      * equivalence = #wider
  * element[+]
    * code = #2401po
    * display = "Acetylsalicylsäure oral"
    * target[0]
      * code = #B01AC06
      * display = "acetylsalicylic acid"
      * equivalence = #wider
  * element[+]
    * code = #2402iv
    * display = "Clopidogrel o.a. i.v."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2402io
    * display = "Clopidogrel o.a. i.o."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2402po
    * display = "Clopidogrel o.a. oral"
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2497xx
    * display = "vorbehandelt mit TZ-Aggregationshemmern (sämtliche Applikationsformen)"
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498iv
    * display = "sonstige TZ-Aggregationshemmer i.v."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498io
    * display = "sonstige TZ-Aggregationshemmer i.o."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498im
    * display = "sonstige TZ-Aggregationshemmer i.m."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498sc
    * display = "sonstige TZ-Aggregationshemmer s.c."
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498po
    * display = "sonstige TZ-Aggregationshemmer oral"
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2498sl
    * display = "sonstige TZ-Aggregationshemmer sublingual/bukkal"
    * target[0]
      * code = #B01AC
      * display = "Platelet aggregation inhibitors excl. heparin"
      * equivalence = #wider
  * element[+]
    * code = #2601iv
    * display = "Tenecteplase i.v."
    * target[0]
      * code = #B01AD11
      * display = "tenecteplase"
      * equivalence = #wider
  * element[+]
    * code = #2601io
    * display = "Tenecteplase i.o."
    * target[0]
      * code = #B01AD11
      * display = "tenecteplase"
      * equivalence = #wider
  * element[+]
    * code = #2602iv
    * display = "Alteplase i.v."
    * target[0]
      * code = #B01AD02
      * display = "alteplase"
      * equivalence = #wider
  * element[+]
    * code = #2602io
    * display = "Alteplase i.o."
    * target[0]
      * code = #B01AD02
      * display = "alteplase"
      * equivalence = #wider
  * element[+]
    * code = #2603iv
    * display = "Reteplase i.v."
    * target[0]
      * code = #B01AD07
      * display = "reteplase"
      * equivalence = #wider
  * element[+]
    * code = #2603io
    * display = "Reteplase i.o."
    * target[0]
      * code = #B01AD07
      * display = "reteplase"
      * equivalence = #wider
  * element[+]
    * code = #2697xx
    * display = "vorbehandelt mit sonstigen Thrombolytika (sämtliche Applikationsformen)"
    * target[0]
      * code = #B01AD
      * display = "Enzymes"
      * equivalence = #wider
  * element[+]
    * code = #2698iv
    * display = "sonstiges Thrombolytikum i.v."
    * target[0]
      * code = #B01AD
      * display = "Enzymes"
      * equivalence = #wider
  * element[+]
    * code = #2698io
    * display = "sonstiges Thrombolytikum i.o."
    * target[0]
      * code = #B01AD
      * display = "Enzymes"
      * equivalence = #wider
  * element[+]
    * code = #2698im
    * display = "sonstiges Thrombolytikum i.m."
    * target[0]
      * code = #B01AD
      * display = "Enzymes"
      * equivalence = #wider
  * element[+]
    * code = #2698sc
    * display = "sonstiges Thrombolytikum s.c."
    * target[0]
      * code = #B01AD
      * display = "Enzymes"
      * equivalence = #wider
  * element[+]
    * code = #2501iv
    * display = "Glukose i.v."
    * target[0]
      * code = #B05CX01
      * display = "glucose"
      * equivalence = #wider
  * element[+]
    * code = #2501io
    * display = "Glukose i.o."
    * target[0]
      * code = #B05CX01
      * display = "glucose"
      * equivalence = #wider
  * element[+]
    * code = #2501po
    * display = "Glukose oral"
    * target[0]
      * code = #B05CX01
      * display = "glucose"
      * equivalence = #wider
  * element[+]
    * code = #2502iv
    * display = "H1 Blocker (z.B. Dimetinden) i.v."
    * target[0]
      * code = #R06
      * display = "ANTIHISTAMINES FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #2502io
    * display = "H1 Blocker (z.B. Dimetinden) i.o."
    * target[0]
      * code = #R06
      * display = "ANTIHISTAMINES FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #2502po
    * display = "H1 Blocker (z.B. Dimetinden) oral"
    * target[0]
      * code = #R06
      * display = "ANTIHISTAMINES FOR SYSTEMIC USE"
      * equivalence = #wider
  * element[+]
    * code = #2503iv
    * display = "H2 Blocker (z.B. Ranitidin) i.v."
    * target[0]
      * code = #A02BA
      * display = "H2-receptor antagonists"
      * equivalence = #wider
  * element[+]
    * code = #2503io
    * display = "H2 Blocker (z.B. Ranitidin) i.o."
    * target[0]
      * code = #A02BA
      * display = "H2-receptor antagonists"
      * equivalence = #wider
  * element[+]
    * code = #2503po
    * display = "H2 Blocker (z.B. Ranitidin) oral"
    * target[0]
      * code = #A02BA
      * display = "H2-receptor antagonists"
      * equivalence = #wider
  * element[+]
    * code = #2504iv
    * display = "Butylscopolamin i.v."
    * target[0]
      * code = #A03BB01
      * display = "butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2504io
    * display = "Butylscopolamin i.o."
    * target[0]
      * code = #A03BB01
      * display = "butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2504po
    * display = "Butylscopolamin oral"
    * target[0]
      * code = #A03BB01
      * display = "butylscopolamine"
      * equivalence = #wider
  * element[+]
    * code = #2505iv
    * display = "Antibiotikum (z. B. Ceftriaxon) i.v."
    * target[0]
      * code = #J01
      * display = "ANTIBACTERIALS FOR SYSTEMIC USE"
      * equivalence = #wider
      * comment = "ATC J01 als Sammelgruppe für systemische Antibiotika."
  * element[+]
    * code = #2505io
    * display = "Antibiotikum (z. B. Ceftriaxon) i.o."
    * target[0]
      * code = #J01
      * display = "ANTIBACTERIALS FOR SYSTEMIC USE"
      * equivalence = #wider
      * comment = "ATC J01 als Sammelgruppe für systemische Antibiotika."
  * element[+]
    * code = #2505po
    * display = "Antibiotikum (z. B. Ceftriaxon) oral"
    * target[0]
      * code = #J01
      * display = "ANTIBACTERIALS FOR SYSTEMIC USE"
      * equivalence = #wider
      * comment = "ATC J01 als Sammelgruppe für systemische Antibiotika."
  * element[+]
    * code = #2506iv
    * display = "Biperiden i.v."
    * target[0]
      * code = #N04AA02
      * display = "biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2506io
    * display = "Biperiden i.o."
    * target[0]
      * code = #N04AA02
      * display = "biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2506po
    * display = "Biperiden oral"
    * target[0]
      * code = #N04AA02
      * display = "biperiden"
      * equivalence = #wider
  * element[+]
    * code = #2507iv
    * display = "Oxytocin i.v."
    * target[0]
      * code = #H01BB02
      * display = "oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2507io
    * display = "Oxytocin i.o."
    * target[0]
      * code = #H01BB02
      * display = "oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2507nl
    * display = "Oxytocin nasal"
    * target[0]
      * code = #H01BB02
      * display = "oxytocin"
      * equivalence = #wider
  * element[+]
    * code = #2508iv
    * display = "Fenoterol (als Tokolytikum) i.v."
    * target[0]
      * code = #G02CA03
      * display = "fenoterol"
      * equivalence = #wider
      * comment = "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
  * element[+]
    * code = #2508io
    * display = "Fenoterol (als Tokolytikum) i.o."
    * target[0]
      * code = #G02CA03
      * display = "fenoterol"
      * equivalence = #wider
      * comment = "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
  * element[+]
    * code = #2508ih
    * display = "Fenoterol (als Tokolytikum) inhalativ"
    * target[0]
      * code = #G02CA03
      * display = "fenoterol"
      * equivalence = #wider
      * comment = "Fenoterol als Tokolytikum: G02CA03; inhalative Anwendung wäre R03AC04."
  * element[+]
    * code = #2509iv
    * display = "Kaliumchlorid i.v."
    * target[0]
      * code = #B05XA01
      * display = "potassium chloride"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA01; oral: A12BA01."
  * element[+]
    * code = #2509io
    * display = "Kaliumchlorid i.o."
    * target[0]
      * code = #B05XA01
      * display = "potassium chloride"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA01; oral: A12BA01."
  * element[+]
    * code = #2509po
    * display = "Kaliumchlorid oral"
    * target[0]
      * code = #A12BA01
      * display = "potassium chloride"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA01; oral: A12BA01."
  * element[+]
    * code = #2510iv
    * display = "Calciumgluconat i.v."
    * target[0]
      * code = #B05XA19
      * display = "calcium gluconate"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
  * element[+]
    * code = #2510io
    * display = "Calciumgluconat i.o."
    * target[0]
      * code = #B05XA19
      * display = "calcium gluconate"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
  * element[+]
    * code = #2510td
    * display = "Calciumgluconat transdermal"
    * target[0]
      * code = #A12AA03
      * display = "calcium gluconate"
      * equivalence = #wider
      * comment = "Intraossär/intravenös: B05XA19; transdermal: A12AA03."
  * element[+]
    * code = #2511iv
    * display = "Magnesiumsulfat i.v."
    * target[0]
      * code = #B05XA05
      * display = "magnesium sulfate"
      * equivalence = #wider
  * element[+]
    * code = #2511io
    * display = "Magnesiumsulfat i.o."
    * target[0]
      * code = #B05XA05
      * display = "magnesium sulfate"
      * equivalence = #wider
  * element[+]
    * code = #2512iv
    * display = "Insulin i.v."
    * target[0]
      * code = #A10AB
      * display = "Insulins and analogues for injection, fast-acting"
      * equivalence = #wider
  * element[+]
    * code = #2512io
    * display = "Insulin i.o."
    * target[0]
      * code = #A10AB
      * display = "Insulins and analogues for injection, fast-acting"
      * equivalence = #wider
  * element[+]
    * code = #2512sc
    * display = "Insulin s.c."
    * target[0]
      * code = #A10AB
      * display = "Insulins and analogues for injection, fast-acting"
      * equivalence = #wider
  * element[+]
    * code = #2513iv
    * display = "Tranexamsäure i.v."
    * target[0]
      * code = #B02AA02
      * display = "tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2513io
    * display = "Tranexamsäure i.o."
    * target[0]
      * code = #B02AA02
      * display = "tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2513nl
    * display = "Tranexamsäure nasal"
    * target[0]
      * code = #B02AA02
      * display = "tranexamic acid"
      * equivalence = #wider
  * element[+]
    * code = #2514iv
    * display = "Natriumhydrogencarbonat i.v."
    * target[0]
      * code = #B05XA02
      * display = "sodium bicarbonate"
      * equivalence = #wider
  * element[+]
    * code = #2514io
    * display = "Natriumhydrogencarbonat i.o."
    * target[0]
      * code = #B05XA02
      * display = "sodium bicarbonate"
      * equivalence = #wider
  * element[+]
    * code = #2515iv
    * display = "Erythrozytenkonzentrat i.v."
    * target[0]
      * code = #B05AX01
      * display = "erythrocytes"
      * equivalence = #wider
  * element[+]
    * code = #2515io
    * display = "Erythrozytenkonzentrat i.o."
    * target[0]
      * code = #B05AX01
      * display = "erythrocytes"
      * equivalence = #wider
  * element[+]
    * code = #2516iv
    * display = "FFP i.v."
    * target[0]
      * code = #B05AX03
      * display = "blood plasma"
      * equivalence = #wider
  * element[+]
    * code = #2516io
    * display = "FFP i.o."
    * target[0]
      * code = #B05AX03
      * display = "blood plasma"
      * equivalence = #wider
  * element[+]
    * code = #2517iv
    * display = "PPSB i.v."
    * target[0]
      * code = #B02BD01
      * display = "coagulation factor IX, II, VII and X in combination"
      * equivalence = #wider
      * comment = "PPSB als Prothrombinkomplex: B02BD01."
  * element[+]
    * code = #2517io
    * display = "PPSB i.o."
    * target[0]
      * code = #B02BD01
      * display = "coagulation factor IX, II, VII and X in combination"
      * equivalence = #wider
      * comment = "PPSB als Prothrombinkomplex: B02BD01."
  * element[+]
    * code = #2518iv
    * display = "Fibronogen i.v."
    * target[0]
      * code = #B02BB01
      * display = "fibrinogen, human"
      * equivalence = #wider
  * element[+]
    * code = #2518io
    * display = "Fibronogen i.o."
    * target[0]
      * code = #B02BB01
      * display = "fibrinogen, human"
      * equivalence = #wider
  * element[+]
    * code = #2519iv
    * display = "Lyoplasma i.v."
    * target[0]
      * code = #B05AX03
      * display = "blood plasma"
      * equivalence = #wider
      * comment = "Lyoplasma als Humanplasma: B05AX03."
  * element[+]
    * code = #2519io
    * display = "Lyoplasma i.o."
    * target[0]
      * code = #B05AX03
      * display = "blood plasma"
      * equivalence = #wider
      * comment = "Lyoplasma als Humanplasma: B05AX03."
  * element[+]
    * code = #2520iv
    * display = "Thiamin i.v."
    * target[0]
      * code = #A11DA01
      * display = "thiamine (vit B1)"
      * equivalence = #wider
  * element[+]
    * code = #2520io
    * display = "Thiamin i.o."
    * target[0]
      * code = #A11DA01
      * display = "thiamine (vit B1)"
      * equivalence = #wider
  * element[+]
    * code = #2521po
    * display = "Simethicon oral"
    * target[0]
      * code = #A03AX13
      * display = "silicones"
      * equivalence = #wider
  * element[+]
    * code = #2522nl
    * display = "abschwellende Nasentropfen (z.B. Xylometazolin) nasal"
    * target[0]
      * code = #R01AA
      * display = "Sympathomimetics, plain"
      * equivalence = #wider
  * element[+]
    * code = #2597xx
    * display = "vorbehandelt mit sonstigen Medikamenten (sämtliche Applikationsformen)"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598iv
    * display = "sonstige Medikamente i.v."
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598io
    * display = "sonstige Medikamente i.o."
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598im
    * display = "sonstige Medikamente i.m."
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598sc
    * display = "sonstige Medikamente s.c."
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598nl
    * display = "sonstige Medikamente nasal"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598ih
    * display = "sonstige Medikamente inhalativ"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598po
    * display = "sonstige Medikamente oral"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598sl
    * display = "sonstige Medikamente sublingual/bukkal"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598rl
    * display = "sonstige Medikamente rektal"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
  * element[+]
    * code = #2598td
    * display = "sonstige Medikamente transdermal"
    * target[0]
      * code = #V03
      * display = "ALL OTHER THERAPEUTIC PRODUCTS"
      * equivalence = #wider
      * comment = "ATC V03 als Sammelgruppe für sonstige therapeutische Produkte."
* group[2]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
  * target = "http://snomed.info/sct"
  * element[0]
    * code = #999999
    * display = "keine Infusion"
    * target[0]
      * equivalence = #unmatched
      * comment = "Kein Medikament, daher kein Ziel."
  * element[+]
    * code = #3001iv
    * display = "Isotone Kochsalzlösung i.v."
    * target[0]
      * code = #387390002
      * display = "Sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3001io
    * display = "Isotone Kochsalzlösung i.o."
    * target[0]
      * code = #387390002
      * display = "Sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3001sc
    * display = "Isotone Kochsalzlösung s.c."
    * target[0]
      * code = #387390002
      * display = "Sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3002iv
    * display = "Vollelektrolytlösung i.v."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung als elektrolythaltiges Infusionsprodukt."
  * element[+]
    * code = #3002io
    * display = "Vollelektrolytlösung i.o."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung als elektrolythaltiges Infusionsprodukt."
  * element[+]
    * code = #3002sc
    * display = "Vollelektrolytlösung s.c."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung als elektrolythaltiges Infusionsprodukt."
  * element[+]
    * code = #3097xx
    * display = "vorbehandelt mit Kristalloid (sämtliche Applikationsformen)"
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Kristalloide als elektrolythaltige Infusionslösungen."
  * element[+]
    * code = #3098iv
    * display = "sonstiges Kristalloid i.v."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Kristalloide als elektrolythaltige Infusionslösungen."
  * element[+]
    * code = #3098io
    * display = "sonstiges Kristalloid i.o."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Kristalloide als elektrolythaltige Infusionslösungen."
  * element[+]
    * code = #3098sc
    * display = "sonstiges Kristalloid s.c."
    * target[0]
      * code = #312061002
      * display = "Electrolyte-containing product"
      * equivalence = #wider
      * comment = "Kristalloide als elektrolythaltige Infusionslösungen."
  * element[+]
    * code = #3101iv
    * display = "HÄS i.v."
    * target[0]
      * code = #418938005
      * display = "Hydroxyethyl starch"
      * equivalence = #wider
  * element[+]
    * code = #3101io
    * display = "HÄS i.o."
    * target[0]
      * code = #418938005
      * display = "Hydroxyethyl starch"
      * equivalence = #wider
  * element[+]
    * code = #3102iv
    * display = "SVR/Hyperosmol. NaCl i.v."
    * target[0]
      * code = #373766008
      * display = "Hypertonic saline"
      * equivalence = #wider
      * comment = "SVR/hyperosmolares NaCl als hypertonische Kochsalzlösung."
  * element[+]
    * code = #3102io
    * display = "SVR/Hyperosmol. NaCl i.o."
    * target[0]
      * code = #373766008
      * display = "Hypertonic saline"
      * equivalence = #wider
      * comment = "SVR/hyperosmolares NaCl als hypertonische Kochsalzlösung."
  * element[+]
    * code = #3103iv
    * display = "Gelatine i.v."
    * target[0]
      * code = #373531009
      * display = "Gelatin"
      * equivalence = #wider
  * element[+]
    * code = #3103io
    * display = "Gelatine i.o."
    * target[0]
      * code = #373531009
      * display = "Gelatin"
      * equivalence = #wider
  * element[+]
    * code = #3197xx
    * display = "vorbehandelt mit Kolloid (sämtliche Applikationsformen)"
    * target[0]
      * code = #372600000
      * display = "Plasma substitutes"
      * equivalence = #wider
      * comment = "Kolloide als Plasmaersatzmittel."
  * element[+]
    * code = #3198iv
    * display = "sonstige i.v."
    * target[0]
      * code = #385229008
      * display = "Solution for infusion"
      * equivalence = #wider
      * comment = "Zielbegriff ist eine Darreichungsform und kein Wirkstoff. Zuordnung zu prüfen."
  * element[+]
    * code = #3198io
    * display = "sonstige i.o."
    * target[0]
      * code = #385229008
      * display = "Solution for infusion"
      * equivalence = #wider
      * comment = "Zielbegriff ist eine Darreichungsform und kein Wirkstoff. Zuordnung zu prüfen."
  * element[+]
    * code = #3198sc
    * display = "sonstige s.c."
    * target[0]
      * code = #385229008
      * display = "Solution for infusion"
      * equivalence = #wider
      * comment = "Zielbegriff ist eine Darreichungsform und kein Wirkstoff. Zuordnung zu prüfen."
* group[3]
  * source = "http://aktin.org/fhir/CodeSystem/aktin-cs-infusionen"
  * target = "http://fhir.de/CodeSystem/bfarm/atc"
  * element[0]
    * code = #999999
    * display = "keine Infusion"
    * target[0]
      * equivalence = #unmatched
      * comment = "Kein Medikament, daher kein Ziel."
  * element[+]
    * code = #3001iv
    * display = "Isotone Kochsalzlösung i.v."
    * target[0]
      * code = #B05XA03
      * display = "sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3001io
    * display = "Isotone Kochsalzlösung i.o."
    * target[0]
      * code = #B05XA03
      * display = "sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3001sc
    * display = "Isotone Kochsalzlösung s.c."
    * target[0]
      * code = #B05XA03
      * display = "sodium chloride"
      * equivalence = #wider
  * element[+]
    * code = #3002iv
    * display = "Vollelektrolytlösung i.v."
    * target[0]
      * code = #B05BB01
      * display = "electrolytes"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung: B05BB01."
  * element[+]
    * code = #3002io
    * display = "Vollelektrolytlösung i.o."
    * target[0]
      * code = #B05BB01
      * display = "electrolytes"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung: B05BB01."
  * element[+]
    * code = #3002sc
    * display = "Vollelektrolytlösung s.c."
    * target[0]
      * code = #B05BB01
      * display = "electrolytes"
      * equivalence = #wider
      * comment = "Vollelektrolytlösung: B05BB01."
  * element[+]
    * code = #3097xx
    * display = "vorbehandelt mit Kristalloid (sämtliche Applikationsformen)"
    * target[0]
      * code = #B05BB
      * display = "Solutions affecting the electrolyte balance"
      * equivalence = #wider
      * comment = "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
  * element[+]
    * code = #3098iv
    * display = "sonstiges Kristalloid i.v."
    * target[0]
      * code = #B05BB
      * display = "Solutions affecting the electrolyte balance"
      * equivalence = #wider
      * comment = "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
  * element[+]
    * code = #3098io
    * display = "sonstiges Kristalloid i.o."
    * target[0]
      * code = #B05BB
      * display = "Solutions affecting the electrolyte balance"
      * equivalence = #wider
      * comment = "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
  * element[+]
    * code = #3098sc
    * display = "sonstiges Kristalloid s.c."
    * target[0]
      * code = #B05BB
      * display = "Solutions affecting the electrolyte balance"
      * equivalence = #wider
      * comment = "ATC B05BB als Sammelgruppe für Elektrolytlösungen."
  * element[+]
    * code = #3101iv
    * display = "HÄS i.v."
    * target[0]
      * code = #B05AA07
      * display = "hydroxyethylstarch"
      * equivalence = #wider
  * element[+]
    * code = #3101io
    * display = "HÄS i.o."
    * target[0]
      * code = #B05AA07
      * display = "hydroxyethylstarch"
      * equivalence = #wider
  * element[+]
    * code = #3102iv
    * display = "SVR/Hyperosmol. NaCl i.v."
    * target[0]
      * code = #B05XA03
      * display = "sodium chloride"
      * equivalence = #wider
      * comment = "SVR/hyperosmolares NaCl: B05XA03."
  * element[+]
    * code = #3102io
    * display = "SVR/Hyperosmol. NaCl i.o."
    * target[0]
      * code = #B05XA03
      * display = "sodium chloride"
      * equivalence = #wider
      * comment = "SVR/hyperosmolares NaCl: B05XA03."
  * element[+]
    * code = #3103iv
    * display = "Gelatine i.v."
    * target[0]
      * code = #B05AA06
      * display = "gelatin agents"
      * equivalence = #wider
  * element[+]
    * code = #3103io
    * display = "Gelatine i.o."
    * target[0]
      * code = #B05AA06
      * display = "gelatin agents"
      * equivalence = #wider
  * element[+]
    * code = #3197xx
    * display = "vorbehandelt mit Kolloid (sämtliche Applikationsformen)"
    * target[0]
      * code = #B05AA
      * display = "Blood substitutes and plasma protein fractions"
      * equivalence = #wider
      * comment = "ATC B05AA als Sammelgruppe für Kolloide."
  * element[+]
    * code = #3198iv
    * display = "sonstige i.v."
    * target[0]
      * code = #B05
      * display = "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS"
      * equivalence = #wider
      * comment = "Sonstige spezielle Infusion: B05."
  * element[+]
    * code = #3198io
    * display = "sonstige i.o."
    * target[0]
      * code = #B05
      * display = "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS"
      * equivalence = #wider
      * comment = "Sonstige spezielle Infusion: B05."
  * element[+]
    * code = #3198sc
    * display = "sonstige s.c."
    * target[0]
      * code = #B05
      * display = "BLOOD SUBSTITUTES AND PERFUSION SOLUTIONS"
      * equivalence = #wider
      * comment = "Sonstige spezielle Infusion: B05. Aus den übrigen Codes desselben Wirkstoffs abgeleitet."
