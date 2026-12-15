// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_alter
Parent: Observation
Id: aktin-pr-prae-alter
Title: "Alter (Präklinik)"
Description: "Alter der Patientin oder des Patienten zum Zeitpunkt des Einsatzes"
* . ^comment = "Abbildung: Alter (5052). Die Angabe, ob das Alter gesichert oder geschätzt ist (5053), steht in der Extension alterSicherheit. Das Alter ist im Notfalleinsatzprotokoll verpflichtend, das Geburtsdatum nicht. Ist das Geburtsdatum bekannt, steht es zusätzlich in Patient.birthDate (aktin-pr-patient). Bezugspunkt des Alters ist die Eintreffzeit. Das Alter ist bewusst eine Observation und keine Extension an Patient: Es ist im Einsatz oft geschätzt, es gilt nur zu einem Zeitpunkt, und für die Beobachtung gibt es Standardcodes."
* insert Meta
* insert Version
* insert Publisher
* ^experimental = false
* extension contains AKTIN_XT_prae_alter_sicherheit named alterSicherheit 0..1 MS
* extension[alterSicherheit] ^short = "Alter gesichert oder geschätzt (5053)"
* status MS
* insert PraeCodeSCT ( 424144002, [[Current chronological age]], [[Alter]] )
* insert PraeCodeLOINCZusatz ( 30525-0, [[Age]] )
* code MS
* subject 1..1 MS
* subject only Reference(AKTIN_PR_patient)
* encounter 1..1 MS
* encounter only Reference(AKTIN_PR_prae_einsatz)
* effective[x] MS
* effective[x] only dateTime
* value[x] MS
* value[x] only Quantity
* valueQuantity.value 1..1 MS
* valueQuantity.system 1..1 MS
* valueQuantity.system = $UCUM
* valueQuantity.code 1..1 MS
* valueQuantity.code ^short = "a (Jahre) | mo (Monate) | wk (Wochen) | d (Tage)"
