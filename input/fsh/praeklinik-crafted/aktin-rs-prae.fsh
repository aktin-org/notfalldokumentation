// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
RuleSet: PraeBefund ( katcode, katdisplay )
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* status MS
* category MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "coding.system"
* category ^slicing.rules = #open
* category contains art 1..1 MS and befundzeitpunkt 1..1 MS
* category[art] ^short = "Art der Beobachtung: {katdisplay}"
* category[art].coding 1..1 MS
* category[art].coding.system 1..1
* category[art].coding.system = "http://terminology.hl7.org/CodeSystem/observation-category"
* category[art].coding.code 1..1
* category[art].coding.code = #{katcode}
* category[befundzeitpunkt] from aktin-vs-prae-befundzeitpunkt (required)
* category[befundzeitpunkt] ^short = "Erstbefund oder Abschlussbefund bei Übergabe"
* category[befundzeitpunkt].coding 1..1 MS
* category[befundzeitpunkt].coding.system 1..1
* category[befundzeitpunkt].coding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
* category[befundzeitpunkt].coding.code 1..1
* code MS
* code.coding MS
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_prae_einsatz)
* effective[x] MS
* effective[x] only dateTime
* effective[x] ^short = "Zeitpunkt Erstbefund (5095) beziehungsweise Zeitpunkt Abschlussbefund (5222)"
* dataAbsentReason MS

RuleSet: PraeCodeSCT ( code, display, text )
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains SNOMED-CT 1..1 MS
* code.coding[SNOMED-CT] = $SCT#{code} "{display}"
* code.text = "{text}"

RuleSet: PraeCodeLOINC ( code, display, text )
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains LOINC 1..1 MS
* code.coding[LOINC] = $LOINC#{code} "{display}"
* code.text = "{text}"

// Zusätzlicher, optionaler LOINC-Code neben dem SNOMED-CT-Code. Setzt PraeCodeSCT voraus.
RuleSet: PraeCodeLOINCZusatz ( code, display )
* code.coding contains LOINC 0..1
* code.coding[LOINC] = $LOINC#{code} "{display}"
* code.coding[LOINC] ^short = "LOINC-Code aus dem MIND-Panel 88677-0, zusätzlich zum SNOMED-CT-Code"

RuleSet: PraeCodeLokal ( code, display )
* code.coding ^slicing.discriminator.type = #pattern
* code.coding ^slicing.discriminator.path = "$this"
* code.coding ^slicing.rules = #open
* code.coding contains AKTIN 1..1 MS
* code.coding[AKTIN] = http://aktin.org/fhir/CodeSystem/aktin-cs-beobachtungen#{code} "{display}"

RuleSet: PraeKodierterWert ( vs )
* value[x] MS
* value[x] only CodeableConcept
* valueCodeableConcept from {vs} (extensible)
* valueCodeableConcept.coding MS
* valueCodeableConcept.text MS
* valueCodeableConcept.text ^short = "Freitext, zum Beispiel bei „Sonstige“"
* dataAbsentReason ^short = "nicht untersucht = not-performed, nicht beurteilbar = unknown"
