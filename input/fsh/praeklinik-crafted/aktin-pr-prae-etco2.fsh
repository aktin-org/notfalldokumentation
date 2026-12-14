// Entwurf Präklinik Priorität 1, erzeugt mit gen_prae.py. Zuordnungen fachlich vorgeprüft, Peer-Review im Kommentierungsverfahren.
Profile: AKTIN_PR_prae_etco2
Parent: Observation
Id: aktin-pr-prae-etco2
Title: "etCO₂ unter Beatmung (Präklinik)"
Description: "Endtidaler CO₂-Partialdruck unter Beatmung im Erstbefund oder Abschlussbefund"
* . ^comment = "Abbildung: EtCO2Wert1 (5094), Messwert in mmHg. Sonderwert 999 (Kapnometrie durchgeführt, Wert nicht messbar) = dataAbsentReason unknown, fehlende Angabe = keine Observation."
* insert PraeBefund ( vital-signs, [[Vital Signs]] )
* insert PraeCodeSCT ( 250790007, [[End tidal carbon dioxide partial pressure]], [[etCO₂]] )
* insert PraeCodeLOINCZusatz ( 19891-1, [[Carbon dioxide [Partial pressure] in Exhaled gas --at end expiration]] )
* value[x] MS
* value[x] only Quantity
* valueQuantity = $UCUM#mm[Hg] "mmHg"
* valueQuantity.value 1..1 MS
