// Optionaler Slice für den Befundzeitpunkt der präklinischen Notfalldokumentation.
// Für Profile, die Notaufnahme und Präklinik gemeinsam nutzen (Vitalparameter, Glasgow Coma Scale).
// Setzt voraus, dass Observation.category bereits mit dem Discriminator pattern auf $this geschnitten ist.
RuleSet: BefundzeitpunktSlice
* category contains befundzeitpunkt 0..1 MS
* category[befundzeitpunkt] from aktin-vs-prae-befundzeitpunkt (required)
* category[befundzeitpunkt] ^patternCodeableConcept.coding.system = "http://aktin.org/fhir/CodeSystem/aktin-cs-prae-befundzeitpunkt"
* category[befundzeitpunkt] ^short = "Befundzeitpunkt der präklinischen Notfalldokumentation: Erstbefund oder Abschlussbefund bei Übergabe"
* category[befundzeitpunkt] ^comment = "Nur in der präklinischen Notfalldokumentation belegt. In der Notaufnahme entfällt die Angabe."
