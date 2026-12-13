// AKTIN Profil - Herkunft aus der Präklinik
// http://aktin.org/fhir/StructureDefinition/aktin-pr-herkunft-praeklinik
Profile: AKTIN_PR_herkunft_praeklinik
Parent:  Provenance
Id:      aktin-pr-herkunft-praeklinik
Title:   "Herkunft aus der Präklinik (AKTIN)"
Description: "Herkunftsangabe für Ressourcen der Notaufnahme, die aus der präklinischen Dokumentation übernommen wurden. Übernimmt die Notaufnahme eine präklinische Angabe in ihre eigene Dokumentation, zum Beispiel eine Vormedikation, dann entsteht eine eigene Ressource. Die Provenance nennt deren Quelle."
* . ^definition = "Herkunft einer aus der präklinischen Dokumentation übernommenen Angabe"
* insert Meta
* insert Version
* insert Publisher
* target 1..* MS
* target ^short = "Ressource der Notaufnahme, die aus einer präklinischen Angabe übernommen wurde"
* recorded MS
* agent MS
* agent.who MS
* agent.who ^short = "Person oder Einrichtung der Notaufnahme, die die Angabe übernommen hat"
* entity 1..* MS
* entity.role MS
* entity.role = #source
* entity.what MS
* entity.what ^short = "Quelle: der Verweis auf das Notfalleinsatzprotokoll (aktin-pr-dokumentverweis-praeklinik) oder die präklinische Ressource selbst"
